Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381472;
	b=PlvVKo6jQDGspeqa6LiiYDaMifuih+1aPRXik/pWGYbOSNKxi9ZAjQTCB7Y5hz9sAHl9
	 +QA8+g+v8DgL+J63EguRZK3bhAMiwwmJVuc9SRC5gHuAP9BcHJKovYoSIp4m78rigjWbI
	 tpfQ7LyvYTNuC0w+2WaApCHYXOSjJmdbqiVT3hcsZIIGjihaLrSuqbDzfBVfNXPpPPvox
	 GnDlBMU0HnAym9o0odjuJAQ6ClSussHZHdV8I94Fuy2eZRvtbTjGjuhh2RiKgNXvLDx+J
	 n3PxlZvByci5kuPZ6D8ipopZf7cPwPKFakJTS8k+7JU3XHcF49M5IwwTdHXh9ia3Dlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WlGERzaCeYvVRTO+ke6eMAldHLmW4ilbtsgYFnpDzto=;
	b=EripMH5kcjZrt5Iu96mz6JHkjf6Ibphoe6Cfux3d/lKn02f8g9c5sMLCA0J1S/zGvP/a
	 dTlkHe+zRhF1Ffxy/vYOKCxqTn07+S9qf6COKL5sQVWLEGYR0JuB2YfxXeW9RpSUvKZ7S
	 IfEXn3kWFqRbUMDKcpxlDaiJTQS9ebD2YzXJqPnf8ImZHoIRLFbk8+B3tjjKu5a9/bkGG
	 gTD6o7L6WVTIyqHbRH3KW7nFHI0e3OAJVV/lqNFptYpp85YrDpJI5iZGjYzrqqHmGiI/7
	 /OoB9GYVWYglXYsF2PxwKAyrnS4MfwXkIcDZu7MlcS+mE98YAQq2XOLhQO6ojSjJwRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMihjVKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BD3606A332;
	Fri,  4 Dec 2026 10:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kMihjVKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC551F000CE;
	Fri,  4 Dec 2026 10:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381472;
	bh=WlGERzaCeYvVRTO+ke6eMAldHLmW4ilbtsgYFnpDzto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kMihjVKho6vEKyP2Fgjoz+Krmw8e1JREjCoaruvcG7Dj1odKgcQpFZuscUt7iPoQh
	 9DwCOpXFVeNx4EkPeyk53tYqGMx0rLpUhj5vvXWsoaFnBk5hV8taFzvVPUEgQViCxw
	 +Gn8uB0ymjuS1zY3eRsQAgViZ1qNn86gOEXpyAjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Parmjot Singh <parmjotsinghrobot@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 702/742] ALSA: hda/realtek: Enable mute LEDs on HP Envy x360 15-ew0xxx
Date: Fri,  4 Dec 2026 19:09:26 +0900
Message-ID: <20261204100653.702632981@linuxfoundation.org>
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
@@ -7689,7 +7689,8 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x8a26, "HP Victus 16-d1xxx (MB 8A26)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a28, "HP Envy 13", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a29, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
-	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
+	SND_PCI_QUIRK(0x103c, 0x8a2a, "HP ENVY x360 2-in-1 Laptop 15-ew0xxx",
+		      ALC287_FIXUP_CS35L41_I2C_2_HP_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8a2b, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2c, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8a2d, "HP Envy 16", ALC287_FIXUP_CS35L41_I2C_2),


