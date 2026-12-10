Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910966;
	b=PEIICguvFq0zJs5zgwowWi1FeEny/ZsvF36i1Ifwv7hxIZdzt22lJ7EzYjo3BUPhpwMx
	 O5WEgvKE+1I3ExvLkjvyzsTk2FGsvX1iG+bofBHwzfhzlYKxdkdgbSoLTzproNw8qFxN/
	 N3y1QnNquqiyBx/S6xPUqbK8Ykbixz7YdsvfZ72cY5IJFbiZnFLVtKuxzcQKKWjyZw7U7
	 tS9gXPZ5acQJHT395WVgv0B0t47jqJq9d3mX5jNFG+/QAl3TcA91Bjs/yhO/RqUTBxPMm
	 bPBO1WX/7NZVUDObqSP3rThoi5XXkv+aJqpXni6wcgGFJrty4A3aLn1mgmGJt9aWVTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ei3eH5Mx2jCIqvtRK1hZzQH0fi+q9NT8vr3gId6wPco=;
	b=c9UnI3j31kyqfWsg1+G9OOiw+Ju3AbkoqR3uzX1zAotfXJkt2EexbMoASlyQ4uEOTwVA
	 gfBpgT8nXBq7dhZV39Sm48HPCsylMvGmUMQ5Zoq7vRtMRhMKAHz7zIMpdcv5kUYE2tM0q
	 onQ/7bJwy6MIwK7bTSeS8mMcZoK4jmKzdH8LEweFtErD+9AhuXs29H57piOO/FDQAt5CJ
	 EjovAqiJta829zbqqAy371fAwUBTiPZn6nTsLbPSYhwhCzvMYE3mtWI1tQxWG/+f841Ft
	 MJ53TeeA8fzbMb3l9dPIi0/0w1AnWzDx0KQVlNSs67XeTwuWzp62fO0l7e04j+Nn4pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lpSNC6eY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AA6606A31A;
	Thu, 10 Dec 2026 13:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lpSNC6eY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B301F00A06;
	Thu, 10 Dec 2026 13:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910966;
	bh=ei3eH5Mx2jCIqvtRK1hZzQH0fi+q9NT8vr3gId6wPco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lpSNC6eY4BxJfodBSTFmPpyLtc9XMbZp3xOrr6pzq0r/sDKv0lE2PifnBdmf9HglF
	 Corz10xQDtzi4NhsqXAPmYQmsduZ6QpVjDqSkFNiTvAgjNgFYSgf1cGl0sD66BwbJY
	 lKPLcSy4/dfrVPeMPE+G+0I8w5/MFD5Hs8dX2lbM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nguyen Thanh Nhat <nguyenthanhnhat397@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 283/509] ALSA: hda/realtek: Restore headset mic COEF and restart HP JD on init
Date: Thu, 10 Dec 2026 14:37:10 +0100
Message-ID: <20261210134030.845843681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index b029250ee7d98..dccd6761b12a5 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -2880,6 +2880,7 @@ static void alc285_fixup_invalidate_dacs(struct hda_codec *codec,
 static void alc_combo_jack_hp_jd_restart(struct hda_codec *codec)
 {
 	switch (codec->core.vendor_id) {
+	case 0x10ec0245:
 	case 0x10ec0274:
 	case 0x10ec0294:
 	case 0x10ec0225:
@@ -3788,6 +3789,10 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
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



