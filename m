Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438336;
	b=aI+ni/ZMSB2xpBCor//uiG7go/Qa33h9+TuPXv2mVGnmmVTsxcmoOhUU6/o6EK/AqMR8
	 InSMorF4COAftxG2ClktZEIJF7hbThIaZvuhjVT1TCQLS16Y7B9ZXBfTNixDXeTeMjyB6
	 sQd82Ddt9WUf6DXodPgr+vi4GFtv/Yi70V3oRPmTIsLnkyiWVFelx6rmOo0I4kA4lDWjl
	 g+Fg/X0pmi7LG+LU9PrNnms8bB/CkQDGfSQX5U1MmUTIlJyC+hHzKZaV+GR7vD27/lCmX
	 W4MwFC+jMtpidXKzLzJ1NP5Wkk1R+5M/EKRJO85JAGGiNB17Xr60gZX/vde9wZli/KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8OZs9BCNufyMvH/XMaZpxC+vLKMJosF6gTaCz15YsQ=;
	b=0lBw10K1tY22KbO34DNogv30Nxjncq0oxJE9lhRfohkW5JmuT20mthv6raYmBaa6ZqPM
	 /200Pc1UoU2Y9NJ0nfQgDMx5I7NEDm8s7XwYG+GZ/Ebza+e6aP1uUmoEX+MjBfhSqY8rU
	 DPefDotjkJGUfz63mboSrQS8YdDWSVeVTV4zflk2vVJrQki8SG1eNfZj0JCu4LVCYRPgp
	 BteX5QYKUyET5QOxWlDS5xiZUDiDXHJVkeafPRoJqFx9J2YO4vfc3fBC1PGHnON3NEhhU
	 xB5qyi7++tvVpgAR56XHPGVTX2IQ4MRAk0g8FrBODFKwyIFk9wiXP7AU79POyBbTdpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=toYE38ah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA06606A31D;
	Wed, 16 Dec 2026 16:25:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=toYE38ah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CDE81F00936;
	Wed, 16 Dec 2026 16:25:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438335;
	bh=x8OZs9BCNufyMvH/XMaZpxC+vLKMJosF6gTaCz15YsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=toYE38ahM/dxjGg5CuGsiUQU1lVP3IxSTsa2pkj0F5iMSUlt31jR04UcPHFE3xvUf
	 pXCe+dJV1jFq4opOD97+5Sp5WrNEscq6rGOUdI4pkeoD8H4Qb41TWDnIw3Va2BjndF
	 24r/A5TwPR2XRTqVecAUITN8jk03ROR1BnCRmbUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sinan Turunc <enscrpt@pm.me>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 269/986] ALSA: usx2y: Account for every period a URB completes
Date: Wed, 16 Dec 2026 15:42:08 +0100
Message-ID: <20261216145335.816985897@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sinan Turunc <enscrpt@pm.me>

[ Upstream commit ae78fd83cc14f2a3cefd56bd6553e0c6d81031e4 ]

usx2y_urb_capt_retire() and usx2y_urb_play_retire() add the frames of a
whole URB to transfer_done and subtract one period_size when it is
reached. With a period of 1 ms, which snd_usx2y_pcm_open() allows, a
URB of nr_of_packs() packets covers several periods, so transfer_done
grows by the difference on every URB. snd_pcm_period_elapsed() is
called once per URB instead of once per period, and transfer_done
overflows after about 16 hours, after which period wake-ups stop.

Keep only the remainder modulo period_size. ALSA's position comes from
the pointer callback, so one call per URB that crosses a period is
enough.

Measured on 7.3-rc7 with an emulated US-122 over USB/IP and a debug
print of transfer_done every 1024 capture URBs, 45-frame periods and
48-frame packets: before, transfer_done is 150573 after 1024 URBs and
8580141 after 58368; after, it never exceeds a period plus one URB and
the stream runs for 30 s as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Sinan Turunc <enscrpt@pm.me>
Link: https://patch.msgid.link/20261115121638.168-1-enscrpt@pm.me
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/usx2y/usbusx2yaudio.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index f035add1e1b5a..f294e13daa44a 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -84,7 +84,7 @@ static int usx2y_urb_capt_retire(struct snd_usx2y_substream *subs)
 	subs->transfer_done += lens;
 	/* update the pointer, call callback if necessary */
 	if (subs->transfer_done >= runtime->period_size) {
-		subs->transfer_done -= runtime->period_size;
+		subs->transfer_done %= runtime->period_size;
 		snd_pcm_period_elapsed(subs->pcm_substream);
 	}
 	return 0;
@@ -184,7 +184,7 @@ static void usx2y_urb_play_retire(struct snd_usx2y_substream *subs, struct urb *
 	if (subs->hwptr_done >= runtime->buffer_size)
 		subs->hwptr_done -= runtime->buffer_size;
 	if (subs->transfer_done >= runtime->period_size) {
-		subs->transfer_done -= runtime->period_size;
+		subs->transfer_done %= runtime->period_size;
 		snd_pcm_period_elapsed(subs->pcm_substream);
 	}
 }
-- 
2.53.0



