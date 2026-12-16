Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439796;
	b=HyIJzbN/k/UCNjBfN8f7Go+DJCd9u8CqLaRMDKMc0zDWgd66Y65VhIUeDQRmrsJIHL7R
	 bTcTQDINtYb78RvzEgUIC3Gjz3p0JGOn1O5NwLu8D3jU2ES7+eoQ3iVorNAFoiG5qvIQh
	 jpdgHVS4lRhwQfeqIdtdk2WpighOWifnRHkJWu91vglQn6j6XFoh7BaOXTuoiLIHicU/t
	 9yU4IdDFcHsfR4hjaZ5+8xQ5Qorqlkh/9tQs2ILAeGAn6l09k3PFpaxDQO+9cyuicKyNn
	 rvFojoNFJ5/rU/bEcgadCOfp+L6qFpviFKXZP30G1FJ+UnYivhvAyZ8ft28k1f98kow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V2Tmo55R5cBdrnFMdzrwtGlm5gsQm0LImQL6V7vjTuU=;
	b=yE742GY2zgp6QoAEmlPdHiZSMLktPhMgqpfOC1wyaYsg89uPFfVAwdfDJqO2quDJku98
	 zc72X/ewfx3szYY6AjHBqY91o98CP1PuhY/ZEhVggipK0ZNXfWrRBUxFshIbL5H/xQ1wl
	 1hobxJ5tjpWMyF46+vEmJzOSNS0GCTqnes65orga0lbhXF/1ok9HbG9KfvseYle7TbhGE
	 YMyoB0M+/K+7IRBN92756FaTK/AMdY6VM4aqBQF4o83XWzLGh1TWF+JndSHCvZ82LMzvz
	 WVQnVM39lrR+2EXURy++yQcYou/OWrE2AOpW4rTpokOkAqxDDDzuipfcnL4gH96UzhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tWCkgjLk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5DD3606A31D;
	Wed, 16 Dec 2026 16:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tWCkgjLk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AB481F00936;
	Wed, 16 Dec 2026 16:49:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439796;
	bh=V2Tmo55R5cBdrnFMdzrwtGlm5gsQm0LImQL6V7vjTuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tWCkgjLkoaSp5snsexBYY03n6RbTfOG7AUx5AJUoWYf0FiaAGVfGyjsBXpWuxa7ig
	 L3XqwOdwJMs3rYgXcEIneShy3zkHCXWok4Bud4guqprGYUnj4XlBUw6DLPruWFJqcG
	 3cbyR1my6gnglCD6tbIUnXlVYFKElLgHdEeBCq3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.18 824/986] misc: fastrpc: drop the DSP-response reference on channel removal
Date: Wed, 16 Dec 2026 15:51:23 +0100
Message-ID: <20261216145348.670060757@linuxfoundation.org>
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
@@ -2446,6 +2446,13 @@ static void fastrpc_notify_users(struct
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


