Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868468;
	b=o0M2H5NjXM2GSLeDr7FJcvsGiaCl/XrF1Lldw/Tlv1EdHLALPb7niSULK1/coKA9mLBy
	 zHzJxjfx/Ft3b9UZ3Qo32egTZ1wFt0xF21EEKL8Xckt3t3qG8yd/ovD2Dzz9YLamkt6Zp
	 K/apfTzCDSK+OAAYTDDNNQy9sB4/E7VX1VhCiOpaNyuSpXY1S83Gn3kXrNKiUfyRGePBi
	 nmNfS99F7kLFf6rYyKcd0WbQ8Tldy/NoegfrYhsoYlXe/CHbqpNs8aecSK7nLm9qlZVXX
	 0Z9uvqXwV3JxExInaBgFA9ls4x8Ffa4YL5U2QgnP7W0LCYnP0OMF6A++1C8oAfGqi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y2KOBz/gD/94ap9Y5+SFxe9tlg9OzrVVV6a5Pd5kp7Q=;
	b=sgncqCKpyt22XX4v6nYv6xDOGytprXnq2Wtn9J/BwKXz4DkJUaJQYxv/fY+mGe44U5js
	 NeMld0BxIe3FIfg2W6VXmyA22IzGpK7doweBA/kTI6RkCeY3xgffNdfRkvwf1rjDY0HDp
	 Gwm4hm7dpVUajwQwCiue7aHAHHYCvjCER2UM6CjU4BWeR4kn7U5oK0zjqA+EMscvIrf9P
	 u7+kx9+oCTtAWANZS/oR4ywHk4CF9bhsUFzydf6rMUJGSjVqIq+cH2lMLyGtdxT97BEj0
	 pRpYoxE3cESYjjspgYaD0KU0AJwo8NNtGTaPtR0aURxVgL5NwkSRyiTqUZBEHUw6oig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r9Pxj5pW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F005606A336;
	Mon, 21 Dec 2026 15:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r9Pxj5pW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6F521F000DA;
	Mon, 21 Dec 2026 15:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868468;
	bh=Y2KOBz/gD/94ap9Y5+SFxe9tlg9OzrVVV6a5Pd5kp7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r9Pxj5pWxWUe8JdAouNJWCUufcq0xFGyRO5UaEne/5V9d2xPwsGcMIo5izCTIadVZ
	 WeLvDKi8wv591MIYSVN/FIPHsWbOhShAjzj2bRwZnq6Oey5HuaT+Mo0drzhmVhJtB6
	 sQhiV5euEt9UyxciznjSQSe/HPYHrgycL+2pRN/g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Fu <james.fu@hp.com>,
	Qin Wan <qin.wan@hp.com>,
	Alexandru Gagniuc <alexandru.gagniuc@hp.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 010/359] ALSA: hda/realtek: Add micmute LED quirk for HP EliteBook 6 G2a
Date: Mon, 21 Dec 2026 16:48:30 +0100
Message-ID: <20261221155106.245250345@linuxfoundation.org>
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

From: James Fu <james.fu@hp.com>

commit b4b83f47300256700a727bf3a5fc3b18fa42ae87 upstream.

The HP EliteBook 6 G2a laptops use several subsystem IDs, all of which
require the ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF.

ID's 0x8f14 and 0x8f19 are also used on the SODIMM variants, while
103c:8f9a and 103c:8f9b are used on the LPDDR5 variants.

Add the missing IDs.

CC: stable@vger.kernel.org
Signed-off-by: James Fu <james.fu@hp.com>
Signed-off-by: Qin Wan <qin.wan@hp.com>
Signed-off-by: Alexandru Gagniuc <alexandru.gagniuc@hp.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261210234623.708-1-alexandru.gagniuc@hp.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7930,6 +7930,8 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x8f07, "HP Agusta G7KX", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f0c, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f0e, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x8f14, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x8f19, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8f2d, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f2e, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f37, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPIO_LED),
@@ -7946,6 +7948,8 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x103c, 0x8f7e, "HP Messi", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f94, "HP ZBook 8 G2a 14", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
 	SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
+	SND_PCI_QUIRK(0x103c, 0x8f9a, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x8f9b, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),


