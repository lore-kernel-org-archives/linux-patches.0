Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911925;
	b=2aUPiuPJ8GdE9JD8Q0ZHfqgFWCz2Gsh2l4DcCrvwxXIf17bf7T8FNyvFcEqW1TJxn+AY
	 2XDi150pfUGvjPu3sFPCirJ2S6hy3GnMOMW9b/3FHgE8X2u0gs/6Q8nBzkfoksFKgn9OI
	 clkR1wnH03HaWJq8TeOS0swKvZQJ6E8CyXbEK8F5UA+stkVoFQ2MtJ47P5Q1cX20pf22K
	 VCIPQx5sq2xfiwQkUxqmyyP00aEr9Ewss0hIpwOIT4cThfajLV+FLjIjfttDVk9S5mqqw
	 msIWi9aEnBbAEmge2BLGGKbD36pfUWlTX6IVVl5r+s4GotLfNHzcfwYVGB+v1yuJI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZaoyRB43ZvDAXh7qm2oSznzvqvIja95y/QPqioluiGk=;
	b=Ro49+WPBQd2pNGIaYex3ONL2VbEXI5R7MnRqHfBk1TT00BfQ/KPrg0aplvsBvdi3xMF1
	 thw348we0VYBmuY+m2deXJifVBJvs867Wb9579btXz4ZPtbyFGAR8p7FworKknIv1Cmpg
	 qxA8pTfrsFYmgjgnZn6cb/I+P7o+VAUQrLkmfjeBCjAh1tCXNtnZOmgGLvIvJdUl9Dv+y
	 jBo+KMgUJjxPdtH+ZF1StRjBvZ+Vf018cQZFwiWpsHBLYWGsNuLOLqFl7Q89wnYhkpP6j
	 bizrYRuQYQfYWjdCEHOKSO+y8/MpA0NLaqvwy1yvjhTVialC/8zKZvHRjj9Hbn1JUKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Koy6oaYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 788FF606A329;
	Thu, 10 Dec 2026 14:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Koy6oaYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C89D81F0092B;
	Thu, 10 Dec 2026 14:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911925;
	bh=ZaoyRB43ZvDAXh7qm2oSznzvqvIja95y/QPqioluiGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Koy6oaYFk3tlpfnTWovrOWm5mYlHpoQLsvrlxE11pLm1N9jyYnPAr1a1oQqtX+7z8
	 qDBK3RqdXzYPL6wGq05wZjsX8k1gG/Uase76zHQPTj7QvLWCJBe01AP/+ecSyBCWNW
	 VDgjh5lxURjTXDmxRwejLvF1yk+lr2bPzV9rjdVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH 6.18 131/588] ASoC: amd: yc: Add DMI quirk for MSI Crosshair A16 HX D8WGKG
Date: Thu, 10 Dec 2026 14:33:23 +0100
Message-ID: <20261210134035.445131486@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>

commit 6112677a4669683646ec0a73d8e4919573490e86 upstream.

Add DMI quirk entry for MSI Crosshair A16 HX D8WGKG (MS-15PL) to enable
the internal digital microphone (DMIC) on the AMD Audio Coprocessor.

Cc: stable@vger.kernel.org
Signed-off-by: Juan Raul Rodriguez Gil <jrodriiguezgmaker@gmail.com>
Link: https://patch.msgid.link/20261128205832.18165-1-jrodriiguezgmaker@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/soc/amd/yc/acp6x-mach.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/sound/soc/amd/yc/acp6x-mach.c
+++ b/sound/soc/amd/yc/acp6x-mach.c
@@ -587,6 +587,13 @@ static const struct dmi_system_id yc_acp
 	{
 		.driver_data = &acp6x_card,
 		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Micro-Star International Co., Ltd."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Crosshair A16 HX D8WGKG"),
+		}
+	},
+	{
+		.driver_data = &acp6x_card,
+		.matches = {
 			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
 			DMI_MATCH(DMI_PRODUCT_NAME, "ASUS EXPERTBOOK PM1503CDA"),
 		}


