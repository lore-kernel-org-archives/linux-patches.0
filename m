Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916157;
	b=bIB4vjm+/R3wbZgoTOCM8I1aX+Yx0curLSGAsgRNHhLWPfi03c8mkxLFFl5Aw/Exd8Ia
	 u/050q1qtVSBIQeMwiAH7cHze8YP5PjeoSXNNz32i8k0hN8bxIF/oCK0m20mU7sYU3Rmm
	 CYWruoDLtzRuf4jIkkRL5lsxvxo1chP9FRQxSN9Lv9NbhePrLRFjd5WNZzCd3OqI+dm2x
	 j4HuvGP5MjTEUiYt5OeQQ9WrFo/I3oTfuVZiYA3MPSPIJKrY8ULyYh1mxBCnT5YOqkn4u
	 5cn2DPSX9NTBWRDtK4zjU/5MgXuc26lWCy7oTo/FLAHnypxmM/7+pXOY5W3C6CbEMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916157;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MY3v9cTyPG6zWXdFMFQMCt3CnO6Epe2Dzi+kzbGEjho=;
	b=J3KTi+BkAgiZwmKEQI8911gQVqiExQtt0FA1Dhp1ABacdikqs+F966XDVeWsxzCstcy6
	 VuxpICKoeOA9DdsadDNxLXvbtGBxbCXvoDuvMqs4VFej66Dv0KYnA0vbxdd5/KLoKv/ZZ
	 uCnDnAXEhe9AhwZh/owu5fc3JiMNYazQilQk0WmOpqwSKf9VgtYDg7WWL+bqjTHD9ogJu
	 TjhGdDnC00xNm4p7HeCas4IPioW22LU1Oqwx2sQ6wHQDYzZpmv7H4q37hiMzeHsTzczGG
	 Q1d5p7hXCzrFJZ5WLUL5D9hVXEH0F5yibWqMaEfI3/DcUEM0gJhOtV/I1mIHsOBAVtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="okMDUh/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920EA606A329;
	Thu, 10 Dec 2026 15:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=okMDUh/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7AE51F0092B;
	Thu, 10 Dec 2026 15:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916157;
	bh=MY3v9cTyPG6zWXdFMFQMCt3CnO6Epe2Dzi+kzbGEjho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=okMDUh/lQxoiscEiXA8hBwgrHJflZ5HHiVye4o1yu9GEOWjfWYFDUhnvTqM4BrJt0
	 fh94NiA6AUD/6dhyxQ4FnT8gQbivwaf9NgUoHL0QVPQq4f1jwpPWy1bz6oziqcKrMq
	 dE5aXD2HAX3BaY3x1r+cF93LtaXxGTRh7fXPXp4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shivam Madlani <shivammadlani5@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 281/502] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7
Date: Thu, 10 Dec 2026 14:37:09 +0100
Message-ID: <20261210134030.630070259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shivam Madlani <shivammadlani5@gmail.com>

[ Upstream commit 5cdee541b37c6d29a6e05cb2a875a365cfbcf520 ]

The HP OmniBook 7 Laptop 14-fr0xxx (PCI SSID 103c:8e3b) uses an ALC245
codec with CS35L41 amplifiers. The existing quirk
ALC287_FIXUP_CS35L41_I2C_2 does not configure the speaker mute or
mic-mute LEDs, leaving them non-functional.

Switch to ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED, which controls
the speaker mute LED via COEF index 0x0b, the mic-mute LED via GPIO
0x04, and chains to the CS35L41 amplifier setup. Also update the model
name from the internal board codename ("HP Agusta") to the retail
product name.

Fixes: 7150d57c370f ("ALSA: hda/realtek: Add support for HP Agusta using CS35L41 HDA")
Signed-off-by: Shivam Madlani <shivammadlani5@gmail.com>
Link: https://patch.msgid.link/20261101143818.17714-1-shivammadlani5@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
[ sashal: Adapted the quirk to the monolithic Realtek driver by chaining existing LED and amplifier handlers into the missing combined fixup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index f3b15987abcce..adfa7168ea494 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -7673,6 +7673,7 @@ enum {
 	ALC2XX_FIXUP_HEADSET_MIC,
 	ALC289_FIXUP_DELL_CS35L41_SPI_2,
 	ALC294_FIXUP_CS35L41_I2C_2,
+	ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -9977,6 +9978,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cs35l41_fixup_i2c_two,
 	},
+	[ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cs35l41_fixup_i2c_two,
+		.chained_before = true,
+		.chain_id = ALC245_FIXUP_HP_X360_MUTE_LEDS,
+	},
 };
 
 static const struct hda_quirk alc269_fixup_tbl[] = {
@@ -10382,7 +10389,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e1a, "HP ZBook Firefly 14 G12A", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e1d, "HP ZBook X Gli 16 G12", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e3a, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x1043, 0x103e, "ASUS X540SA", ALC256_FIXUP_ASUS_MIC),
 	SND_PCI_QUIRK(0x1043, 0x103f, "ASUS TX300", ALC282_FIXUP_ASUS_TX300),
 	SND_PCI_QUIRK(0x1043, 0x1054, "ASUS G614FH/FM/FP", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0



