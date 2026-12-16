Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438678;
	b=b9FkVBCSZwUS4zeCT2ZXykP3J3PMF0X0yaaJiO6fCHvdDL+xBJVdg9rraHpJyt6tuT6J
	 2et/++894d28fRpwSkBPoqLmecIzzrUbAT6FOC0PAARneSDiGD20yV3XYy4Nr3f2NTMLb
	 /cbXQnm5NYUu/e9ZUwzQ3SLqWBmSQoCL69irgTU6LQ3UulgEEDEx79rGsvwM4GLIMQNSL
	 BKk+tHRVRlFNueGvfNTLa8tBvNTC9r0Efmx8h0QfF+xwfee/2Z5dJlOKsrR3uq0EtvEgF
	 mnvIFpmoxS+Twm5IEw/lv9dw4nsMhL8jV1zkcg4IShE+WVc3QTqC3m3OOpm2VBgrxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=agK0TM+zUZwjWLtun3R+OqosVh9FLhcCSLc+WcRD6j4=;
	b=SCM1NcCKyWIgBvx3RWr8sONOylBZk7IUhN/rHq7NKEsm8i2vwEMQA0m6SAc0NGHZtM/A
	 O2GfRMeh/vgaQdlFUr99ABc51qwIMytTVM1NmU87vTlXpO536AJPnEcni/RV5FWJpcdOz
	 r3Nbi0r3BIRADxGrhQA2DZol55ZtDBT1tE1iGgTz4leD0esE1HxLYl2NkDaTTZqIMjgHP
	 V6jyha+7tK7tAPHTxrC47Qj9pH5a9XQt2nVMEnCItK4CNkL8CBjUKk4+m/tOsmR3qxh9q
	 FzBATNiVJh5y/vmyvMXQbKkeJRJAzkB4H0QV5fQgH/EEmS94WAEPUJbxR70zHjFssyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUqDhSlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D35B606A31D;
	Wed, 16 Dec 2026 16:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUqDhSlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58F7A1F0156B;
	Wed, 16 Dec 2026 16:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438677;
	bh=agK0TM+zUZwjWLtun3R+OqosVh9FLhcCSLc+WcRD6j4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sUqDhSlg1q83E1IdO9K1UhGRv9OZ/ebfEvqVaqMzANqcjTSmfZ0A3Oce23m1Tcby8
	 YFd5qMxFn4zUV4NbJZclxf8AbF6/x/sx5nwUlxXBvqOJEoAHnyi+rDiUgzQkbHodp3
	 p3DXS3J3SRevCAw8Oo+VGl9q0Ap36G/KruKkmt4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 427/986] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
Date: Wed, 16 Dec 2026 15:44:46 +0100
Message-ID: <20261216145339.360219177@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ismaïl Bahloul <ismail@ismailbahloul.com>

commit d6d13c617d694beea9f5b00b1395bb466533b0ed upstream.

The Babyface Pro mixer controls keep their register index and their
value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
Commit e9606148a671 added the main outs at index 992 and widened
SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
shifted by 9, so bit 0 of the value now lands on bit 9 of the index.

Writing an odd value to a crosspoint (index below 512) therefore sets
bit 9 of its index: every later write to that control goes to register
idx + 512 instead, and the control reads back as value | 1, until the
module is reloaded. alsactl restore of a saved odd value does this at
every boot. The main outs already have bit 9 set, so they always read
back odd (an unwritten one reads 1) but keep their register.

Shift the value by 10 bits. The 18-bit value still fits.

Seen on a Babyface Pro FS in class-compliant mode, on 7.3.6, writing 1
then 32768 to "PCM-AN1-ADAT3 Playback Volume" (index 168). Without
this patch the second write goes out with wIndex 0x02a8 (index 680)
and reads back 32769. With it, every write goes to index 168 and
reads back exactly.

Note for users: a state saved by alsactl on an affected kernel holds
1 for any main out that was never written. The old kernel skipped
restoring it, since the control already read 1. With this fix the
write goes through and sets that main out to 1/65536 (about -96 dB),
so those outputs come up nearly silent until the level is set again.

Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer elements for RME Babyface Pro")
Cc: stable@vger.kernel.org
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
Link: https://patch.msgid.link/20261209160813.28623-1-ismail@ismailbahloul.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/mixer_quirks.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -2770,7 +2770,7 @@ enum {
 #define SND_BBFPRO_MIXER_MAIN_OUT_CH_OFFSET 992
 #define SND_BBFPRO_MIXER_IDX_MASK 0x3ff
 #define SND_BBFPRO_MIXER_VAL_MASK 0x3ffff
-#define SND_BBFPRO_MIXER_VAL_SHIFT 9
+#define SND_BBFPRO_MIXER_VAL_SHIFT 10
 #define SND_BBFPRO_MIXER_VAL_MIN 0 // -inf
 #define SND_BBFPRO_MIXER_VAL_MAX 65536 // +6dB
 


