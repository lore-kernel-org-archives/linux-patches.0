Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912307;
	b=uk9AgNNB80g+fp1zg28qkCDUYJjjDdgeZzFTjYVtAAKh84PlqfLjygavzShr4fj9peSC
	 EuTZiHQLc8eVr1DzhE8bJDpXNMQWD6e58C0TXqWxKDT4VVC6QEVt8wpdKlRNS54C05kdq
	 R/qQhtM6CzEeU/8olkE/+J40539vcPVsNieJ38E7C3Yq9UbQZa2iN/rn3vtnK1x0lUVCJ
	 zP0vQHv+Az9DPO2Kw2xQ/gdAl5/E0miFq7BWYjgCek3WY6G8hGM8daXOlv6XuRZtvYKd3
	 eTLIG5EPhwyAA7eM7XMHCBr60olCU9Ur54tML/ixBA2iaaK5aCHH0KfI5m12x9Hdiug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CQfvGGOOjT5JaBsQApsD9xp5USvGD20ozwx7osmqwc8=;
	b=hP/1qI1I9sEuS2K6Tbk82bQmjzYTx8Whr4/WAhJpWogGFd9DmM1dNCmS9TO+gvLNbzbT
	 NR6uJzv2LdunnXIfHfbpUxiowOdV1lxR1G40Rsqme3poCjs7GG5VAgrD7cBWW8gDkKT0V
	 ullYQY/1rkCyvt9fhZd++ScXD1pV84qxEd7T1qfnZZ0zWMTlaDoZN6tIPrk15pRrBoFor
	 gv7osIdSYKzwDv5Fa11SuV8cXhvHmnDF9wPbkTFnfeSxpgvu67EobPaetkMsE7Yr2anCH
	 XPbnBOnfugvFfg7NqHQsbyywe7oNHbMRg3qZEGRteHhS2gf8LC4NGfHCIdYQP/Gwbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qany4MTK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062AA606A31A;
	Thu, 10 Dec 2026 14:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qany4MTK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DD01F0092B;
	Thu, 10 Dec 2026 14:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912306;
	bh=CQfvGGOOjT5JaBsQApsD9xp5USvGD20ozwx7osmqwc8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qany4MTKft9eGHu0SGye9fque2J6tVOHfOP2N4+zvjFjb5D1xzQpC4Ujz4MkNFfLg
	 xR14lOW6Z/JpsCC6VIzTYuAIc2yFbvIXGOV87YRmaBu14lsi7I1lviYuDlZPy+zxP4
	 pp6TOuknDJizwJoWMNag0D0loCn1uvO6V+JQaK1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 229/588] xfrm: Serialize device state teardown
Date: Thu, 10 Dec 2026 14:35:01 +0100
Message-ID: <20261210134037.972412725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit fee0b300b693f5dcfdc5dd9170a4990558d16640 ]

Commit 89fefad9f971 ("xfrm: serialize state GC with device state
flush") stopped the state GC and xfrm_dev_state_flush() from freeing
the same device state at once, but a third caller is not covered.

xfrm_state_find() frees a packet offload acquire state when km_query()
fails. It runs under RCU and can't take the mutex.
xfrm_dev_state_delete() first puts the state on xfrm_state_dev_gc_list
with xso->dev still set, so a device flush can find it there and call
xfrm_dev_state_free() too. Both callers see xso->dev set and both
unlink the state, so the second hlist_del() hits a poisoned node.

Claim the device in xfrm_dev_state_free() by clearing xso->dev under
x->lock and xfrm_state_dev_gc_lock, so only one caller unlinks the
state, invokes xdo_dev_state_free() and drops the netdevice reference.
x->lock also keeps xso->dev stable for the stats updates that hold it.

In the flush, take a state reference before removing a state from the
device GC list, so it stays alive while the flush owns it. Skip a
state with no reference left, the state GC frees it.

Keep xso->type unchanged after detaching the device, so lockless
readers of xso->type do not see a packet offload state as a software
state. Reject offloaded states with no device in
xfrm_dev_offload_ok(): a packet offload state would otherwise pass
the !dev check there, and xfrm_output() would send the packet with no
ESP or use the NULL device in xfrm_dev_direct_output().

Found by the AI review of the commit above (see Link) and reproduced
on ConnectX-7 with a packet offload policy that has no SA, an acquire
listener that never reads, UDP senders hitting the policy and the
device taken down in a loop:

[  167.689163] Oops: general protection fault, probably for non-canonical address 0xdead000000000122: 0000 [#1] SMP
[  167.690938] CPU: 11 UID: 0 PID: 2093 Comm: python3 Not tainted 7.4.0-rc1+ #10 PREEMPTLAZY
[  167.694337] RIP: 0010:xfrm_dev_state_free+0x41/0xe0
[  167.699068] RAX: dead000000000122 RBX: ff1100014f543800 RCX: ff11000103bbf800
[  167.700247] RDX: dead000000000100 RSI: 0000000000000001 RDI: ffffffff82da8c68
[  167.716897] Call Trace:
[  167.717405]  <TASK>
[  167.717863]  xfrm_state_find+0x19b0/0x1ab0
[  167.718629]  xfrm_resolve_and_create_bundle+0x17d/0x11e0
[  167.722070]  xfrm_lookup_with_ifid+0x1e7/0xb50
[  167.722872]  xfrm_lookup_route+0x1d/0xa0
[  167.723593]  udp_sendmsg+0x8da/0xc90
[  167.724273]  __sock_sendmsg+0x38/0x70
[  167.724988]  __sys_sendto+0x119/0x180
[  167.727954]  __x64_sys_sendto+0x20/0x30
[  167.728666]  do_syscall_64+0x72/0x3b0
[  167.729357]  entry_SYSCALL_64_after_hwframe+0x4b/0x53
[  167.741064]  </TASK>
[  167.752388] Kernel panic - not syncing: Fatal exception in interrupt

With this series the same test ran 400 cycles with no crash, and 150
cycles on a kernel with KASAN and lockdep.

Fixes: 07b87f9eea0c ("xfrm: Fix unregister netdevice hang on hardware offload.")
Link: https://lore.kernel.org/netdev/20260908224854.1591115-1-kuba@kernel.org/
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_device.c |  4 ++--
 net/xfrm/xfrm_state.c  | 51 ++++++++++++++++++++++++++++--------------
 2 files changed, 36 insertions(+), 19 deletions(-)

diff --git a/net/xfrm/xfrm_device.c b/net/xfrm/xfrm_device.c
index 4719aba331cd6..65b227637c347 100644
--- a/net/xfrm/xfrm_device.c
+++ b/net/xfrm/xfrm_device.c
@@ -421,11 +421,11 @@ bool xfrm_dev_offload_ok(struct sk_buff *skb, struct xfrm_state *x)
 	int mtu;
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_dst *xdst = (struct xfrm_dst *)dst;
-	struct net_device *dev = x->xso.dev;
+	struct net_device *dev = READ_ONCE(x->xso.dev);
 	bool check_tunnel_size;
 
 	if (!x->type_offload ||
-	    (x->xso.type == XFRM_DEV_OFFLOAD_UNSPECIFIED && x->encap))
+	    (x->xso.type == XFRM_DEV_OFFLOAD_UNSPECIFIED ? !!x->encap : !dev))
 		return false;
 
 	if ((!dev || dev == xfrm_dst_path(dst)->dev) &&
diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 4476f11a6b8f3..74474df2835aa 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -790,20 +790,28 @@ EXPORT_SYMBOL_GPL(xfrm_dev_state_delete);
 void xfrm_dev_state_free(struct xfrm_state *x)
 {
 	struct xfrm_dev_offload *xso = &x->xso;
-	struct net_device *dev = READ_ONCE(xso->dev);
+	struct net_device *dev;
 
-	if (dev && dev->xfrmdev_ops) {
-		spin_lock_bh(&xfrm_state_dev_gc_lock);
-		if (!hlist_unhashed(&x->dev_gclist))
-			hlist_del(&x->dev_gclist);
-		spin_unlock_bh(&xfrm_state_dev_gc_lock);
+	if (!READ_ONCE(xso->dev))
+		return;
 
-		if (dev->xfrmdev_ops->xdo_dev_state_free)
-			dev->xfrmdev_ops->xdo_dev_state_free(dev, x);
-		WRITE_ONCE(xso->dev, NULL);
-		xso->type = XFRM_DEV_OFFLOAD_UNSPECIFIED;
-		netdev_put(dev, &xso->dev_tracker);
+	spin_lock_bh(&x->lock);
+	spin_lock(&xfrm_state_dev_gc_lock);
+	dev = xso->dev;
+	if (!dev || !dev->xfrmdev_ops) {
+		spin_unlock(&xfrm_state_dev_gc_lock);
+		spin_unlock_bh(&x->lock);
+		return;
 	}
+	if (!hlist_unhashed(&x->dev_gclist))
+		hlist_del(&x->dev_gclist);
+	WRITE_ONCE(xso->dev, NULL);
+	spin_unlock(&xfrm_state_dev_gc_lock);
+	spin_unlock_bh(&x->lock);
+
+	if (dev->xfrmdev_ops->xdo_dev_state_free)
+		dev->xfrmdev_ops->xdo_dev_state_free(dev, x);
+	netdev_put(dev, &xso->dev_tracker);
 }
 #endif
 
@@ -974,6 +982,7 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 	struct hlist_node *tmp;
 	struct xfrm_dev_offload *xso;
 	int i, err = 0, cnt = 0;
+	HLIST_HEAD(flush_list);
 
 	spin_lock_bh(&net->xfrm.xfrm_state_lock);
 	err = xfrm_dev_state_flush_secctx_check(net, dev, task_valid);
@@ -1012,21 +1021,29 @@ int xfrm_dev_state_flush(struct net *net, struct net_device *dev, bool task_vali
 
 	mutex_lock(&xfrm_state_gc_mutex);
 	spin_lock_bh(&xfrm_state_dev_gc_lock);
-restart_gc:
 	hlist_for_each_entry_safe(x, tmp, &xfrm_state_dev_gc_list, dev_gclist) {
 		xso = &x->xso;
 
 		if (xso->dev == dev) {
-			spin_unlock_bh(&xfrm_state_dev_gc_lock);
-			xfrm_dev_state_free(x);
-			spin_lock_bh(&xfrm_state_dev_gc_lock);
-			goto restart_gc;
+			if (!refcount_inc_not_zero(&x->refcnt))
+				continue;
+			hlist_del_init(&x->dev_gclist);
+			/* xfrm_dev_state_free() may consume dev_gclist. The
+			 * reference prevents state GC from using gclist until
+			 * this flush removes it and drops the reference.
+			 */
+			hlist_add_head(&x->gclist, &flush_list);
 		}
-
 	}
 	spin_unlock_bh(&xfrm_state_dev_gc_lock);
 	mutex_unlock(&xfrm_state_gc_mutex);
 
+	hlist_for_each_entry_safe(x, tmp, &flush_list, gclist) {
+		hlist_del_init(&x->gclist);
+		xfrm_dev_state_free(x);
+		xfrm_state_put(x);
+	}
+
 	xfrm_flush_gc();
 
 	return err;
-- 
2.53.0



