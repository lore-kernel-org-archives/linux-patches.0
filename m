Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914424;
	b=Q7vYvfuuV9SOpwjSJKnjJzNkZPRUDbdBK57+vorf0uXjUFb6cVW9F3zrUkvsImOwGWFn
	 I0XX5tQRCm1gXDRNBZsoJ2uGO0HG3lbxLYO+r02GNTb6CIKtBOvBEi1lz6+iwPzBjmrpz
	 f9CHs9qKK6Sci6hTTOrxvpckbNbfwgpuOnQr3knUzrSUE+NdkIY+GXzAql2Vn+Z5IhCY3
	 zaTPC4TXBmkfBbXID4AaVbJeX3Bq4neWU6JRH7dINJUKg/L2rgMTtYWEvmleqUT0xCYxO
	 vw+uoReT9H+cnACqvoSU8InNUfksEQFtKY8UeCcTd/3b6ELf8gHPDiNW4v9zhJGFy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tTwl8TZV8LarRXwlnLiuCYzgE1tBYV0bYonbRpUT6HM=;
	b=ZgDHWn7UkkAUhePwoMqzpMy1uTY75McyRLOPAJUnIBhdmz0J3hyALNWFzzEr7IQmQ6Vc
	 wRu0owjUrqlVdStJOMJFfps0Za6z7jPMXzurJxDxBHJQn76ouoQNbrl54TZvRNUv+OIiW
	 0jFzNXXeoK6VIBytXjXW8rqdZjfr5zJY59rmv2EmCIqgK5xmel/Udx+RcPfRNe0yY2JDy
	 WrukcEaZbYSNnRzgjwJQgTGITUkrXWyK/RVEtXP0FB88nLOt1fz7WBF1eM7iW5XV6mOpQ
	 rNlWgftzlHmAh1zOA4YMPxbosb9kBLBbF/EIuWYdd7zP94JCoxQKMQzbuehKhXoaaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftHndaax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A117606A330;
	Thu, 10 Dec 2026 14:53:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ftHndaax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA6681F00936;
	Thu, 10 Dec 2026 14:53:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914424;
	bh=tTwl8TZV8LarRXwlnLiuCYzgE1tBYV0bYonbRpUT6HM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ftHndaaxpIXdfSFrvAkAhYC8RPJf1ttbTGhsp4+BG8YOWalD0OQcKd1sSisAtOYHi
	 xxZ5kW1+rCWxbRi0+pbbRlq3rLYzwG/P4r58osQ6qbVfa8BX2zZE2Q3oQ3sksxv/jZ
	 +VYEaOzx7SGtEVdDzHLY7jFYuxFDrKbvjR3SmmDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 261/592] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Thu, 10 Dec 2026 14:35:32 +0100
Message-ID: <20261210134039.116804724@linuxfoundation.org>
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
index 2e5e7e647133f..506c591a3757b 100644
--- a/sound/pci/hda/patch_realtek.c
+++ b/sound/pci/hda/patch_realtek.c
@@ -7018,6 +7018,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -7813,6 +7814,10 @@ static void alc_fixup_headset_mic(struct hda_codec *codec,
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



