Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435501;
	b=drMFlX8R69hnXh5XB+J3jhbLfqSPwVZs4abO0sRiky1GxRn1YNx28xMi/Fh/pEcCoM5k
	 rRjcWpsyfmUW5d2Cwf8rdZNNLasufASTVlHLG7NDpNlgzFTV0L4EFma4tXw5xE4/w4Sru
	 Z0WvFaezXf2fPNS9MvJwclF1zydcERB/wPk0SFsW0THfEgHYsBUrnDvkiDgm+il70470Z
	 U/mQxBl4T0Oo/TNJQCWBjz2APLKs5vgKNI1cNm0LhnvdoXTnpNDrXxs5WGEunwi5H5gpZ
	 CJA8XEnDr8rWOTqNTKSKO8eE8Vb/5aE/bvVhR049VfmwLcpPawlmzWAGQlYVZOs0zIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MCQL/5Tv2RU20vtvDtt5uGDvRF7TskccJK5loCXw6ZA=;
	b=N/CVxS8zq4/GSEWbTCvTpNUmmsfZPlkzPVIfZQaGQS+MqmiIgqDeKA/ycJBBkNef2A24
	 yHtD2iV4fIU3Ar3oHbslFLk3Mm1YpIi2+LZpcCg3/14fN5h6hU9TE3+qRol3ppXuQuzCR
	 ISVxeBkr+shKv6OOv/vZG27Ceh9MPpm2Wfz5E0tS8FnFQUmu4xifXyfwwPqJwoRjVMyAk
	 P8GdI1tMFPQU33THF968MrECgOnSWv7KxtcPymp92bOTeqZFa7wa+4WatDQfys0iSgQ7N
	 OTMRtTLFQPimgF3ViM96gbV9kdFjbB4wE+A3PBmwDu7SUVWEIhJvguM0qkWmzLzaTeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cTLxt7HN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55655606A31D;
	Wed, 16 Dec 2026 15:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cTLxt7HN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79691F00936;
	Wed, 16 Dec 2026 15:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435501;
	bh=MCQL/5Tv2RU20vtvDtt5uGDvRF7TskccJK5loCXw6ZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cTLxt7HN+Ox+MM8TxInUeKuDHTt530GZphS8bEy22FHFZs94684QRQuJzeWKXTAXJ
	 ETXWKJdZalMN28duYEksZinTMATfEMvqZ5CmykxOK5UZJxoieymTz7D0NX5acQJTRP
	 vzObbriNAS7Gt8xXBqQtqRy2q6X+mwvDbsejd85U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yaohan Li <shunsheng1218@gmail.com>
Subject: [PATCH 7.3 0722/1124] usb: gadget: u_audio: call period elapsed under the stream lock
Date: Wed, 16 Dec 2026 15:47:43 +0100
Message-ID: <20261216145400.868167974@linuxfoundation.org>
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


