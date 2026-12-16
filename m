Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443234;
	b=3KHQsQZOM//NisWOzRPVSD7Uaw91ZT67DcimZJLXUDucRWyl+Qh/ASbm0+5tjM7I0u4r
	 Jiq2ASophm++GibMznlXxZ+Hoa95kJ8G+qE2kbBHFMwbq9e2+Wtnw6PNIkbhPsILaERIV
	 3/qgxk3WSBssuN9X/+WCPPG+uUkV3dLyt9OPulMrMbF/0BF+tWHCkjAQyEUTJYHFJR2iQ
	 1rr5yRkTko3LhfbZs38hTNNF8gi5Nuxrl0xrOE3jn5bHR1ev/D7IdWCo79E4xIdTXzs/W
	 GPA4AkSd8O/XoZiC6NHPDZcLOgO0FCWId/9TpOsPqzlG/QUOnrsDtXs26ga1djd4REQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AmRlTPvuj0Iz5lixGQGLC+9y020WpmEZdl9zseRgq2U=;
	b=c/udaXPL4Gzmkqh+3Q9hrwc3+B3Tto9WYYt/glSK3MR+05jSba+Xw2wDqb8645sPzrAB
	 99aiXialMidcCKae6GLGp3hLwSgAmtM/1qNmHPT784/U/6rGYJGOwP2Ht098tcXRm4gie
	 2Hhtb+5i6IeMR6dqVHzSHZklfnkp84+Rr2ERFLKZa0xg3OH0u2Rn2S91Cd0e/+ePB5yha
	 slMIZs8k3S6stKJPz+Ruw1IG+Yr1M4OoEi1c6heAQTgdMJBTOMDnNnyZwBLlT/zF1HNy+
	 vCiJSt4ZCMzzfcIMyz3HMTGpOuszM7y7IUKaZv7U9TRdTiLK3JsPzd9EmoWCkwIT4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u76WpxYc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CC0606A31D;
	Wed, 16 Dec 2026 17:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u76WpxYc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7698B1F00936;
	Wed, 16 Dec 2026 17:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443234;
	bh=AmRlTPvuj0Iz5lixGQGLC+9y020WpmEZdl9zseRgq2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u76WpxYcdhhDeYysC8lOv8okRCdQExHA/XU2zlSOvY7FqSeWNzswk5sq544BIEnvx
	 +j/dvU589jCEeBq4b1TSVD4ovqZISJEA7GO6cG0pAL5FsCEGoJ2Z9+v0XrQ2ODoZdk
	 +DPsUuH5x3gyy1s2q36kjXB7oYGjWbXm8fsMrpN0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	J Sangster <jdsangster24@gmail.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 312/631] ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap
Date: Wed, 16 Dec 2026 15:48:08 +0100
Message-ID: <20261216145302.348244767@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2341,15 +2341,29 @@ static int parse_audio_mixer_unit_v2(str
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


