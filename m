Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912542;
	b=MeO4S432pc1YApfEVcsrk1V7awF2UH4gGEsg/cRgV2g+R79PxIAD86+KPsxrrXvcXFO7
	 sYNRU3koS+21Buo0Kb1FKFTzbCOYLiJalNYrZGrwRr0a1cPj26qbs6ziFKm7b//VIEpJ5
	 IsWXoln1CHOY3NhVKqmDgn1pfnO688WtTWceE8YLpDATyqfJm+8CKW6TKg6b4htxFrUEi
	 yGzyvMDsvWKhHiDZx5O+ZzHFhZLe/W8OyposeDviaFkK8pZKu+lGrMvMTHHxjV/gkwU9s
	 q+zJgCBnUTPFARqhGdafBikm5aok4TJzfIgqGm1Pl5006b6InAO90YLDvuPnhtP044g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=he17kfn3QMuSl8bDwcxJ9hO0xj2E7i4LKmA82LgQFb8=;
	b=fBvZcIGaZPflKgggkkhwd724zoFkC74uLDVqaqqqazjQ/YQ4aF3EtEcwTpCBcAtKpk59
	 9yC5snM0YGZ6JMJSYEbyP+9MW8Z2Y49S3BbN+CGmUjrBpqw6hoFzht9XJL93zLFF+9ub5
	 KNYSJekWk6AX3zvAlX3Khf0Jr3NPP2O8PKBb+x0H04vIV0mV+0HNmlQ7Sn4ljoAsHGC2g
	 2ng0LKB8YBmNbJwSulsOyHX9V9cgWV0v2dLH1O8ikIXD71R/CfqksRCy4yYr3Yqxzw8a+
	 zi4B9HQPLgIUnvPndvxvOZ7UeWwtQxlptKHreSSFoDKVcRpltsNPXYJXwyGKlBIEcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="S6R/rvZf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A1C606A33C;
	Thu, 10 Dec 2026 14:22:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6R/rvZf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5859E1F0092B;
	Thu, 10 Dec 2026 14:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912541;
	bh=he17kfn3QMuSl8bDwcxJ9hO0xj2E7i4LKmA82LgQFb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6R/rvZfGcowH0uoAN/+keg/1wCIgYMyEgtAZjVljipqi5aRKVJ9DYXC5ka0KY2Oo
	 j1NerAg1ea8snmGtEi5+7MAELGT4P9qhYBjQj/K7lJLlmlFjsAxxcBgL8PHT4zdzRP
	 Tm5IGfe2PdXcxZvMAanR66PsAOMBdPieZrC9X9hQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shivam Madlani <shivammadlani5@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 343/588] ALSA: hda/realtek: Fix mute and mic-mute LEDs for HP OmniBook 7
Date: Thu, 10 Dec 2026 14:36:55 +0100
Message-ID: <20261210134040.803091358@linuxfoundation.org>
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
[ sashal: Changed only the 0x8e3b quirk line, with surrounding table context adjusted because neighboring HP entries (0x8e60 and others) differ in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6195860aab401..2c26bdcb3bb64 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7244,7 +7244,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e36, "HP 14 Enstrom OmniBook X", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e37, "HP 16 Piston OmniBook X", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e3a, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e60, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0



