Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868631;
	b=MUyxTCINLnOj0m0Lq03RxwdHQD4zn9/FI/PEpIVwCsx1GjeXShtBxbFj6nEOpK/HRdJu
	 S+c9cACLmiGql+OZ5EJ096cmToJqpliyalp7D2TvNHdlxmHSM0ViE2BvWMl5sId0BR/zu
	 X2/5wJXAM9uNclv9B4npo0tF1e+kr4jTodzliETwPTaEJZ9MTCDoHvnQdzza1CDCzlMgZ
	 lGYprCloWZ2eVZpmqD+HBIDdjPQNEkhtlUIZ4VvNiZ+tr1VGfWXDFpESrL9L64Du9HzLn
	 REov1xi91g810KQxfvLXqGz7L2KeipbhGiMfK5MNAx8VykrUZwi9OcNif+mstXFQLLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vvC/A/o7VxFrjtI800fAfcqfoj5Ds8vC318CEFKQPOw=;
	b=myPoclkGvRHM2D9U2/JmSpxeBNMjQtz4Kpedtg6SMgb8lYgzpxfO3ZFp9hnMblMDGOEJ
	 JtkgiLCuu0oQznPxiA3oqSLPRZpC/Q5AwYidksEanJm096WZZ2tjNH13TwhmQD/ZtXGrB
	 eX2iZT/1LYLHmPg8T9Tp8HZizV5qVdMaDbSfXGd7PKIDHyvmJT+FDVLk5SNjwmoNWfnzt
	 SV2ZeqoZxLLuAgu4JRQn7uFxOc1B7eRvbcGglZv7gacdBT3/+UX9HwA2bXu8Vkw48XscU
	 UV9rMP5P6fpEuCNkC6TvfRMjCG73Fsje9n1BC5KcqlKDH6WYnwsr7OFsPpVcO9weQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnteRH5Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7F7606A31A;
	Mon, 21 Dec 2026 15:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EnteRH5Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF2351F000D9;
	Mon, 21 Dec 2026 15:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868631;
	bh=vvC/A/o7VxFrjtI800fAfcqfoj5Ds8vC318CEFKQPOw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EnteRH5ZWPBTq8ommR0hYtyj1Kvhd83P6Lzc0OR2dNMC+e7b462Y31b69CTy7jIY+
	 P+ztN4Y0P3aY66BZaCWWZpUenmwerz9vIEJqfpP1Qz3tczzAV9vXNbj+F/Y94gMsxk
	 dvHqXxJE4KwEQ2mKvNFiQxKob2l3wDmjlJ6qZvQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Paul Cercueil <paul@crapouillou.net>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 7.3 072/359] pinctrl: ingenic: Fix X2000 MSC0 4-bit pin group
Date: Mon, 21 Dec 2026 16:49:32 +0100
Message-ID: <20261221155107.682235556@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: H. Nikolaus Schaller <hns@goldelico.com>

commit e2e6bdaa6ae6e78b30c8bbce186cffeb6a6e4d3f upstream.

PD21 is listed twice, leaving PD22 (MSC0 DAT3) unconfigured.
Correct the pin assignment according to the X2000 programming manual.

Fixes: 943e0da153703 ("pinctrl: Ingenic: Add pinctrl driver for X2000.")
Cc: stable@vger.kernel.org
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
Reviewed-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/pinctrl-ingenic.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -2886,7 +2886,7 @@ static int x2000_ssi1_ce_c_pins[] = { 0x
 static int x2000_ssi1_ce_d_pins[] = { 0x76, };
 static int x2000_ssi1_ce_e_pins[] = { 0x95, };
 static int x2000_mmc0_1bit_pins[] = { 0x71, 0x72, 0x73, };
-static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x75, };
+static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x76, };
 static int x2000_mmc0_8bit_pins[] = { 0x77, 0x78, 0x79, 0x7a, };
 static int x2000_mmc1_1bit_pins[] = { 0x68, 0x69, 0x6a, };
 static int x2000_mmc1_4bit_pins[] = { 0x6b, 0x6c, 0x6d, };


