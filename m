Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912271;
	b=3tm5U5G1chpnu9tCNT/vNjxvBJikeTbryirSSA6F6bS8j992Wb473Hh1rs6ngSF7xa4q
	 Gu7gWugWOxoQjkbjj5Ni+ve27R/gcAjaJ2AqtEm/UTn/ZbVi0V7A7P+gHgTMdN2qSlTr/
	 v7tvGr1768I2hQKF5nsc+ZOlovJnZaB/Q1hc+a8rlYsRCyhYVxDpUcisSkZJnygOojsHD
	 VD7piQq0lfSOPyfLuX+HuXUsuUpZBSBP4B/gedqggJWo1eYcTEndD2oMUJjBMnE/xUoBQ
	 cm3vXTYJe2Opi6du36H8NSCoMf83w4cjNHz6L7x6kkO7ZoEJsD/mNWBGGUHX3W/F5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAijjhkd+ZP4ympELi/asCAETcljSSNnmzahf1IX/Bs=;
	b=3bfbWr9OH6D271RlL70Nan+LIUfWxRWgqVgxvLNiOJqCzT5dsxLLe7dXJFscTxP6Vp3r
	 1gh0SXVmV0J/ii3CbAWHVMXv20jXbucRdmtH26cb+PlsXLroKxNWNSEXORTS21prd7iMK
	 jRaPnch96/bzVr1r8rscPr9fF2W8w0P4bPmN6ZkE1GeaMBmNl6j0F7QIExtrf13jU+SIe
	 e7jl53bNIr/I1IwgE4XIQj4FZNTHRv/jK9+kQl2a3j1JrddvzSSh3sqdySg8B+PUinToj
	 ocKcXs8Nxgade29GHE4jOrD1VLkqmoDTLMEAaJDris57GMDxuoSyblfNZnCE0vGZJ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aAOVVo2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF89606A31A;
	Thu, 10 Dec 2026 14:17:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aAOVVo2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173B21F0092B;
	Thu, 10 Dec 2026 14:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912270;
	bh=fAijjhkd+ZP4ympELi/asCAETcljSSNnmzahf1IX/Bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aAOVVo2SgKH5MpePvFib7zzpWE0OkeCB3zY5Q/X/c3DGDJWe32ND0UEZcIM0swEat
	 VTc2FBd/jBop+bcDKIjkFJLQkG2Dcc+VSeI3NMPmFPumIx8rX8jyGFJ0aVIvnasLty
	 iiSf9PwRB+aXCv0iGNhLTbyMXoKqtSV+OyskOUek=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 254/588] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Thu, 10 Dec 2026 14:35:26 +0100
Message-ID: <20261210134038.620699466@linuxfoundation.org>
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

From: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>

[ Upstream commit 097bfe6923615945822c00eb7a1f6a2e00f63d98 ]

alc2xx_fixup_headset_mic() configures vendor COEF 0x45 for CTIA
combo-jack headset mic routing only during HDA_FIXUP_ACT_PRE_PROBE.
Because COEF 0x45 is not preserved across S3 suspend/resume, the
headset microphone stops working after waking from sleep.

Commit 655a830a248d ("ALSA: hda/realtek: Fix distorted headphone audio
on Acer Predator PHN16-71") pulses Reset HP JD (COEF 0x4a BIT(15)) on
HDA_FIXUP_ACT_INIT for Acer Predator PHN16-71 (Realtek ALC245,
1025:170f). However, restoring COEF 0x45 alone (0xc689 -> 0x5289) or
pulsing COEF 0x4a BIT(15) before restoring COEF 0x45 still leaves
headphone audio distorted and the headset mic non-working until the
headset is unplugged and replugged. Restoring COEF 0x45 first and then
pulsing COEF 0x4a BIT(15) restores both cleanly.

Add 0x10ec0245 to alc_combo_jack_hp_jd_restart() and invoke both the
COEF 0x45 update and alc_combo_jack_hp_jd_restart() during
HDA_FIXUP_ACT_INIT in alc2xx_fixup_headset_mic(). This makes the
PHN16-71-specific ALC245_FIXUP_ACER_HP_JD_RESET wrapper redundant, so
remove it and point 1025:170f back to ALC245_FIXUP_ACER_MICMUTE_LED
(which chains to ALC2XX_FIXUP_HEADSET_MIC).

Verified on Acer Predator PHN16-71 with a custom build of this tree
across cold boot, S3 suspend/resume, and unplug/replug.

An AI coding assistant was used to analyze the codec driver behavior
and interpret COEF register values.

Fixes: c8c0a03ec1be ("ALSA: hda/realtek - Fixed ASUS platform headset Mic issue")
Signed-off-by: Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>
Link: https://patch.msgid.link/20261129162120.38166-1-nguyenthanhnhat397@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/hda/codecs/realtek/alc269.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6a109cad0c907..6195860aab401 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2715,6 +2715,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -3557,6 +3558,10 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
 		spec->parse_flags |= HDA_PINCFG_HEADSET_MIC;
 		break;
+	case HDA_FIXUP_ACT_INIT:
+		alc_update_coef_idx(codec, 0x45, 0xf<<12 | 1<<10, 5<<12);
+		alc_combo_jack_hp_jd_restart(codec);
+		break;
 	}
 }
 
-- 
2.53.0



