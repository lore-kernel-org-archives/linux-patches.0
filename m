Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434841;
	b=uf9yaUaJNSL7As3RZezZ5EQKC6N4Cd3p4FxJ45YF9iOpUJpAYOKlBgNyJJBptu3H/ZXZ
	 iLBo2yqjM2Gfhg0idtTxBf8d0FQbJUtgz7qicOlBNPZoAISDrtKhv5SBht6GHIUTVX3Hn
	 eZ/aQlnSSKF7KSnVmbAK1fJJsVA7drUHV0WmuISvwHV99Zilx6M9aiFvDyLP2OPoOX9Dw
	 lwaQOT+pAdtoWraRU1zW4C7g4sK/i1K3+ufXGDv+RV8kCR7WoKsiMUF6ca3AKHFiJIwOX
	 vh8t3baIghTi37lY/gDkR/rFNQ/u4/ZDxvj1uG3d5hngobdzrob35BKaYifiGoGgp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434841;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qML12hmvmfibOysVdQ2Dlr+z1pjeYW6XOtO5P50NYDM=;
	b=s6iyKm5vzCZx6nI0FaAEXl0l62eVkqpOCZTBf43w+VD9Xf7gdj1CD4RIhpiokMX8kEe4
	 Z7z3RDBvMdX+IR89rcZaAZjvB+gPy3YwKhxJW10W+PkFRuQ3w/u/U1IX6m8CEHwYuXIp4
	 ABiYFjUmZ+L2usP8FZmwtWtCZD8l6Ey9URNKMiBhIr7xRUnFuiYeW81UDhSP0elDgMGKc
	 b/a/aElpgT8//O2uwsPMJRX2zKNAkb8TRoJkhFJabWO9puaeBQU+Ed0eSYFjUmrv2L6Xb
	 LCNZYSwdP+0FvScZmd0jWhZFvjer675SGDJitlhTCFYi6wHMv2T8RJPyLBHr1Gj7bdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=slaAki3F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F7F606A31D;
	Wed, 16 Dec 2026 15:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=slaAki3F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60BD1F00936;
	Wed, 16 Dec 2026 15:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434841;
	bh=qML12hmvmfibOysVdQ2Dlr+z1pjeYW6XOtO5P50NYDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=slaAki3FLBnIb0kJ9O3Sbs1MUexrJLJAO0AG30GwvfssDKctrXt4b8fPfw/H1+ZuV
	 oKekMWnBoKEGxQmbRUUh0qz+SkKNQv0YGtBz18uwYRKQg0gRq3LVS2mulnAhltiyIo
	 EtoWbZ8VdpSQraoiE6inpjaXk5WphfaTwI2B9+cY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0487/1124] ALSA: usb-audio: Fix missing 64bit conversions for 64 channel enhancement
Date: Wed, 16 Dec 2026 15:43:48 +0100
Message-ID: <20261216145354.674896806@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

commit 9b7d2f4e334e15ed0b854bff18b7e6bcbe89f847 upstream.

The previous fix to support up to 64 channels on mixer misses a few
places and some remain still as 32bit int, which would lead to
misbehavior like unexpected writable elements.

Cover the missing conversion to 64bit.

While we're at it, change usb_mixer_elem_info.master_readonly to bool
for clarity, too.

Fixes: 16ee07bfa935 ("ALSA: usb-audio: Extend max number of channels to 64")
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/mixer.c |   32 ++++++++++++++++----------------
 sound/usb/mixer.h |    4 ++--
 2 files changed, 18 insertions(+), 18 deletions(-)

--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -535,9 +535,9 @@ int snd_usb_set_cur_mix_value(struct usb
 			     int index, int value)
 {
 	int err;
-	unsigned int read_only = (channel == 0) ?
+	bool read_only = (channel == 0) ?
 		cval->master_readonly :
-		cval->ch_readonly & BIT(channel - 1);
+		!!(cval->ch_readonly & BIT_U64(channel - 1));
 
 	if (read_only) {
 		usb_audio_dbg(cval->head.mixer->chip,
@@ -1363,7 +1363,7 @@ static int get_min_max_with_quirks(struc
 		int minchn = 0;
 		if (cval->cmask) {
 			for (i = 0; i < MAX_CHANNELS; i++)
-				if (cval->cmask & BIT(i)) {
+				if (cval->cmask & BIT_U64(i)) {
 					minchn = i + 1;
 					break;
 				}
@@ -1464,7 +1464,7 @@ no_checks:
 	} else {
 		idx = 0;
 		for (i = 0; i < MAX_CHANNELS; i++) {
-			if (cval->cmask & BIT(i)) {
+			if (cval->cmask & BIT_U64(i)) {
 				init_cur_mix_raw(cval, i + 1, idx);
 				idx++;
 			}
@@ -1544,7 +1544,7 @@ static int mixer_ctl_feature_get(struct
 	if (cval->cmask) {
 		cnt = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			err = snd_usb_get_cur_mix_value(cval, c + 1, cnt, &val);
 			if (err < 0)
@@ -1579,7 +1579,7 @@ static int mixer_ctl_feature_put(struct
 	if (cval->cmask) {
 		cnt = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			err = snd_usb_get_cur_mix_value(cval, c + 1, cnt, &oval);
 			if (err < 0)
@@ -1861,7 +1861,7 @@ static void __build_feature_ctl(struct u
 				u64 ctl_mask, int control,
 				struct usb_audio_term *iterm,
 				struct usb_audio_term *oterm,
-				int unitid, int nameid, int readonly_mask)
+				int unitid, int nameid, u64 readonly_mask)
 {
 	const struct usb_feature_control_info *ctl_info;
 	unsigned int len = 0;
@@ -1900,11 +1900,11 @@ static void __build_feature_ctl(struct u
 
 	if (ctl_mask == 0) {
 		cval->channels = 1;	/* master channel */
-		cval->master_readonly = readonly_mask;
+		cval->master_readonly = !!readonly_mask;
 	} else {
 		int i, c = 0;
 		for (i = 0; i < MAX_CHANNELS; i++)
-			if (ctl_mask & BIT(i))
+			if (ctl_mask & BIT_U64(i))
 				c++;
 		cval->channels = c;
 		cval->ch_readonly = readonly_mask;
@@ -2023,7 +2023,7 @@ static void __build_feature_ctl(struct u
 static void build_feature_ctl(struct mixer_build *state, void *raw_desc,
 			      u64 ctl_mask, int control,
 			      struct usb_audio_term *iterm, int unitid,
-			      int readonly_mask)
+			      u64 readonly_mask)
 {
 	struct uac_feature_unit_descriptor *desc = raw_desc;
 	int nameid = uac_feature_unit_iFeature(desc);
@@ -2258,7 +2258,7 @@ static int parse_audio_feature_unit(stru
 				mask = snd_usb_combine_bytes(bmaControls +
 							     csize * (j+1), csize);
 				if (mask & BIT(i))
-					ch_bits |= BIT(j);
+					ch_bits |= BIT_U64(j);
 			}
 			/* audio class v1 controls are never read-only */
 
@@ -2276,7 +2276,7 @@ static int parse_audio_feature_unit(stru
 	} else { /* UAC_VERSION_2/3 */
 		for (i = 0; i < ARRAY_SIZE(audio_feature_info); i++) {
 			u64 ch_bits = 0;
-			unsigned int ch_read_only = 0;
+			u64 ch_read_only = 0;
 			int control = audio_feature_info[i].control;
 
 			for (j = 0; j < channels; j++) {
@@ -2285,9 +2285,9 @@ static int parse_audio_feature_unit(stru
 				mask = snd_usb_combine_bytes(bmaControls +
 							     csize * (j+1), csize);
 				if (uac_v2v3_control_is_readable(mask, control)) {
-					ch_bits |= BIT(j);
+					ch_bits |= BIT_U64(j);
 					if (!uac_v2v3_control_is_writeable(mask, control))
-						ch_read_only |= BIT(j);
+						ch_read_only |= BIT_U64(j);
 				}
 			}
 
@@ -2383,7 +2383,7 @@ static void build_mixer_unit_ctl(struct
 		__u8 *c = uac_mixer_unit_bmControls(desc, state->mixer->protocol);
 
 		if (check_matrix_bitmap(c, in_ch, i, num_outs)) {
-			cval->cmask |= BIT(i);
+			cval->cmask |= BIT_U64(i);
 			cval->channels++;
 		}
 	}
@@ -3979,7 +3979,7 @@ static int restore_mixer_value(struct us
 	if (cval->cmask) {
 		idx = 0;
 		for (c = 0; c < MAX_CHANNELS; c++) {
-			if (!(cval->cmask & BIT(c)))
+			if (!(cval->cmask & BIT_U64(c)))
 				continue;
 			if (test_bit(c + 1, cval->cached)) {
 				err = snd_usb_set_cur_mix_value(cval, c + 1, idx,
--- a/sound/usb/mixer.h
+++ b/sound/usb/mixer.h
@@ -86,8 +86,8 @@ struct usb_mixer_elem_info {
 	unsigned int control;	/* CS or ICN (high byte) */
 	u64 cmask; /* channel mask bitmap: 0 = master */
 	unsigned int idx_off; /* Control index offset */
-	unsigned int ch_readonly;
-	unsigned int master_readonly;
+	u64 ch_readonly;
+	bool master_readonly;
 	int channels;
 	int val_type;
 	int min, max, res;


