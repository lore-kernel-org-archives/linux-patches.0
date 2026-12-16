Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443643;
	b=47sMw8cF1ZfWmVZGwQoff9VnI+hc3ACev6SfMM1VFKFpnYkyrMjCZasv4/+Uo1jfHuSu
	 Wby0Fvr17j73EU1xR0PMfDfj1bQXio2dOoY1RrPgwJkUCHcIa+aHIm1ov7A87FV9O3kgj
	 2DLTYv5Qag5LbLlWUqPmpgCSjSVvRyDU3OtTOi3yoSS9qR97fv0LcuDzSunx7LKvqjk6e
	 gwHAs2NIV/KfxtbA+pjVc/jmTGr+yzzmlzua8KdMi8DsrCAi1VEnNq2MeAQlQEelOpvlp
	 Oyan5xsD/vujotitxbFyrfyuGAdIz+Fd2FON/or5oPYo+v+bg6+TklQux8OoICcHB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vK0J9DKVg0LrdxuhEcT5Fz6RhfoygW3Rxc2uFISdhYo=;
	b=relPHQOE2/LA3qXehP0FqTJDCx7QoBa9QNCjsgNEr8CsZHu4F0wM16eQIE9QqU76wemx
	 UVjD8ZC+DLrC01akTQe4CGfJU4YA5a0n5wR4Khs7+gjkpoxb/0s9J2W4n8z0oTry21fup
	 MbGAWRSy2wxNohAdtXAKxLTzw3bCf9S2WEPJvpFYRj6V4s39qLYmv4TRPdB5PTwQGwPs+
	 aJWfTjua90hOxxVEWr8dE1gqocZMw/XGpGmsJ1kWOtcTJuCH3WAElfWnwU5sTSoLicJe0
	 CO3N6JiX+XHfsw/XjTH+LhyDK6JGrr/L/i+7uH+GBodqFdOUzwgCyKvVjXD6Qg2OCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NC83BnAL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C272E606A324;
	Wed, 16 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NC83BnAL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362001F01566;
	Wed, 16 Dec 2026 17:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443643;
	bh=vK0J9DKVg0LrdxuhEcT5Fz6RhfoygW3Rxc2uFISdhYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NC83BnALrpSIZACTotB5Y5NA4nG8wUd8RCwrJIaCZIIQkr2pvNGeAODB6loTI35Sf
	 8NgKRlCHrUGA3gPzELv2fe2DnGFBqsVUhXcU7m9wxeSWP9RwDTgq8J6NLuqVaBV5RZ
	 t5ydzQndWR6QdLEVoa8K23+5z17U+E3NckN74SN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: [PATCH 6.6 460/631] usb: gadget: u_audio: call period elapsed under the stream lock
Date: Wed, 16 Dec 2026 15:50:36 +0100
Message-ID: <20261216145306.282739607@linuxfoundation.org>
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

From: Yaohan Li <shunsheng1218@gmail.com>

commit d16f1dbf64a44271f6d247148fd602299edb09c2 upstream.

u_audio_iso_complete() drops the substream stream lock before
calling snd_pcm_period_elapsed(), which re-acquires it internally.
Between the unlock and the re-acquire, a concurrent close can run
through snd_pcm_drop(), finish the PCM release and free the runtime,
leaving the period notification to dereference a freed runtime
(runtime->fasync in snd_pcm_period_elapsed()).

Keep the stream lock across the period notification and use
snd_pcm_period_elapsed_under_stream_lock(), the API for exactly this
caller-held-lock case, so the callback's runtime access happens
inside a single locked section.

On final PCM release, snd_pcm_drop() takes the stream lock before
runtime detachment: an in-flight completion holding that lock
finishes before STOP can proceed.  The STOP trigger clears prm->ss,
so subsequent callbacks do not enter the running PCM path.  Runtime
detachment happens later and is not itself protected by the stream
lock.  On the gadget side, u_audio_stop_*() dequeues the requests
before the endpoint is freed.

KASAN reported the use-after-free in u_audio_iso_complete() on the
unmodified kernel.  With the callback stalled inside the locked
section while a concurrent close ran, no use-after-free was reported
after this change.

This issue was investigated and the fix was developed with AI
assistance (ZCode/GLM-4).

Fixes: 773e53d50e227 ("usb: gadget: u_audio: remove cached period bytes value")
Cc: stable <stable@kernel.org>
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
Link: https://patch.msgid.link/20261105114309.970899-1-shunsheng1218@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/u_audio.c |    9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/function/u_audio.c
+++ b/drivers/usb/gadget/function/u_audio.c
@@ -156,6 +156,7 @@ static void u_audio_iso_complete(struct
 	struct uac_rtd_params *prm = req->context;
 	struct snd_uac_chip *uac = prm->uac;
 	unsigned int frames, p_pktsize;
+	unsigned int period_bytes;
 	unsigned long long pitched_rate_mil, p_pktsize_residue_mil,
 			residue_frames_mil, div_result;
 
@@ -271,10 +272,12 @@ static void u_audio_iso_complete(struct
 	/* update hw_ptr after data is copied to memory */
 	prm->hw_ptr = (hw_ptr + req->actual) % runtime->dma_bytes;
 	hw_ptr = prm->hw_ptr;
-	snd_pcm_stream_unlock(substream);
+	period_bytes = snd_pcm_lib_period_bytes(substream);
+
+	if ((hw_ptr % period_bytes) < req->actual)
+		snd_pcm_period_elapsed_under_stream_lock(substream);
 
-	if ((hw_ptr % snd_pcm_lib_period_bytes(substream)) < req->actual)
-		snd_pcm_period_elapsed(substream);
+	snd_pcm_stream_unlock(substream);
 
 exit:
 	if (usb_ep_queue(ep, req, GFP_ATOMIC))


