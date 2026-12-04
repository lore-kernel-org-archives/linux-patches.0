Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383167;
	b=C0seNwkUDKl5wCvO05x3OqPd/9q9SQUsYK00BptpvTCxGtoSxIfRfr9xBy//aVYcg2fq
	 UvX1PrneJjIRxWRLXAq0yJQTP+WP83uub2RKtH7gD8bts1BHLcrswqMFmTBHApYb76qNO
	 Vv59jNOM/Q5K/+o5nHggCbn1tQOHkdKus0oHjrQrVN+dxkP1U+Q9jF3zBGMNepQdacFMd
	 VnPf1eSZ3YB5+Zu1C4kpdeZeHBX90bex9alwqXuLCpN1kOckWGBRPeYIHd6eabylulJq8
	 GJOxJWfM/rC0VIDv+n5Ar/u0lBmYovv4h+MhXy8tLajaCTDcQhxyXTrW0YAQk8Njb1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I1KBMAEwuvX7oLJ0WK/e7V5xbxTOmxcTs0DMuK/FAK0=;
	b=M87YW9Tpb60/ORKroJ4X34wVB0CtP5FNHQqdPrP3kUkGJwXwx1N7wixErfaC7FPikYH+
	 9vS9CptppbfPlagleP3lxgJgsMqbtn006R92oLiyuxcM6GRfDPA0yOpeo2S/75Owru00C
	 DUif/3gT/pr/3ClzzD6HDp2B28aXO3+8m64kjAJiFn4Z7Nkte6C3OdEnGsanEVGpwK5Q9
	 bzO4JX3NQZRnMNKupERx7iCyv/HEAXDtUlBsVPq5wfCsiOB6E41XiqiEtaulGGGxQ3bch
	 a2HeY5BhqS+4ajHSBM7rFgagR+CI6TVsn0C7YP5fcOktEKl6bht/vjnWmpcmXiHyMiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fchYpMSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989CB606A322;
	Fri,  4 Dec 2026 11:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fchYpMSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D8C1F000C2;
	Fri,  4 Dec 2026 11:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383167;
	bh=I1KBMAEwuvX7oLJ0WK/e7V5xbxTOmxcTs0DMuK/FAK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fchYpMSgZ604z9JgW7JKheOEe6TKQq3Gqf2+V7BSEcztZD9KGfvbCwWK8yap6GTgb
	 ArmOZoOkW9lD8YXmJ4eTkohU9ZdKwk2RNFIuOV56vs4I1fPz3Xp8h7yUBZPUy4RSS/
	 cm2EfqSH/kbOUwtbpFLk4YUzLNUT0oE465kbBWm4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian-Marian Fotache <cristianmarianfotache@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 110/555] Revert "ALSA: hda/realtek: Fix silent speaker on Higole F9B"
Date: Fri,  4 Dec 2026 19:02:33 +0900
Message-ID: <20261204100611.981236897@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit b9fd2f07df77076f83a58fe7a5640cbcbc5a61ff ]

This reverts commit 2a8ee6897302ca12ff39e8eb180503956797c60c.

We've received a regression report due to this commit, and it turned
out that the PCI SSID for this quirk entry is too generic (10ec:111e)
that may match with several different models.

Usually a workaround would be to apply the quirk for a more unique ID
such as codec SSID, but in this case, unfortunately, the codec SSID is
also 10ec:111e, so BIOS is in a premature state.

For addressing the regression, revert the change for now.

Fixes: 2a8ee6897302 ("ALSA: hda/realtek: Fix silent speaker on Higole F9B")
Reported-by: Cristian-Marian Fotache <cristianmarianfotache@gmail.com>
Closes: https://lore.kernel.org/CACGjpbf73XdwrG34ffjmYU3ZYuStPpFNXf9w+AGYcTmLyHCN_w@mail.gmail.com
Link: https://patch.msgid.link/20261123093436.48511-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/pci/hda/patch_realtek.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index f2673ed691d73..b99b18b4cf82c 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -11472,7 +11472,6 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x10cf, 0x1757, "Lifebook E752", ALC269_FIXUP_LIFEBOOK_HP_PIN),
 	SND_PCI_QUIRK(0x10cf, 0x1845, "Lifebook U904", ALC269_FIXUP_LIFEBOOK_EXTMIC),
 	SND_PCI_QUIRK(0x10ec, 0x10f2, "Intel Reference board", ALC700_FIXUP_INTEL_REFERENCE),
-	SND_PCI_QUIRK(0x10ec, 0x111e, "Higole F9B", ALC290_FIXUP_MONO_SPEAKERS),
 	SND_PCI_QUIRK(0x10ec, 0x118c, "Medion EE4254 MD62100", ALC256_FIXUP_MEDION_HEADSET_NO_PRESENCE),
 	SND_PCI_QUIRK(0x10ec, 0x119e, "Positivo SU C1400", ALC269_FIXUP_ASPIRE_HEADSET_MIC),
 	SND_PCI_QUIRK(0x10ec, 0x11bc, "VAIO VJFE-IL", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
-- 
2.53.0



