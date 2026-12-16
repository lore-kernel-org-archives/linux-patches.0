Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441943;
	b=yOo7K3kkuvKFzYm3mJSPPtQGB9LPCBp70xeCH/ohTLcsk0ZX71O3Ko2rC/Wu7aYn7fMr
	 BFJ9N0zfcBudLaPUgtpxjdIuLHsHNjYqPx4zkqGGC9WN/AAOeT5DjnLORCSJrmkxix/Qc
	 skEQe7K+oGWEBEokXrlZRG0eM/hyrWks6h52eV6dY9YTFDuU8S9/NQrtUsm9l71RkARhi
	 ktezliUb4HlFBY7Tf3OKaKDx9aCudmgU416g1vKKjBe4XQzhmVzpx7N2YQ8F58xn8Y7/0
	 DO86yn/X946V5j+jJFRALthdCzxiSPJlRBF+agZwUrhTd3zQpX0jINxvnmZf5TUXKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wjvbWwO18PsBqVMeZ8/Wx4p75x/6Uq+UnqxY89jrAJc=;
	b=fMhIIl2TqYxT5PA9z6ijli1ucjua3LesHmvV4DTe+87j+DbKyQpN+wn5n8kt/mcrrtgG
	 jcOG/1V/UN5HwzE+iZxft9jiqzJtHkzhVdZVoIfvr5ZA2GNNWIPjQN6J+b4YjL9sFlUUJ
	 ZGS/hPdcoZWfimfg5ax9/biDlNKDiRGcrfUwJOgtn1lEpVJ1vvuzFGXGwnzPE7pHVbUuC
	 wyxcBJaVsmhq48F9LIxd3AFWIEJLLXIwFe6BF/s+PmbwdzsvSUuJKBoviK3KqRe47H8tb
	 tppIzgzvu9wAQdv6ALzDQsiUnQoiciA6OoPGULXh9j7ypwCyENYADEIgYMZJVBbCkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sCyDFv/J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78699606A320;
	Wed, 16 Dec 2026 17:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCyDFv/J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C968F1F00936;
	Wed, 16 Dec 2026 17:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441943;
	bh=wjvbWwO18PsBqVMeZ8/Wx4p75x/6Uq+UnqxY89jrAJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCyDFv/JB9bgFJ1SqgkethALx2Pz7AbZs0dq/kix1lVGuxk8pKwRk8ghVOvp+yNVY
	 Fl73z/QTdGyJbbE5wnMAR8wVI+km6bysgpSG1qYbTm54Sj1XXewClhYNEKX6HNBwRI
	 P37YcXahDJdtjJpfF9V92Y+P9/cSmREUQZp6DCos=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C5=A0t=C4=9Bp=C3=A1n=20Daleck=C3=BD?= <daleckystepan@gmail.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.12 605/747] phy: marvell: a3700-comphy: Guard missing polarity argument
Date: Wed, 16 Dec 2026 15:51:15 +0100
Message-ID: <20261216145321.916344300@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Štěpán Dalecký <daleckystepan@gmail.com>

commit 24314440a82bd2bb66049af4de8f89939a1fd77f upstream.

The Armada 3700 COMPHY binding specifies #phy-cells = <1>, so PHY
references supply only the port argument. However,
mvebu_a3700_comphy_xlate() unconditionally reads args[1] to select TX
and RX polarity inversion. The PHY core does not initialize its
of_phandle_args structure, and the phandle parser fills only the
supplied cells, leaving args[1] uninitialized.

Using the unused cell can program unintended SerDes polarity. On a
Turris MOX with a Peridot switch running OpenWrt with Linux 6.18.54,
the CPU link reports RX CRC errors and fails to pass traffic. The
switch PCS does not record a partner advertisement despite link-up.

Check args_count before reading args[1], leaving polarity inversion
disabled when the second argument was not supplied. This does not
change the binding or introduce a supported two-cell interface.

The same change restores 2500BASE-X communication on the affected
MOX with no CRC errors. Cold boots, reboots and interface down/up
cycles were also tested successfully on Linux 6.18.54.

Fixes: 934337080c6c ("phy: marvell: phy-mvebu-a3700-comphy: Add native kernel implementation")
Cc: stable@vger.kernel.org
Closes: https://github.com/openwrt/openwrt/issues/24069
Assisted-by: LLM
Signed-off-by: Štěpán Dalecký <daleckystepan@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://patch.msgid.link/20261001151939.23658-1-daleckystepan@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
@@ -1232,8 +1232,8 @@ static struct phy *mvebu_a3700_comphy_xl
 		return ERR_PTR(-EINVAL);
 	}
 
-	lane->invert_tx = args->args[1] & BIT(0);
-	lane->invert_rx = args->args[1] & BIT(1);
+	lane->invert_tx = args->args_count > 1 && (args->args[1] & BIT(0));
+	lane->invert_rx = args->args_count > 1 && (args->args[1] & BIT(1));
 
 	return phy;
 }


