Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381523;
	b=wRlaDIyYch8yTjb890QrIqp00VZ3GrlyLi6d7zlmkvM2Gqnz5Fkdj33YkQOYW9Hbhoeb
	 hHPLFxDyN7QvxeG/xDquce+LZsMD/vnEyZ3gHe+6E2nITbqOz1iGXlcb4iwNyxOoz/xJZ
	 Sxca2hovLgZgAzQC4XxFAFe9WzqUYZq42+Oha1/wSq9xcpYof8pw7LYdXKugS3h6rYR6F
	 EGZOUDDkuV8rkFvbPA/09QnUt0NFP51CTtWiUEwFKGtZ0YN0RnvsEDOeoQlFsBVp1xIUO
	 tgslSAQ54JBUDbM8vHhqtVteS7IDaOKFd1UAEKOA4YJn+gxOuqCUoeIGtv77+itiq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gocsQW0e9FCeLz/P6ouY3xWdFAG2BrxAR6ncg99JZaI=;
	b=0Hn42j7/TXNLsBCUEu5/6D5PRdKvrTQEVUZDEMHI7ZYQwWgtp9XI2bPgnFiHytqVwiHu
	 hk9CvF8rR3z/TcFlcxsP/TFygPFt3OKCvDhnIbqr17Ltno1HJDKj8/f4wJbl8vGsARyrG
	 nTJelRenTZwWFckMhKHboIGAeeJ1mII26hwu/C8QhgotFyyKDDjtytC+MonSIHromRpvY
	 ZEw+W3eMkmWMfeSGLzhcpQkXohE5/8OLfxlzqyiMgfn3Uy24ISG30N93iOMBeB1N24MVM
	 3AHCv4rEp70iZTA52xKfYptCfcw895BIG+lyFamUbIKqgelbyFu26ib2rz1XcVpdAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvV6rfCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D2A606A683;
	Fri,  4 Dec 2026 10:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VvV6rfCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58E01F000CE;
	Fri,  4 Dec 2026 10:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381523;
	bh=gocsQW0e9FCeLz/P6ouY3xWdFAG2BrxAR6ncg99JZaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VvV6rfCWA+1alxAJFFRobyqa+p8w0fN4hkhGh6rYU66qX3OMshjZcqurxDk4jSujY
	 /XbXRxDS1jjDKsNcF/G1aHyKi9HW693KiFIkddawwJG6QspRNnZl0fmxSbYAIBtojx
	 aCKT4GcQZUORzbGI1zOqYLPxe94wqe4eezEcJyI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Abhiraj Dutta <abhirajdutta7@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 704/742] ALSA: hda/realtek: Fix duplicate LEDs on HP Spectre x360 16-f2xxx
Date: Fri,  4 Dec 2026 19:09:28 +0900
Message-ID: <20261204100653.756499408@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Abhiraj Dutta <abhirajdutta7@gmail.com>

commit 0ad50746fc640b68c24454500a513c4fd6293d75 upstream.

The EU0XXX fixup already sets up the mute and mic-mute LEDs, so chaining
ALC245_FIXUP_HP_X360_MUTE_LEDS after it registers both LEDs twice
(hda::mute_1 and hda::micmute_1 appear). Use the EU0XXX fixup directly.

The original commit message also got the SSID wrong: under SOF the PCI
SSID is 103c:891e, not 103c:0000.

Fixes: e30ec632e1f0 ("ALSA: hda/realtek: Add quirk for HP Spectre x360 2-in-1 Laptop 16-f2xxx")
Cc: stable@vger.kernel.org
Signed-off-by: Abhiraj Dutta <abhirajdutta7@gmail.com>
Link: https://patch.msgid.link/20261123-hp-spectre-16-f2-led-fix-v1-1-a2a333dceeb5@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4401,7 +4401,6 @@ enum {
 	ALC256_FIXUP_HEADPHONE_AMP_VOL,
 	ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX,
 	ALC245_FIXUP_HP_SPECTRE_X360_16_AA0XXX,
-	ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX,
 	ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A,
 	ALC285_FIXUP_ASUS_GA403U,
 	ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC,
@@ -7026,12 +7025,6 @@ static const struct hda_fixup alc269_fix
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_spectre_x360_16_aa0xxx,
 	},
-	[ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX] = {
-		.type = HDA_FIXUP_FUNC,
-		.v.func = alc245_fixup_hp_spectre_x360_eu0xxx,
-		.chained = true,
-		.chain_id = ALC245_FIXUP_HP_X360_MUTE_LEDS
-	},
 	[ALC245_FIXUP_HP_ZBOOK_FIREFLY_G12A] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc245_fixup_hp_zbook_firefly_g12a,
@@ -7655,7 +7648,7 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x8902, "HP OMEN 16", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x890e, "HP 255 G8 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x8919, "HP Pavilion Aero Laptop 13-be0xxx", ALC287_FIXUP_HP_GPIO_LED),
-	SND_PCI_QUIRK(0x103c, 0x891e, "HP Spectre x360 2-in-1 Laptop 16-f2xxx", ALC245_FIXUP_HP_SPECTRE_X360_16_F2XXX),
+	SND_PCI_QUIRK(0x103c, 0x891e, "HP Spectre x360 2-in-1 Laptop 16-f2xxx", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
 	SND_PCI_QUIRK(0x103c, 0x896d, "HP ZBook Firefly 16 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x896e, "HP EliteBook x360 830 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8971, "HP EliteBook 830 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),


