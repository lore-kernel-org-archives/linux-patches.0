Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869307;
	b=ciXjzMKhqApgC2UdJlPPjQTYXQNDbEsrOTH1lt49L3u7FtkxpHYd23elY8NhR6UFW9jO
	 dYiaLaHZ+DPNxYUrrjwjAg5AhRZwDzzvgn76hKvHEQ0k2EdOmyL5dwS63DETBWKh/bUPL
	 6l8EVADyOTU5qKbGnXmisKOAXDq6KhXtbAf9sCzDa3qCqTMZvCojLxfTlSPQz+y5hoZAi
	 gTKnXq2JMWNu2AIJvqtQ62pr0c/+xsD/OLr600n1QJwWGH3evW5zFhmJKShY2ppXIRgWH
	 8jit32CT1p74hSPlw7+qmP2AuCHB8jTof/ev5jUn6rL7D8z7Gdg4KtiSSP7UsbkDErg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BPAv/MOmUv8kd1tEQuAfRp5bVp5zzxeOhdU2zHrTE18=;
	b=lfOydr/x5dxw1seDjE3w4a7tWyGcBy0s98udjlod5kByiOxYjb+WARzVCrSe8LPkFPhJ
	 3Cv3KSZZTFFYG3NdFkPk7v++rUved6LXODo0F4ZWB1dZW7OZTWdeOuD0GmVu4yUVAQnfB
	 6Otlm4S8Js2dV49NLrw3jHaHVoKaYRLka14DHIj5cJASglKStcSul6CeynKwgU3iKI1RQ
	 t6Nmdf6R7M/IfPPMIYeUvfXgQ/SHTKEfctbgRkizh4Qgyg2q4KjutB/QOFCrsRHK1EG0M
	 1b4E44+EsycXJRIlBcalTA8g7xDG4q1rzA+m40e6BOlgCRm8U8LmI1VUqnRS5fZzRsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tik4mqea;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B270606A31A;
	Mon, 21 Dec 2026 16:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tik4mqea
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 066071F000D9;
	Mon, 21 Dec 2026 16:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869307;
	bh=BPAv/MOmUv8kd1tEQuAfRp5bVp5zzxeOhdU2zHrTE18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tik4mqea+u6E/EOjeQV2bf7PGK5wQAeWb6slJye/bcMwgE8BEN+gQDu5loTEljc4K
	 CarN1t67naSRmOKuvJaOR21jC9iK8q3qeuB+6ShOX9ulJtLfOc6hHMKnyTpSar8FVO
	 fyXE9UmBm6K16V1AcU1IkqFwGiV34UPFzT24U+CY=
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
Subject: [PATCH 7.3 317/359] veth: order rx_notify_masked store before __napi_schedule()
Date: Mon, 21 Dec 2026 16:53:37 +0100
Message-ID: <20261221155113.394184763@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 2b28448cf9a43..12455f915a068 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -306,6 +306,10 @@ static void __veth_xdp_flush(struct veth_rq *rq)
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



