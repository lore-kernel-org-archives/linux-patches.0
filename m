Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382905;
	b=a8uksnzRbSLPi8s4zIb/qvMmHXstbachbcRiJqlNnjG/jJZJSw3CfFaeNtSA/VIEi02f
	 xxQpdFVTFbPb/7JJfN3Hmm2BuB/3HUY6R/B/Iu/g+LAcyEXMjITC9hQJ9ASj1J5gF/LVd
	 N1cQS8jMpBhGIGd/O0d8HNx6facF/o54Jz+xvghOFASmyLbF5bDDafbMAvJ401ksM2c+n
	 qspXd3NoMs/jaAjbIMeKO4OPwk7GqulS5jpRD7GR2PAOkUt9sb31XmXdl0ZcCPZ7kqJNO
	 90E4TOojgXMQQLwqvdRkD++HH0sj0/M44Y/euT0JviTc/CY+qginSE5TbsXOFyzeVDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YFVR2nRaYCaPJb5oTZgvXTg5SMna5aY8tSYiBykGXgA=;
	b=ZNnkQ/AZOOqO6IJ8gmzNOMvC5ql7ttUCjRrY4T/6frzlYRRDgQTto/5oyEUV+tqg8DPD
	 lpwEVmX3OghYJtKIf36lvhZRpvj3kjTK/KStHmRcj/25IxpeD3biDD60hDWUUJGMyrr3S
	 3RweW/UEd7OaJX81y2eBI7+svTlMW1KQyJORWPoLev2TQXIDhUr5LfT+iJ6QH9fSUXgPT
	 zjeqBdrdX1Bjwu6M3t3wiUGGV8eBHcIff1VG4BxpUPHrbap52378g+DFKoGHf1dbNFGPH
	 ZPaLCIP8t7rxtODA8KNxhSADESR66RW54HtmDxEnNESYfA0TXzwCNh/6OoHJRbdhCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1UigDRk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D31606A32F;
	Fri,  4 Dec 2026 11:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1UigDRk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA171F000CE;
	Fri,  4 Dec 2026 11:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382905;
	bh=YFVR2nRaYCaPJb5oTZgvXTg5SMna5aY8tSYiBykGXgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1UigDRkMQy2fxQ61RWibGP/49wFhCu3EooqhXBY0Qb+wz74yNLQOVfyroaWL93Yt
	 sDOkbEw/HpVHr9DTeoMbFRTyePVYXByl6y2MmX54frErNLmU4Fz0Zgu/fuPDee3XBm
	 W7ecbOq35aPag9wA606CZvuYnf2ov5jseR06NmB0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Parmjot Singh <parmjotsinghrobot@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 627/703] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx
Date: Fri,  4 Dec 2026 19:08:46 +0900
Message-ID: <20261204100644.467833617@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Parmjot Singh <parmjotsinghrobot@gmail.com>

commit 2c2f36d275fefdea7e1dfc251b4fee246298dedc upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7048,7 +7048,8 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x8a26, "HP Victus 16-d1xxx (MB 8A26)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a28, "HP Envy 13", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a29, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP ENVY x360 2-in-1 Laptop 15-ew0xxx",
+		      ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8a2b, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2c, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2d, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),


