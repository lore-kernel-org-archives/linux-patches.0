Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438282;
	b=4FPiQIdbrKPAfzaRqsjVP0mnl/CkFhOtlX2TUCa5nGdtnkFgIRMbxJhw9D2oZR5g4Q3T
	 Grfw9XmkPszlRnB6ruczCxNkY98idDCJ7Z7+h1QV3/hkRlTymPa6xDywSlx0wQUhAPrLP
	 VPjfROZB4QIVnBxAHdot1vyhlWDj/6GQHwrrwN9SWRaXguJSPR3rNGjO+j0qdgVQEoG5e
	 uIsuXjOkLNf5Lv4P7jMGhsplNGx+LQwqVZKjFHOW7JuZzudgDs3DZsCkifSLwAL8QQW6l
	 Gux28ej2dmSWWhCXhHecFli7KquBgoHtm7bk31fXLOeX/Yfa1/GvIxjd+iTLxMMIWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Q9nnYST3y7n06pieYsQZdC99UNQ9Udv5hR36GhUrds=;
	b=I52IpJypF/eYzcVPjr7D9Io8PH9YXTW2SCHF/+Tvus6PxGgThtHLSqG+SNTA3aG/foxt
	 QF9gxwLjPqwf3XVnc1hsXx00LilPNBQwFh/L0/fODn4G59lpWt/m9lAezlGaGrmrPpoQs
	 hUs7bz0eWhoa03mah3C3faIdgIjXxBwncHnM8l+itP3tfEha30G0zUuaChdurwEt3iRFB
	 sYU5f35tcgumNyvMt6DDGFOPIrgEjaZlly0BH0UqvhauFJB2P8Nfv84AepRkdtsmo7Cg4
	 q4LHppOyNmVkRHloB8CGEVUXbqPkMIJvUUVZ8UjbVtZiRXL+V7qKd+bdJr3Sm+3tnxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZpD+hzDC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E21606A31D;
	Wed, 16 Dec 2026 16:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZpD+hzDC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A3201F00936;
	Wed, 16 Dec 2026 16:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438282;
	bh=1Q9nnYST3y7n06pieYsQZdC99UNQ9Udv5hR36GhUrds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZpD+hzDCbNJDnIedMM1k1sKha99DXvqOsUwXZDmZQNubnFlvWPFqvJqVTNL5/Q+8k
	 +VmCyvUjqeYNJtS9mDoe4bqy9LBjxCFG/S7mQVEegDDOXcqgNMQ6L5Tu/9+w+GtrRV
	 s7MW9sKDw6oe1ohK86CZUn0MJkhHYhe69jZvpyZ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 287/986] ALSA: hda/realtek: Dont apply the Legion Slim 7 quirk to Lenovo V14 G2 ITL
Date: Wed, 16 Dec 2026 15:42:26 +0100
Message-ID: <20261216145336.219842884@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Arnav Kapoor <kapoorarnav43@gmail.com>

[ Upstream commit a7c800982bd0cc704a92c3b616e8bb049f2e68fa ]

The Lenovo V14 G2 ITL (82KA) has PCI SSID 17aa:380e and an ALC257 with
codec SSID 17aa:38b7. No entry matches the PCI SSID, so the codec SSID
fallback picks the Legion Slim 7 16APH8 entry for PCI SSID 17aa:38b7:

  ALC257: picked fixup  for codec SSID 17aa:38b7

That applies ALC287_FIXUP_CS35L41_I2C_2 and sets up component binding
for two CS35L41 amplifiers, which this machine doesn't have; its single
speaker pair is driven by the ALC257 itself (pin 0x14).

Add a codec SSID entry after the Legion one, so the Legion keeps
matching on its PCI SSID first and the V14 G2 ITL gets
ALC269_FIXUP_LENOVO_XPAD_ACPI, the fixup the Lenovo vendor fallback
gives it when nothing else matches.

Fixes: 99af5b11c57d ("ALSA: hda/realtek: enable SND_PCI_QUIRK for Lenovo Legion Slim 7 Gen 8 (2023) serie")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
Link: https://patch.msgid.link/20261116195503.11530-1-kapoorarnav43@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 69ed93dbff6a9..2809edbd3cace 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7707,6 +7707,10 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x17aa, 0x38b5, "Legion Slim 7 16IRH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x38b6, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x38b7, "Legion Slim 7 16APH8", ALC287_FIXUP_CS35L41_I2C_2),
+	/* Lenovo V14 G2 ITL has PCI SSID 17aa:380e and codec SSID 17aa:38b7, which
+	 * falls back to the Legion Slim 7 16APH8 entry above; this must come after it
+	 */
+	HDA_CODEC_QUIRK(0x17aa, 0x38b7, "Lenovo V14 G2 ITL", ALC269_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x17aa, 0x38b8, "Yoga S780-14.5 proX AMD YC Dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38b9, "Yoga S780-14.5 proX AMD LX Dual", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x38ba, "Yoga S780-14.5 Air AMD quad YC", ALC287_FIXUP_TAS2781_I2C),
-- 
2.53.0



