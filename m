Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444059;
	b=Z5Y8d8AENsACvhEYYgYxhtBFW16tXEEQbGZYUVjTvEYPngd8pXrk1Y0mGY1pVyip+kZG
	 092sxQ7Cx/I2r31R3qajNsRvvIO+eNhiQljpHcS60mmLCiPi77JHCP0kSPw6Tq6QF6E1+
	 B4sTKF55ZxIYcWsMPjJMHccBVDIp8BOhqc80ZTc/NMH3wlwFZPylg7/qo7CmBIsC3NWcA
	 GIzk0L5+UhpyFN9SMof2QjMZH+1N3S0MHQLJ7F5ynVN/Y0JW72ZEJX6BuKHUsiZOXyXcz
	 VncyAiJwSAoqQ1/P8/4KX6VKcBDBRJtQ32sCaf4LkxWGh5n65m3qfJF5UQXb5P0YPjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F25WaEvIjB1PWeGw34Z+gwkZ52NAqQhRBCeHXlSmLNA=;
	b=h/DZxBquRyDqSO3vEtGM5OPW3lLfmRtzSrarb1wzhLiexeBL447B66PZGZveaCA7CiWF
	 AAbbNo2RVg/i0arnmBNAEc0FK58TjhkaYlg91rTYusooW4agFR+ce+8pJSK4urULgtGNB
	 x3jxrgmHTpyLAzNEdGiGRqAjIeadGqNQ6/3IU0y6l4yUU3QJz9fL8bjBfX8BJZt2TIq5E
	 B9bdGqGUMac9270yurh9IzmQ2YnYCEBsC1NZYW5TwZd4quuBJN1/kRYBo0JVoqvGC7He9
	 v//KjgehMk1CVQ4/uX9wuA0oHlcRg7HrckNWmPiOb2u+6J3U8Fi5QKennRVxXSUKoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mbTxEKRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A31606A322;
	Wed, 16 Dec 2026 18:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mbTxEKRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19011F00936;
	Wed, 16 Dec 2026 18:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444059;
	bh=F25WaEvIjB1PWeGw34Z+gwkZ52NAqQhRBCeHXlSmLNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mbTxEKRZp6d29O58rc2f6Ac9hQ1+OHqE1zDtl00DN0RsKQanFrZso33+4N7s/uLEu
	 N8Oa/2Ibbjxog5bD6HPmWX9PhdCtLgoNra+bF/VrQg2eQ4l5cRumqXDQ5lcniryVYs
	 i2dr9lHNvKEbqTX/Qr5m84p1ggc+oF3ZGk2vigTw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>
Subject: [PATCH 6.6 606/631] misc: fastrpc: drop the DSP-response reference on channel removal
Date: Wed, 16 Dec 2026 15:53:02 +0100
Message-ID: <20261216145310.349381719@linuxfoundation.org>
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
@@ -2441,6 +2441,13 @@ static void fastrpc_notify_users(struct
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


