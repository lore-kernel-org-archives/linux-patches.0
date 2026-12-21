Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868633;
	b=FYBXamDF131+ikryouVZ61DoWNzIWoJsgQ7VqbLnFPa4s4N/KvXL1C2e2M2gQh+gLEhZ
	 dTFZXOJpcjyU8cdK4l7G4mLFvpj8PNNpbbprccR1WYv48BSW1aHs6mrX81i8wMQUuyTBG
	 ZAzLYhbnQoZ4XbuOzt3G9aZrxHSbbp4vq/2lnKEpX0ne7NzoDtTk75xjG/1zEgLEUZeNw
	 v8hfWO5Wj+lOvFVuXE231m5RZ1v7C3AxT3e5UJ21vi7JUF1uatR88bbnuW8aO29KEH1n6
	 mOALmAW8Gfk6SCz51o88+OwYzQtPMsanraX4HP6VKpmBwJHNzmkz5T7pESqD4rgzeXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TKr3zwWLA9Iem6dvYjN3gBm9gYvx54oha/sBEcGSblA=;
	b=ImWsaqHNae8Fry3HR2D7V9ux3KV4k0GZDmuOEQnPEvLrE9JQZoXUAmGNLJiaZhTdz048
	 TbQNDAN0q1jtHT7E3Q1BTyQZpknWm99E9EPruF5B65/N2e/SDIXSVQQvZCCmGl39KXnyS
	 np3ii2IDg+rlWu8aNiKKIjEc79QKH9qJNUVXU7PxlQvxYw2464/SKVvM2Xh3P+mYrnw+/
	 z+36woRtRebpd2gWA04ZCeBQ+WzXxRkf0CCqY5L2TY/dRyRKiwV6pgItVD8by5QEOnZ4D
	 CdN5Y+z82mIl8RFllfD3MfySAZS1qV0UaJ76nP+9ugpOK1fdLFqBGHr/ohEr8bfNNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1qgpySK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77C5606A338;
	Mon, 21 Dec 2026 15:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F1qgpySK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F341F000DB;
	Mon, 21 Dec 2026 15:57:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868633;
	bh=TKr3zwWLA9Iem6dvYjN3gBm9gYvx54oha/sBEcGSblA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1qgpySKg64hEDm7kqouacDSJBZWQaylLV/xsITWFtFfha+pJA690+T57RefAdloE
	 x5WTvkTsbVHsOCWCfxAv8HV5A4q6k+ElKalCjbRJugyb4drjmdnxSUUBmTio+qwvJm
	 qq94rXXjZEDGPpBBbj0mG6Qlq3jbHElye+oWEf3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolas Dichtel <nicolas.dichtel@6wind.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 073/359] pppox: drop queued packets on channel handoff
Date: Mon, 21 Dec 2026 16:49:33 +0100
Message-ID: <20261221155107.705366395@linuxfoundation.org>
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

From: Nicolas Dichtel <nicolas.dichtel@6wind.com>

commit a6beb9999c18f98613e49465ff52132969d5f5e1 upstream.

Commit 92c1bf630abf ("pppox: drain queued packets on channel handoff")
added a synchronize_net() call to PPPIOCGCHAN, so that the receive paths
that observed the old state finish queueing their packets before the queue
is drained.

PPPIOCGCHAN is issued once per session by PPP daemons, so each session
setup now waits for a full RCU grace period. With accel-ppp, the PPPoE
session setup rate drops from ~1100 to ~250 sessions per second, and the
latency of pppox_ioctl() goes from a few microseconds to 4-8 ms. L2TP is
affected as well: the setup rate of an LNS is more than halved.

The regression was triggered in CI testing by a PPPoE performance test
(accel-ppp server in a VM using ConnectX-6 VFs, bngblaster client) on an
unmodified kernel. It was validated by reverting 92c1bf630abf, which
restores the v7.2 setup rate, and by measuring the latency of pppox_ioctl()
while PPPoE sessions are being set up:

  bpftrace -e 'kprobe:pppox_ioctl { @s[tid] = nsecs }
    kretprobe:pppox_ioctl /@s[tid]/ {
      @us = hist((nsecs - @s[tid]) / 1000); delete(@s[tid]); }'

Waiting for a grace period only for the lockless receive paths is not an
option, as PPPoE is going to receive packets without serialization as well,
once its __sk_receive_skb() call is removed.

Purging the queue right away is not enough either: a receive path that
observed the old state can still queue packets after the purge. Instead,
defer the work to an RCU callback, so that PPPIOCGCHAN does not block: on
the PPPOX_BOUND transition, take a reference on the socket and queue an RCU
callback with call_rcu(). Once the receive paths that observed the old
state are done, the callback purges the receive queue and releases the
socket.

The queued packets are dropped rather than delivered to generic PPP, as the
callback runs in softirq context and cannot serialize with the
unregistration of the channel. These packets are early PPP control frames,
which the peer retransmits. Before the faulty commit, they were not
delivered either: they stayed in the queue until the socket was destroyed.

Only PPPoE allows reconnecting a socket that was bound. A callback queued
for the previous binding must not purge the queue of the new session, which
is readable, and the rcu_head cannot be reused while the callback is
pending. Thus, pppoe_connect() waits for a pending callback before
connecting the socket again. This is rare, as it requires a reconnection
before the callback runs. As a result, the rcu_head is free on each
PPPOX_BOUND transition. The callback clears purge_pending with a release
store, so that the rcu_head is seen as released before it is queued again.
Nothing is done when PPPIOCGCHAN is issued on an already bound socket, such
as a PPTP one, which is bound by bind(). pppox_exit() waits for the pending
callbacks.

This fix was tested against the reproducer: the PPPoE setup rate goes from
~250 to ~1070 sessions per second, and the L2TP (LNS) setup rate from ~270
to ~710 sessions per second. The pppoe.sh and pppol2tp.sh selftests also
pass.

Fixes: 92c1bf630abf ("pppox: drain queued packets on channel handoff")
Cc: stable@vger.kernel.org
Signed-off-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Link: https://patch.msgid.link/20261208134359.4028549-1-nicolas.dichtel@6wind.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ppp/pppoe.c  |    2 +
 drivers/net/ppp/pppox.c  |   48 ++++++++++++++++++++++++++++++++++++-----------
 include/linux/if_pppox.h |    4 +++
 3 files changed, 43 insertions(+), 11 deletions(-)

--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -641,6 +641,8 @@ static int pppoe_connect(struct socket *
 
 	/* Re-bind in session stage only */
 	if (stage_session(sp->sa_addr.pppoe.sid)) {
+		pppox_wait_purge(po);
+
 		error = -ENODEV;
 		net = sock_net(sk);
 		dev = dev_get_by_name(net, sp->sa_addr.pppoe.dev);
--- a/drivers/net/ppp/pppox.c
+++ b/drivers/net/ppp/pppox.c
@@ -64,6 +64,32 @@ EXPORT_SYMBOL(register_pppox_proto);
 EXPORT_SYMBOL(unregister_pppox_proto);
 EXPORT_SYMBOL(pppox_unbind_sock);
 
+static void pppox_purge_rcv_queue(struct rcu_head *head)
+{
+	struct pppox_sock *po = container_of(head, struct pppox_sock,
+					     purge_rcu);
+	struct sock *sk = &po->sk;
+
+	skb_queue_purge(&sk->sk_receive_queue);
+	/* Pairs with smp_load_acquire() in pppox_wait_purge(): the rcu_head
+	 * must be seen as released before it is queued again.
+	 */
+	smp_store_release(&po->purge_pending, false);
+	sock_put(sk);
+}
+
+/* Called with the socket lock held, before a socket that may have been bound
+ * is connected again, so that the purge of a previous binding does not drop
+ * the packets of the new session.
+ */
+void pppox_wait_purge(struct pppox_sock *po)
+{
+	/* Pairs with smp_store_release() in pppox_purge_rcv_queue(). */
+	if (smp_load_acquire(&po->purge_pending))
+		rcu_barrier();
+}
+EXPORT_SYMBOL(pppox_wait_purge);
+
 int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 {
 	struct sock *sk = sock->sk;
@@ -74,7 +100,6 @@ int pppox_ioctl(struct socket *sock, uns
 
 	switch (cmd) {
 	case PPPIOCGCHAN: {
-		struct sk_buff *skb;
 		int index;
 
 		rc = -ENOTCONN;
@@ -91,18 +116,17 @@ int pppox_ioctl(struct socket *sock, uns
 		 * generic PPP; pppd then attaches the returned channel to
 		 * /dev/ppp.
 		 */
+		if (sk->sk_state & PPPOX_BOUND)
+			break;
 		sk->sk_state |= PPPOX_BOUND;
-		/* Let lockless receive paths finish queueing against the old
-		 * state.
-		 */
-		synchronize_net();
-		/* Drain packets queued before the handoff because a bound
-		 * socket is no longer readable.
+		/* A bound socket is no longer readable: drop the packets
+		 * queued before the handoff, once the receive paths that
+		 * observed the old state are done. Do not wait for them here:
+		 * this ioctl is issued for each session setup.
 		 */
-		while ((skb = skb_dequeue(&sk->sk_receive_queue))) {
-			skb_orphan(skb);
-			ppp_input(&po->chan, skb);
-		}
+		WRITE_ONCE(po->purge_pending, true);
+		sock_hold(sk);
+		call_rcu(&po->purge_rcu, pppox_purge_rcv_queue);
 		break;
 	}
 	default:
@@ -161,6 +185,8 @@ static int __init pppox_init(void)
 static void __exit pppox_exit(void)
 {
 	sock_unregister(PF_PPPOX);
+	/* Wait for pending pppox_purge_rcv_queue() calls. */
+	rcu_barrier();
 }
 
 module_init(pppox_init);
--- a/include/linux/if_pppox.h
+++ b/include/linux/if_pppox.h
@@ -47,6 +47,9 @@ struct pppox_sock {
 		struct pptp_opt  pptp;
 	} proto;
 	__be16			num;
+	/* Purge of the receive queue after the PPPOX_BOUND transition */
+	struct rcu_head		purge_rcu;
+	bool			purge_pending;
 };
 #define pppoe_dev	proto.pppoe.dev
 #define pppoe_ifindex	proto.pppoe.ifindex
@@ -69,6 +72,7 @@ struct pppox_proto {
 extern int register_pppox_proto(int proto_num, const struct pppox_proto *pp);
 extern void unregister_pppox_proto(int proto_num);
 extern void pppox_unbind_sock(struct sock *sk);/* delete ppp-channel binding */
+void pppox_wait_purge(struct pppox_sock *po);
 extern int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 extern int pppox_compat_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 


