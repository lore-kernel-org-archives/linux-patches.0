Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915939;
	b=QdDqQiRumt1BU04zsMNv9ZzDCRAFOQwIApBn4YuXez7dEdiu+/ztMVXJ935xuzd5uDcU
	 ly7nU+OeJ4YTq8RTBEVHo7AeBK5APQT8VMABZMT0qVVmNiABn22JlrgoRs2xI04ByLBLX
	 uCra7jrJqIfbvhxLv35+8tIRw9AumA9vHGxGW6I8xfwDaIKYSJIX3qoYxvMIiQnG2LKFr
	 KG8n/NEmJiwcByssV9ZA3trYGjSqLEZXqVa3eh7npjPLadF2Yuj2bQ++gWPpwTPKLRT71
	 u/CdZUnfrIZVN6RuNeEhtqG8TtYnqHpaAUZWVQGfwOrt1Cuf47SkR7gnBlNPzs6YRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+lAx7UEJMcFattnyKtgCpybbLYU4V1BXZxg/S45ySA=;
	b=XjYsACWOyxFy1amcw21FYBxfOGqZutb90VFOE24t6+iusnS9eQwLS1pF7Y2e7DTJJKs7
	 euUG/HcoAH0AQIvqe5LUuMeADS8c+m7IENH0xNz3xbaWpLtWOb4RXGmBl/a1vinmgmdKl
	 FR7MOwaff2tsaSyU9AxEMBktEoG+6Tg3kOYZbYORb46+4o0TOsISdNGMxdpsQbsOnP5G+
	 y2asEKZAJKemONO9jlVZdvzcN+ofMvvDP+v7LDe92bhcSQVeQO9QlAvsiXS+3OGeZycji
	 x9lQW61KpWB3zILF5ccg+ocFFtptscjbOUMMVO0ZJholaBGelmyMUf9/9LaWSlHjETA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VNa2bfJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6454606A31D;
	Thu, 10 Dec 2026 15:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VNa2bfJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2DF11F0092B;
	Thu, 10 Dec 2026 15:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915939;
	bh=N+lAx7UEJMcFattnyKtgCpybbLYU4V1BXZxg/S45ySA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VNa2bfJOu2FAOYQKUBDNqkOs+7FifKU9dbb1vC1UhxMuS/ti97uuMAljEwKgW1fYU
	 krfp083tosM7lTn/aDdkYC8N2k99zYGozs0kbDimIN2dGSb3DJCDK0XQItuD1uJckn
	 JI06wosPsSTLSdqNLIGrKQUuBlrjlsX5NFhwVOT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 206/502] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Thu, 10 Dec 2026 14:35:54 +0100
Message-ID: <20261210134028.675260719@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 12d4a9add0dcc..f3b15987abcce 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -6616,6 +6616,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -7374,6 +7375,10 @@ static void alc_fixup_headset_mic(struct hda_codec *codec,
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



