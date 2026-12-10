Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914032;
	b=v1f83WfT91MWlxu9pUt18JxPmFyr7cB3+KNP07/xBVoGH24+FNG54Os9IroTHid1uE27
	 4I2oucmdVLJ8sGgYQZVMASa33nzPvTf6FjO/1rRpiLVBjgCqRpI2dXkj2YyN7UyxR8J5i
	 nPk+CX52FCO9c1ggOtsD9i9aI5C62LPoBb6EkDHwIPA2D70Aj1x2quQBIzM6t+8NfUtyE
	 N7jBO/YSF5KWEGdkMCu26kuCSXTI1m8hzHl8JReKlHTeWx9Zdx157nzcIrHWW3SUrLHee
	 mzFbw6spjK0XlNkQ1OpSJ5kBD3u4xoW2FoEWjn3c6hImGO6Uo4Ev9cIKxaj3IIt4ZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEVgMSwprt243mPEQKNY5aOV7U+Kf3IkjZz710f/3SM=;
	b=QyQNxjeFu+XMiLLr7YxHAmqcfopH4psjFGwb1lGRAr0Cp/pX13bY7MBEx1EHlkwA3n75
	 4OvIZwk8kprCKu3V72S488OB5H/HF4mpJkCcOcnScMDHlPrBaVXKEdc9K/5S4Dsa14/TW
	 LhNN6siJrRTZC/s4GJHGoS+xKcFVyUB/BRTNBV4U+ZMSmrgZgxj8GJ+VmI2fnfKu6bhEp
	 ejJVu75bje6KsJ/oZcIhyiLF8c6gDlX2jfDNWbpv2w1W6p/Ei1IgOgUdkrqoQg9onHZZ5
	 67ErLbp936be+CFz37EIXOBfEyavOKaHTYdrv8MXJXRw93L6jenZwHhNf7PKx3/NuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UK5WwpJT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3EF606A329;
	Thu, 10 Dec 2026 14:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UK5WwpJT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963CD1F0092B;
	Thu, 10 Dec 2026 14:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914032;
	bh=fEVgMSwprt243mPEQKNY5aOV7U+Kf3IkjZz710f/3SM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UK5WwpJTBgIkl9Y+jwl9mplgQZIXT5QRIUFnj0caXmAGnxvmsUJa7Irnz44e6uSjZ
	 CrCM3xfJhKRAY9VWE5YhbxwYV4zeyMn7fisLMJi2z17ujHpVbsuejzAYZdfFoIHZBp
	 kp76rWeaSY4+qXsKqU1mECc3g7VeN1U4A5ZHz/JU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Parmjot Singh <parmjotsinghrobot@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 123/592] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx
Date: Thu, 10 Dec 2026 14:33:14 +0100
Message-ID: <20261210134035.554470281@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Parmjot Singh <parmjotsinghrobot@gmail.com>

[ Upstream commit 2c2f36d275fefdea7e1dfc251b4fee246298dedc ]

The HP ENVY x360 2-in-1 Laptop 15-ew0xxx (103c:8a2a) has speaker and
mic mute LEDs that are left unconfigured by the existing two-amplifier
quirk. On its ALC245 codec the speaker LED uses coefficient 0x0b bits
3:2 and the mic LED uses active-low GPIO 2.

Select the existing combined CS35L41 I2C and x360 mute LED fixup for
this board. On an equivalent Arch Linux 7.2.14 backport, both physical
LEDs responded, both native ALSA LED triggers followed the onboard
mixer switches, and both CS35L41 amps loaded their protection firmware.

Codex helped trace the ALSA LED controls, prepare the change and
write the commit message. The LEDs were verified on the laptop.

Fixes: aa8e3ef4fe53 ("ALSA: hda/realtek: Add quirks for various HP ENVY models")
Cc: stable@vger.kernel.org
Signed-off-by: Parmjot Singh <parmjotsinghrobot@gmail.com>
Link: https://patch.msgid.link/20261122061908.130239-1-parmjotsinghrobot@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index b99b18b4cf82c..2e5e7e647133f 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -11129,7 +11129,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a26, "HP Victus 16-d1xxx (MB 8A26)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a28, "HP Envy 13", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a29, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP ENVY x360 2-in-1 Laptop 15-ew0xxx",
+		      ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8a2b, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2c, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2d, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0



