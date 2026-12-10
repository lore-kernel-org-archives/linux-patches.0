Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915151;
	b=chohuhREayjzLMLtJx6rjMJo9Yrmt8eeXDq3bKawCtO6m22SlsptmF2uoVCER87zDlfJ
	 Dt16bBAE+agHy09UN4r4vbVB2wmq/2140YBDocYOili7DonvFj5WYxPuyFO/ug4HMFKcp
	 z3V4Z6ERzL4+Cr5IpKmC5Bqp1NQbvy9pP9uksblxk4PHqjku6Rfgfn1/t4wy3sVUZ7ysr
	 zQqSEhqfp7ZPHMJnzdNehiQyP2HnfTNBwvtKO6nYXFRl3lSviS4JkE/gv7UeSQh+2W/z7
	 w8+ettrJHfFv8kbFzGEfFawtYLidP4YR//bG2zg2O63T97SkD8EEkSHexT495H6nhtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wg64ooKq8/vyhLPVhL9ZLkrMypVpJfg/y8SBzrADils=;
	b=GmczUBFvQEQWtoZPnFv2kruls6ZSJMKFZ0btT8mKPMBL9e2ca8FZpfZM49BwgiE4/e0g
	 UgXs/TshEt4WvLk6Q0/Lc7NXirfkzMTPvhzJbAp57EPrGnPsaG7rjWUH7RkjkQpRnhvd8
	 wtI/xeaSjvxVJYLuOLx/a51G+Khpyh9GQsFNUG6gt8rnq1OrNR/+U03ZSweMyTX35vZ9Q
	 K5pTivkXlhwRX6la8QPGq27LCWahcjHynROb2Er65odX3hSUSsAHnhRFTPAIaDB8s+Hfr
	 K9yzLPyZ7Vx0pQHW5k+sTNkXrHIErL8UyVU5zM68pGgm4uPO9Ge8Mp6Ub2lT24D5ulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rEvgNPKG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FE5A606A325;
	Thu, 10 Dec 2026 15:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rEvgNPKG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59831F0092B;
	Thu, 10 Dec 2026 15:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915151;
	bh=Wg64ooKq8/vyhLPVhL9ZLkrMypVpJfg/y8SBzrADils=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rEvgNPKGN/ko/u2ev0lo/LmG9ZGeBOWOjr7BHkbAA4Kn8/ODAI4HNVyvQ/kT9sq0t
	 jNTVkLPgI7MAqy5VmIFYCrLFCHCidR/emvQLcJRHhGDCPZZVL+9Zigu9xKGI2852e1
	 kbbudzW6n+ts7rM6qaKdsSwsjt901GZH+x9kz+VY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 6.12 522/592] xen-netback: serialise multicast filter list updates across queues
Date: Thu, 10 Dec 2026 14:39:53 +0100
Message-ID: <20261210134045.450945876@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -838,15 +838,20 @@ static bool tx_credit_exceeded(struct xe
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
@@ -869,7 +874,9 @@ static void xenvif_mcast_del(struct xenv
 {
 	struct xenvif_mcast_addr *mcast;
 
-	list_for_each_entry_rcu(mcast, &vif->fe_mcast_addr, entry) {
+	guard(spinlock)(&vif->fe_mcast_lock);
+
+	list_for_each_entry(mcast, &vif->fe_mcast_addr, entry) {
 		if (ether_addr_equal(addr, mcast->addr)) {
 			--vif->fe_mcast_count;
 			list_del_rcu(&mcast->entry);


