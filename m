Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911194;
	b=wT/KJWD0oVgpXF+pCW2fnvX/7UWhE5Mw634CXnARnIhhMdHCVs67vbcIcEnSf3s4ko0x
	 W20cTVv0IHZdeOQfal0XUuxUpPWDBpVLVmbQnn6UvmiJJFY55BUlCWKsTQzX2ch7fboLv
	 d5cV/lMLXEyiZ4VE+t6HyLL1watbEdKhhTEw0y1c4Xq3fwxrDh7+G3tXuIDKBKabksPHl
	 dHCQ3hvMdhlIWrD3quZmY17ji9p3qHhqTpUGbT6IOGRQJhkMXjikmfXX4r5vF/SxA7p6w
	 /jhF4VJ8zJzyKlrp/EOvjJ8l+xOJfYMTGe1/uiaQ/twvwu0XDeBzdh9P9Ka0neq9TsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jt04DnnH3G8w9jD9aHGQOLd1Qa2U2xzsYC8VPsbwlLM=;
	b=flzB0e4tgv2vnaT0T/NbvGWQjLNjnQlwDropsceUoW7P1ks1EGyORAUDA+CHraN5nvfh
	 iEGjVl0jA/8z3vxh7O+lbmUe92CjrtjSp2S6t6abcCYuRD3l9YC3uKGd8Oe6t8Hcx9eHL
	 crP0UZBOv3K9/VB+9RcWJBImuPYJOwL8pVD2tHJli82Vy/tn9ciJLZywBw1xZ+0QH1qB7
	 IQd6UeKhqui+I58shL64rIEyMTPj6QjsgmK8fWl+RSXGgxQ27bCJbwKgN9yto/c1s4Fw6
	 VfemOFj/FI9vgiNWmz8fq5R2hlP+lrtiiS+G2zhDg98LwJovIdG9s+D+veNATXy3sQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Qd6LK/Jx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6E8606A697;
	Thu, 10 Dec 2026 13:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qd6LK/Jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83BFE1F00A07;
	Thu, 10 Dec 2026 13:59:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911194;
	bh=Jt04DnnH3G8w9jD9aHGQOLd1Qa2U2xzsYC8VPsbwlLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qd6LK/JxAgeuELX+ZsclpB8s9KZeVBQk5CGwrkQMkiyBKT4wYU2RaNC+fltt8Xl0Q
	 EL8sc7xhDswvo5XAhsqTqOiPPqAwdkEWtPEhUwsSGd1aepV/jZcxFzjZtXSpPN59fT
	 JOC9wxDRka4NLu0NKl7SRV46n/rf5219mYEDoRUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 7.3 381/509] xen-netback: serialise multicast filter list updates across queues
Date: Thu, 10 Dec 2026 14:38:48 +0100
Message-ID: <20261210134033.459085061@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Jiwoo Kim <arpe1618@gmail.com>

commit eefd1a52182c4b44dfff3eaaf2b987bbf25ca23d upstream.

The frontend adds and removes multicast filter addresses with
XEN_NETIF_EXTRA_TYPE_MCAST_ADD/DEL extra info segments, which it can
send on any of its transmit queues. xenvif_tx_build_gops() handles them
by calling xenvif_mcast_add() and xenvif_mcast_del(). These update the
per-vif fe_mcast_addr list and fe_mcast_count without a lock, based on
the assumption that they "are only ever invoked from NAPI poll".

With a multi-queue frontend, each queue has its own NAPI instance, and
the polls of different queues can run at the same time on different
CPUs. Two queues can then update the shared list concurrently: two
deletions of the same address can both unlink the entry and queue it
for kfree_rcu(), concurrent additions and deletions can corrupt the
list, and several concurrent additions can all pass the
XEN_NETBK_MCAST_MAX check.

Serialise the updates with a per-vif spinlock. xenvif_mcast_match()
still walks the list under RCU. Both update functions only run from
NAPI poll, so a plain spin_lock() is sufficient.

This is XSA-546.

Fixes: 210c34dcd8d9 ("xen-netback: add support for multicast control")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
Reviewed-by: Juergen Gross <jgross@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/xen-netback/common.h    |    1 +
 drivers/net/xen-netback/interface.c |    1 +
 drivers/net/xen-netback/netback.c   |   15 +++++++++++----
 3 files changed, 13 insertions(+), 4 deletions(-)

--- a/drivers/net/xen-netback/common.h
+++ b/drivers/net/xen-netback/common.h
@@ -284,6 +284,7 @@ struct xenvif {
 	u8               fe_dev_addr[6];
 	struct list_head fe_mcast_addr;
 	unsigned int     fe_mcast_count;
+	spinlock_t       fe_mcast_lock; /* serialises list updates */
 
 	/* Frontend feature information. */
 	int gso_mask;
--- a/drivers/net/xen-netback/interface.c
+++ b/drivers/net/xen-netback/interface.c
@@ -523,6 +523,7 @@ struct xenvif *xenvif_alloc(struct devic
 
 	spin_lock_init(&vif->lock);
 	INIT_LIST_HEAD(&vif->fe_mcast_addr);
+	spin_lock_init(&vif->fe_mcast_lock);
 
 	dev->netdev_ops	= &xenvif_netdev_ops;
 	dev->hw_features = NETIF_F_SG |
--- a/drivers/net/xen-netback/netback.c
+++ b/drivers/net/xen-netback/netback.c
@@ -839,15 +839,20 @@ static bool tx_credit_exceeded(struct xe
 	return false;
 }
 
-/* No locking is required in xenvif_mcast_add/del() as they are
- * only ever invoked from NAPI poll. An RCU list is used because
- * xenvif_mcast_match() is called asynchronously, during start_xmit.
+/* xenvif_mcast_add/del() are invoked from NAPI poll of the queue the
+ * request arrived on. With multiple queues, the polls of different queues
+ * can run concurrently on different CPUs, so updates to the per-vif list
+ * and its count are serialised by fe_mcast_lock. An RCU list is used
+ * because xenvif_mcast_match() is called asynchronously, during
+ * start_xmit.
  */
 
 static int xenvif_mcast_add(struct xenvif *vif, const u8 *addr)
 {
 	struct xenvif_mcast_addr *mcast;
 
+	guard(spinlock)(&vif->fe_mcast_lock);
+
 	if (vif->fe_mcast_count == XEN_NETBK_MCAST_MAX) {
 		if (net_ratelimit())
 			netdev_err(vif->dev,
@@ -870,7 +875,9 @@ static void xenvif_mcast_del(struct xenv
 {
 	struct xenvif_mcast_addr *mcast;
 
-	list_for_each_entry_rcu(mcast, &vif->fe_mcast_addr, entry) {
+	guard(spinlock)(&vif->fe_mcast_lock);
+
+	list_for_each_entry(mcast, &vif->fe_mcast_addr, entry) {
 		if (ether_addr_equal(addr, mcast->addr)) {
 			--vif->fe_mcast_count;
 			list_del_rcu(&mcast->entry);


