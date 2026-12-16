Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436251;
	b=TtFQhkrxl/8F9E1tMia5QyDg2g+XF7/HtfjliFWZKNOM2Q/BlCiNoUwIozGp1PMiHiDW
	 t3+No4J2wNkIG0FL+1DwxwdwYfOOmemp0VZ6XCdd+W13f9Ef1vLDpXYVXiSSg6Hz5d1op
	 3vKe5TYm+oEwkkUEK5dBoelZau7J4X8oao1PkmahXhT4R55VQWYnr0qFz56E+EaNxH/KK
	 0EPxVoA7xXDinXEhGZ56qxb4p5hPm39Ls0Iox9cgRrLBlxHWu46PBbJM54nZyLVyhnOJk
	 O1LJQNZzoyma9pC+UJYE0NzYpYKWZWf/7ouy8yR9GlSTEAb31UXoO67zjbGG57rW63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0503hiGzaKrOOoY5sBRjTpq6IEtE+B4/fzSz4Rba+aI=;
	b=nPWPHZcd2nXTlcOfVbVlOeA2GWuB5xxuvJxP6X9z0aItrNmX6WnoNSmJwn0qaNLtUgMu
	 uki8vniqsxKZaAiaZvYJuG/lWzUmnvQPJMAglZhSTNhXiquT/67w+OrgsAFI4Id5pgD33
	 8icoFJnDGp2/2Pb4cdBT8hsLb8j2aa5wQgZP0TSA1spgMLtAIqTuf/S0a05lFkSv9Weri
	 cIcw6hxvmUdUt4pUwQvdma23yo9vGXAsoBaz0NOSciuzEKPAgYFZ5rkDGTSEDG5PGSJAp
	 NT3rvqv+TvbRiGFsKRRv2iQ8DO7xny6PI6OJnZJ8F9HKHsBZ0efN/0jzsMu85ycvm1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ls1Qz9Wo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE6F60A381B;
	Wed, 16 Dec 2026 15:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ls1Qz9Wo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3149A1F01562;
	Wed, 16 Dec 2026 15:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436251;
	bh=0503hiGzaKrOOoY5sBRjTpq6IEtE+B4/fzSz4Rba+aI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ls1Qz9WoG3AgyNifYUKNgTkb9ez/YFuOopWtdMB83U2bHPYqSAY/FP1DUbVfCY5VM
	 Kv7aKzLp3DwV4Q1uAe7+7FhDyDJtMUgETG9NLBxUQcK+/SnkQAW0dTMCSCLYPACVTr
	 UYnyiCMovVxOD1CGyo88FUBNWKoMTCyQBOS5qQQQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 7.3 0982/1124] misc: fastrpc: drop the DSP-response reference on channel removal
Date: Wed, 16 Dec 2026 15:52:03 +0100
Message-ID: <20261216145407.402610445@linuxfoundation.org>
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

From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

commit 5cb8f2410bee3fe47bb152d0878cfce0ed716930 upstream.

fastrpc_invoke_send() takes a second reference on the invoke context
before calling rpmsg_send(), to be dropped later by whichever side
consumes the eventual DSP response: fastrpc_rpmsg_callback() for a
real reply, via schedule_work(&ctx->put_work).

fastrpc_notify_users(), called from fastrpc_rpmsg_remove() when the
rpmsg channel goes away (e.g. on subsystem restart), only completes
each pending context with -EPIPE so its waiter can return - it never
schedules the matching put. Since the channel is gone, no response
will ever arrive to trigger it through the normal callback path
either. Every context that was genuinely in flight (successfully
sent, not yet answered) at the time of an SSR therefore leaks that
second reference, and with it the context, its DMA maps, and the
reference it holds on fl and cctx.

Schedule the same put_work that a real response would have
triggered, exactly as fastrpc_rpmsg_callback() does. rpmsg guarantees
.callback and .remove are mutually exclusive for a given device, so
there is no concurrent real response that could race with this.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@kernel.org
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-5-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/fastrpc.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2690,6 +2690,13 @@ static void fastrpc_notify_users(struct
 	list_for_each_entry(ctx, &user->pending, node) {
 		ctx->retval = -EPIPE;
 		complete(&ctx->work);
+		/*
+		 * fastrpc_invoke_send() took a second reference for the
+		 * DSP response that will now never arrive since the
+		 * channel is gone; schedule the matching put the same
+		 * way a real response would via fastrpc_rpmsg_callback().
+		 */
+		schedule_work(&ctx->put_work);
 	}
 	spin_unlock(&user->lock);
 }


