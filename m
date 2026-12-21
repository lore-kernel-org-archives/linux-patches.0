Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870123;
	b=O/AYcY1YS2BeJSgleFxuISX+OQVeYNWJhhcQ8w+z1M+hqdiG/J2JANtcjJmdMo5e4eEv
	 bEVpuYYJv952lTpEAGF8yw3WMdoFyBu6cr8bEKLYsaY4J6zEMXrNdUqmvom0iCCEyK3cY
	 T2CXjW4Ne68ASWyRXgH6FwAvrcipZfzgjpT6gJzod+bPQQO5Vx017zgKQiLpE/8OCtwIH
	 CxgQTZcTX//tlLCLI3MvSON7/Zlk1/6vdLJQSqHUxbTSP1gtgYUP6dt8ZCv2vk5AadMLz
	 lVU5HSvzPDV6YebNKGgYAZ1E1j25R80pfJYJqebPHDx3z3AV0YDVhQ9qjXa+HaMxgjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870123;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LkW/IoOXt0ZuflS/GrW9jTbbScSU+C3FTnZILIUqOTY=;
	b=dFe5A5Jf2uqStM439k4QhUMvSLNkcXC8TrqllrOXlWAfzaAQoYDM/EehcN8WY0eglHow
	 7+O1mMNSkIUH2ksTlCoA1KbfwoddL8a3srCaCdVlgeQOnIy2ecxWBLRWm1FnFjfEgeWiI
	 2J8gdMamE6vjKzCIbFgwOa9XkCijqqyQBZS9BcWFrBrmSzNSX707mRE3jlwJolAI1vnUp
	 7ZR6EkPxnJmJQiARCPGVLu/4lKfO4JYW8C78FDF3Io5gDb/wOzqNX2zc0mk0k0gosjzzy
	 rHGaNhCv3IlJGF0VokzmywJk06j/h4MFWjaH6DB2NIkOok0s3coUD7wamV71WCtlhaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMOawL6g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3AE6606A31A;
	Mon, 21 Dec 2026 16:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMOawL6g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06CC61F000D9;
	Mon, 21 Dec 2026 16:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870122;
	bh=LkW/IoOXt0ZuflS/GrW9jTbbScSU+C3FTnZILIUqOTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tMOawL6g2fTXt2GlHeKMu1U9lhCRP+JJ1BeuiU+GBCeAX2M2vdFW0tN6M79VgWV/+
	 b7Ftwl5P5roeziQb19wsDZobAagtRRZYkEKRpgpgrp5UV1VrnZeo1Osr50ZOZwuSAW
	 5XhMDxEeIqm+VVpV32LmunbhFDOUJPf8f6+3LAVM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Fleming <matt@readmodwrite.com>,
	Marek Kroemeke <mkroemeke@cloudflare.com>,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 273/336] veth: order rx_notify_masked store before __napi_schedule()
Date: Mon, 21 Dec 2026 16:53:34 +0100
Message-ID: <20261221155109.725592154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Marek Kroemeke <mkroemeke@cloudflare.com>

[ Upstream commit 3eebbf8fa9964c7d1c197d62f6610ed6309dcbbe ]

__veth_xdp_flush() stores rx_notify_masked = true and then calls
__napi_schedule(). With threaded NAPI, ____napi_schedule() sets
NAPI_STATE_SCHED_THREADED with a relaxed set_bit() before
wake_up_process(). An awake NAPI kthread in napi_thread_wait() sees the
bit with test_bit(), without the barriers in wake_up_process().

On weakly ordered CPUs such as ARM64, the rx_notify_masked store can
become visible after the set_bit(). The kthread can then complete a
full poll in between (masked is rq->rx_notify_masked):

  producer CPU                    NAPI kthread
  ------------                    ------------
  WRITE_ONCE(masked, true)
  set_bit(SCHED_THREADED)
                                  test_bit(SCHED_THREADED)
                                  veth_poll()
                                    napi_complete_done()
                                    smp_store_mb(masked, false)
  store masked = true lands, overwrites false

  any producer CPU, later
  __veth_xdp_flush()
    masked is true: skip NAPI

Now rx_notify_masked is true while NAPI is idle. __veth_xdp_flush()
never schedules NAPI again, and the ring stays full. We saw this on
ARM64 (Ampere Altra Max) with threaded NAPI and a qdisc on the veth:
the TXQ stayed stopped for good. veth has no ndo_tx_timeout, so
nothing recovers it.

Without a qdisc, veth_xmit() drops the packet instead of stopping the
TXQ. The stuck queue then silently drops all its packets, until the
receiving veth goes down or the last of XDP and GRO is turned off on
it. Kernels before commit dc82a33297fc ("veth: apply qdisc backpressure
on full ptr_ring to reduce TX drops") drop in the same way, with or
without a qdisc.

Commit 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
opened this window in v5.17, when it moved napi_schedule_prep(), a
fully ordered atomic, before the store.

Add smp_wmb() between the store and __napi_schedule(). It pairs with
the kthread side: the test_bit() control dependency in
napi_thread_wait() and the fully ordered try_cmpxchg() in
napi_complete_done() order the later smp_store_mb() in veth_poll(). On
x86_64 smp_wmb() is only a compiler barrier.

The ordering gap is in the threaded NAPI handoff: ____napi_schedule()
sets NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). A barrier there
would also cover other drivers with the same pattern. This patch fixes
veth only, to keep the stable backport small. A core change can follow
separately.

Verified with herd7 7.58, with the LKMM of v6.18.65 and with herd7's
arm64 model. Without smp_wmb(), every test reaches the bad state:
rx_notify_masked is true while NAPI is idle. With smp_wmb() in
__veth_xdp_flush(), the producer handoff tests report Never, also with
two producers, with two polls by the kthread, and for arm64 with
dmb ishst. The tests and results are here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Fixes: 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
Suggested-by: Matt Fleming <matt@readmodwrite.com>
Signed-off-by: Marek Kroemeke <mkroemeke@cloudflare.com>
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Link: https://patch.msgid.link/20261209135831.191149-2-hawk@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 8929deb9d2edf..e79f87d58f1d0 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -305,6 +305,10 @@ static void __veth_xdp_flush(struct veth_rq *rq)
 	if (!READ_ONCE(rq->rx_notify_masked) &&
 	    napi_schedule_prep(&rq->xdp_napi)) {
 		WRITE_ONCE(rq->rx_notify_masked, true);
+		/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
+		 * Pairs with try_cmpxchg() in napi_complete_done().
+		 */
+		smp_wmb();
 		__napi_schedule(&rq->xdp_napi);
 	}
 }
-- 
2.53.0



