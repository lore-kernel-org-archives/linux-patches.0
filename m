Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441441;
	b=qavO/J5ofebgoAZomeFgECu9vKnfQTpaH/vnmFNOh5d8RYpRNfq3ehI5lBj7rfsfsJLU
	 MVuHlqSwdRHKHrBQ84J+NjBMUtWnr8JN5uHD/a5spSqU7+Xh6Tc+17NmotIoT8xNcQv6U
	 ACq0o2rA+e2DJQBOvXDF2yvqw4xi1udEt3GOoabnG2fiRWuwEskZDkkJAJiN/9pNKycMu
	 Fx3miyjnjNowxif3mfQuRTseisASnVtrYrNQAVPjQW6K6T63f2FUO5RUgRq0IcNmhMM6f
	 doMkxdZKvGcxknrx7RYj7Sx5OS08YdrREvJ7JFpI4yU4A4aexNAGm3IZKGvwhA+SpyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=24exCLET43wPkE/kx8XuTuK8aSe1q2YkVH8liXsMXDo=;
	b=ZNmSnEeTDD8nooUHXrIHKFLVROUqCHZUZlKaopTB51kMFC/r6lKAyfruTHId983AzqUN
	 g+P6xzzpyibG0voMwAXqpI1UPx/I0MhBHc0xMOngRfadtnzL+j6JdW1MKRCxDGN1iADpa
	 W93B89s31M/pGzN1geYtpDKbJxdMZjqhNnQOUjyu8APRewQsYcpeytFCsk0j+hVL4i9jH
	 gVXJMpyJgErMg6jOsNPMEc0LiJJlx821aoJPHIP0vnwASyaM0drWDVHS0G9Kq6rxojRT6
	 iWBMSVBqiDYPdG9WsMtpGTEQFV+tIEtNBsR0m/8YWKZN5oc5Z+YoNGupVcKS2+oJjGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jR6QnV/7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 175FC606A31D;
	Wed, 16 Dec 2026 17:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jR6QnV/7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6889E1F00936;
	Wed, 16 Dec 2026 17:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441440;
	bh=24exCLET43wPkE/kx8XuTuK8aSe1q2YkVH8liXsMXDo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jR6QnV/7E+kBYh0wrWaysBsVHIWPa/vxfMYOv7Gcc+zwhFTyHPHZN4HfwkexpxznS
	 +d52g/PWgF+Eqr9yP5tQmRO1eVtDiXucMFJNeoqcvBgScRq7tQ44IJ0PyxZJCMOnvy
	 MYxjVgr7mgeiNvP7EpG+DohK0Qv7tHrx5TjGM0Gs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	J Sangster <jdsangster24@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.12 388/747] ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap
Date: Wed, 16 Dec 2026 15:47:38 +0100
Message-ID: <20261216145316.505005041@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: J Sangster <jdsangster24@gmail.com>

commit 627cd316a87bc3565058d8fdec33cc1274827f92 upstream.

Since commit c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer
unit matrix evaluation"), parse_audio_mixer_unit_v2() returns -EINVAL
when the bmMixerControls bitmap doesn't fit in the descriptor.  The
error propagates to the feature unit that takes the mixer as its
source: parse_audio_feature_unit() returns before building any control,
so the whole output path loses its volume and mute.  Before that
commit, the parser stopped at the overflow and returned 0, and the
units after the mixer got their controls.

The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082) has two
such mixer units, 36 and 42: 3 input pins, 2 output channels and
bLength 16, i.e. no room for the 1-byte bmMixerControls that UAC2
requires (bLength = 13 + p + N).  They feed FU 29 (Headphones OT 21)
and FU 30 (Speaker OT 22).  Since the backport of the commit above
(v7.3.6) the card logs

  usb 1-1: invalid channels for MIXER UNIT 36: input=3, output=2
  usb 1-1: invalid channels for MIXER UNIT 42: input=3, output=2

and has no playback volume or mute at all.

Treat a missing or too short bitmap like a mixer without programmable
controls: parse the sources, but create no mixer controls, so the
bitmap is never read.  Unlike the parser before the commit above,
which stopped at the first input pin, all sources are parsed now, so
the feature units on the other input pins (on the AE-X, the mic
monitor mute/volume units 35/38/41/44) get controls as well.  The
limit of 256 matrix entries stays a hard error.

Fixes: c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation")
Cc: <stable@vger.kernel.org>
Signed-off-by: J Sangster <jdsangster24@gmail.com>
Link: https://patch.msgid.link/20261207165548.334403-1-jdsangster24@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/mixer.c |   20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -2346,15 +2346,29 @@ static int parse_audio_mixer_unit_v2(str
 	struct usb_audio_term iterm;
 	int pin, och, err;
 
-	if (input_pins * num_outs > 256 ||
-	    mixer_bitmap_overflow(desc, state->mixer->protocol,
-				  input_pins, num_outs)) {
+	if (input_pins * num_outs > 256) {
 		usb_audio_err(state->chip,
 			      "invalid channels for MIXER UNIT %d: input=%d, output=%d\n",
 			      unitid, input_pins, num_outs);
 		return -EINVAL;
 	}
 
+	/*
+	 * Some devices have no or a too short bmMixerControls bitmap.
+	 * Failing here would drop the controls of the units that take
+	 * this mixer as their source (e.g. the output volume), too, so
+	 * treat it as a mixer without programmable controls: parse the
+	 * sources, but don't create mixer controls.
+	 */
+	if (num_outs &&
+	    mixer_bitmap_overflow(desc, state->mixer->protocol,
+				  input_pins, num_outs)) {
+		usb_audio_info(state->chip,
+			       "MIXER UNIT %d: bmMixerControls too short (input=%d, output=%d), no mixer controls\n",
+			       unitid, input_pins, num_outs);
+		num_outs = 0;
+	}
+
 	for (pin = 0; pin < input_pins; pin++) {
 		err = parse_audio_unit(state, desc->baSourceID[pin]);
 		if (err < 0)


