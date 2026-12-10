Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917259;
	b=I/EOjzLTk11TZJEqOO8odMu1FDqwcD65SP8h4rSy7gm/AMXTYXteb4+IkJZUN3rjhjFp
	 PUMjFrd13c9CTPI8Go7mBVsSvvfEek+hc3jgoLsWLKKZgCa0/RWZsVIckQWylOTqv3Xee
	 JorzrS2hELJwT9m7ppFAvwGTTnuNwVUVaenKDsrGJ/RR4HtB27k6BEhapizsl4tiNeh/L
	 jLUszlre/D8OUCH+csZO5F0AG52/SPs+FF01To7jSQu5RJJBE+KAIyJpl2ywcd+baBLVc
	 dzuTtRkKrtxGdnVZwHdpR9fW937wlw2bFshZhAbajvD8vJawaSHVm4EzrZesPAl4Rtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsJDwA0KGvur5OzLoSgwpzu3WClATuD3cgm4Qlv/Jp8=;
	b=MfvpIBZlw/2XLW5gqNpU89VgX70MBjIwXYxjFouNL5YA1AgoJ31CT6wpEWlqniHJpQMQ
	 xmnfXwDyoqVbmm2lDjpaMeD0b5IZAAhxFFiPOBhDwtHB0HFSXD7hUSooeu23i6DHnOSvk
	 TnPi8LUVCM41RJuI8X+PusmCGzql0NOUEN5S1Uphl4d+6+bpbdky6Rmg4favBE+58h2IG
	 jt0Fa5GMReDd/j7cXvaT3h+L/umnSQDq3UjhY8h+qib/WyPR5YcomCoixNisMVjMBv+Oo
	 pUOt2MFe2Uo1j4tRIzgKLigzIAY30B9LUxk8Z8bWv/QAmRmVLBnmxiGe9PxNJsd0bKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cX4nCNB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEE1606A31D;
	Thu, 10 Dec 2026 15:40:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1cX4nCNB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E591F0092B;
	Thu, 10 Dec 2026 15:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917258;
	bh=NsJDwA0KGvur5OzLoSgwpzu3WClATuD3cgm4Qlv/Jp8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1cX4nCNBHpQa0S4Y6cgMCQ75iLL1jCsa3dR9PJ28PI/CYHywH1syygMuETFCfusgx
	 OAfTSMFsEAbO+3iuHCXnjtYgfAEIS3c8Lk9N3mbu3ri7YBI++OKAA9GDmcwB+cP3Qn
	 SXqTVlrIwFWToG9KbPxlkrmRap+DDSZ7sJR8W7EI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 166/443] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Thu, 10 Dec 2026 14:36:09 +0100
Message-ID: <20261210134024.482322840@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
 sound/pci/hda/patch_realtek.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/pci/hda/patch_realtek.c b/sound/pci/hda/patch_realtek.c
index f233885f2eb37..ec56bc62c9652 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -6613,6 +6613,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -7294,6 +7295,10 @@ static void alc_fixup_headset_mic(struct hda_codec *codec,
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



