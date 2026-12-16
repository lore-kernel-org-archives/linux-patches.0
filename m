Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441757;
	b=z3pLyPq6nN4/at2+IuV2ucAPB8srQPbi1f8LqF/kKN1TKDpF96ea9oHRoY8GkrZc0bfN
	 daAQ+J/TSt10WV+PI11XFmGiQEByHpEgFv3rl6Lf3AXoBYmlyCFqWDWFlreNt5Qn727Km
	 I626c+QVGdQDh0btQExVgS/+gzgLpuuH9SD1BxEJy+uaD/GqJPFevMrfXDeZvh7l0ezp2
	 b0VDzPqj7jlT4xxRuszYOF6ZXvgJEUxAWpyN6+vU5d3rchVoqp2hFq3wUeMeR7VAVuWNe
	 bVwOGd/WV6xk3D1Wtz6T21lxq/FotbzAPQKaXbf1VCyr7LRi+a2PzvUDAnD4ATrn2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R8GhhqKu1qBCLcicxaItoCbdoje2nV0N8+0NnRgK3KM=;
	b=FWwMdpG8mdSm5vpzaTmsDfs7QcyYf4wP8MQ+kJCWRR+QRkmtqBFIigqHZ+NBbJPb+/XJ
	 Fw3WbNfRYUPMrTElDcqo/+4XPsGWZLXvRilAqo2PqHWTMj6/mroIgPimD9FnsASYu7nIM
	 ZtYm9SMdfg74ud6lkAh0DFcew9taRD/fCfUv5OBWnmVQU45/c4Hed38Re393jqLJ+cj61
	 xpb3hCPCdlnxw3F8F2C7gDoAh/230W2n3AGs+z/8qvQxjc8wUoD0btcu+6G/uwjeqvWFD
	 rmX0CgL2LkS8bACFvDtYTAUUkEtTLggsRnlHq9XRD0Fepj0EvRTzxn7Pg+Q9nyw/wfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=argOSUQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22F1D606A31D;
	Wed, 16 Dec 2026 17:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=argOSUQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76A901F00936;
	Wed, 16 Dec 2026 17:22:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441757;
	bh=R8GhhqKu1qBCLcicxaItoCbdoje2nV0N8+0NnRgK3KM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=argOSUQ1goBQkrxELi721dqetePJs2GYrSyoPECpz/q8TC7iMUB4pZl3zYfPgBiCq
	 DsO4+CvMfypnDzfO1F1Nbi9zReVAUDPrCknV9ZS5O53VPr2PzeXg6qc9a2bmWbeAOc
	 xKkTM6DQ21ExlpAcFHuM8zGjBbE+9RgoTfEcIFvg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: [PATCH 6.12 537/747] usb: gadget: u_audio: call period elapsed under the stream lock
Date: Wed, 16 Dec 2026 15:50:07 +0100
Message-ID: <20261216145320.313578914@linuxfoundation.org>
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


