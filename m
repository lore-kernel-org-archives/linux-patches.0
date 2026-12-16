Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444680;
	b=dmX9iURXrUYmi/VRNroBpkky9/oomwpntUuHjwO/CCshLHkCESqAfUwWYCrQXQrWS5ez
	 TQ/mYMrlWO3HvRLa8QG1qP3Bc5IZofa9RZKeQRg/o0CHl7Efcw8ql8vek7CDMfRRRYvGA
	 OtOr0janN/s/V5yLYrh9+/EwMN/kyATDX3YX/H9/8QlvLWXeqY3UhLJc6KDdzwtALNVUu
	 MOLASb8s1fR/+URxiGnG7zs4I5TrjXFNUlDrIjdQ8dRbU0taxiWxP3glVYekIucubyBm+
	 HQqNHESGYsrohxoobXuevnQS4s0IpBoOhUypz/4kEUudKPUpO+k1Ts4eBsWzU9mwMOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s9sqswtMhEY8IMNTt3PDPGgcVXh8dF+AENFwAFUfiQY=;
	b=DFFUDSPulNm0DXruc7KmO/55UqpvtSiM1cYBUWmB0JdQTvc8xathtMtv78AUmH0bLplv
	 R6bSEVo4gxbUOYwezgbiVL0Qbr8PbkWkc6lNm9ZlhwT9sA/ilq4MWD+0W7aU2pIn64hyx
	 zq1hngLYM95WZBwhhdvNaGlfjZphiHTO+CQA6xO7C1IOX5a2PXKKNyrrd4UDRCZaa9WIM
	 m3vPA3AxsTsaak2EEdfNA7pb4hXA+1dgTBhJ0YZUZYr63cLxhqeQaKIrO6LA8eI1IPMje
	 jDT9mtMJN0eDVK8W3Rr5JDIp8QYgZsS7qhhqg1kvM5UPEfWOJUGcui93ETcg2HV9Sxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBSK09eg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60702606A68E;
	Wed, 16 Dec 2026 18:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mBSK09eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B34EB1F00936;
	Wed, 16 Dec 2026 18:11:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444680;
	bh=s9sqswtMhEY8IMNTt3PDPGgcVXh8dF+AENFwAFUfiQY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mBSK09eghVCa5upV1IuchMbpb2NH4LrN2apEul/Q6FuxltYe4i220Mkkb0Ix+8n9E
	 mxeXj89CiS3t4n+GW2IddW+oUM0ko+L/z7ESaKZzK14x7OBkj7SsNziWaclG/lfoIf
	 b4u6V5X51kjmqK9MX4LwaVBy62fhSlL5prKJyMYg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sinan Turunc <enscrpt@pm.me>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 192/540] ALSA: usx2y: Account for every period a URB completes
Date: Wed, 16 Dec 2026 15:47:29 +0100
Message-ID: <20261216145251.443342500@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index cf14721113451..f7ada03d105fa 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -83,7 +83,7 @@ static int usx2y_urb_capt_retire(struct snd_usx2y_substream *subs)
 	subs->transfer_done += lens;
 	/* update the pointer, call callback if necessary */
 	if (subs->transfer_done >= runtime->period_size) {
-		subs->transfer_done -= runtime->period_size;
+		subs->transfer_done %= runtime->period_size;
 		snd_pcm_period_elapsed(subs->pcm_substream);
 	}
 	return 0;
@@ -182,7 +182,7 @@ static void usx2y_urb_play_retire(struct snd_usx2y_substream *subs, struct urb *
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



