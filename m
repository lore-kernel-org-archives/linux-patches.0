Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380792;
	b=ukW3ulxP6+AfNG95wVM+qWebg3UITcKnrd02YzkHix+/3BJ7pzfwmQ+IPQb5hbVxZxfn
	 dQq4t3eXBBPx3EuDgDl14mw8g4tsLRLGD+LzCMAYP+uaJtggbq3//tWrxDKHY7A6bmDPO
	 PnnJzn8ZXyk4Hwi6Rg4WuM1iG/+TO2O0KARbhZe/ZlCu8JIS8MFOIe4TodCfro9hawXyJ
	 k44CbeAMRJnM+sdgQ/Kt+JZkvhNFxAltxwsAgRkYhtHQ89h4y4mrl7aZzcORm0OZI72je
	 L5C0g4LS2ION/Op2O9VumH9r8U3vH/tuUhdnfXS5WYOiwlRpVdP8tmvoTsyEIinDSDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uMQ/1ApzoAq6xC01yhsY/THHdja8301VZoeMREw0QI8=;
	b=1LsYCEzw3gI221D0K6hZMtSEDoe4dbnp/rK/yJZnKNei3Q4f4bIV+rtmI9BqI09VsuGd
	 VaVPMotEMd+ff3QFWWt0L69kZwgvqixgDAD6YsW+B2CMC8XOLuefan8fJ6eQPByCVWV17
	 JqFx493YPUsYter4zOqGoNlNogjm3pnfoJRDJuKiMet5NSsUPVj8d56u788gJOlQvlu3C
	 mNeIek+iBoMX53UKwkGcR6DAp1RBoCxikiH8HPqaIVH/hGriJjuowRkx5dOZpqWy4bQR+
	 8Xo5ALuU7/dyfDWfb3EARYSPQRSnR2AKsWDbN+iX3ebGfZZmRCEVtID9xyXu28x03Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="F/eDN3to";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55E2606A322;
	Fri,  4 Dec 2026 10:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F/eDN3to
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 415401F000C2;
	Fri,  4 Dec 2026 10:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380792;
	bh=uMQ/1ApzoAq6xC01yhsY/THHdja8301VZoeMREw0QI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/eDN3toEkKsZkO5IC5ENc2Q0SGPzOZRHFjlYtqF5eR90XqBSuAAwL749hNvxvPO/
	 B9RznADHEu8AXDkkVoST9R6Xg8JtwsiA9l/IF5NJpNK53eZz9cNIhOVTg1J0OAWPCn
	 mA6Y4/3kVVDDaRPEx/vpoVjOeKaMN4X99/t7Gm5k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 425/742] ALSA: hda/realtek: Fix regression on Lenovo Legion 16IRX9H
Date: Fri,  4 Dec 2026 19:04:49 +0900
Message-ID: <20261204100646.393671395@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

commit 0b4d69e8d2b53907ea8640bf7aa8543ae9e7a0c0 upstream.

Lenovo Legion 16IRX9H has the very same PCI SSID (17aa:3842) as the
recently added quirk for Lenovo Thinkpad X G2 IAH, but it needs a
different qurik.  Although the quirk for Legion 16IRX9H is present,
it's not applied because the PCI SSID 17aa:3842 matches at first and
the new quirk for Thinkpad X G2 is taken instead.

As a workaround, put the codec SSID matching (17aa:38cd) for Legion
before the conflicting PCI SSID quirk entry.

Fixes: f2293e7b2ddd ("ALSA: hda/realtek: Enable all four speaker amps on Lenovo ThinkBook X G2 IAH")
Cc: <stable@vger.kernel.org>
Closes: https://lore.kernel.org/CAFjFWEjt+DPJ_gM1uTBZ_NoV6-3mi57ArjZ_Qdah2DqY-GCD1w@mail.gmail.com
Link: https://patch.msgid.link/20261118125024.1900126-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8344,6 +8344,8 @@ static const struct hda_quirk alc269_fix
 	SND_PCI_QUIRK(0x17aa, 0x3827, "Ideapad S740", ALC285_FIXUP_IDEAPAD_S740_COEF),
 	SND_PCI_QUIRK(0x17aa, 0x3834, "Lenovo IdeaPad Slim 9i 14ITL5", ALC287_FIXUP_YOGA7_14ITL_SPEAKERS),
 	SND_PCI_QUIRK(0x17aa, 0x383d, "Legion Y9000X 2019", ALC285_FIXUP_LEGION_Y9000X_SPEAKERS),
+	/* Legion 16IRX9H shares PCI SSID 17aa:3842 with Thinkpad X G2 below */
+	HDA_CODEC_QUIRK(0x17aa, 0x38cd, "Lenovo Legion 16IRX9H", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3842, "ThinkBook X G2 IAH", ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_4_THINKPAD),
 	SND_PCI_QUIRK(0x17aa, 0x3843, "Lenovo Yoga 9i / Yoga Book 9i", ALC287_FIXUP_LENOVO_YOGA_BOOK_9I),
 	/* Yoga Pro 7 14IMH9 shares PCI SSID 17aa:3847 with Legion 7 16ACHG6;


