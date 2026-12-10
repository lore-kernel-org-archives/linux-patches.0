Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913363;
	b=sAIR6PhNkY9ALLSyJMpozZv8uABsKSK8VK/5VlMR0zRSzes2oD3KpW2dWwLAfyk8Tgd2
	 ji1TVlfqmiO9OeHhTQC0Lmsryk6cPLsD/79fYu/EhMdxJ6VqTezlbHhFl3W/mJ0zqCPHY
	 UALGcvob/S2V8JqnXqIm9HTFQ7rQNNrYE6rBIPvPDB+8cuFf7j7e8KYzbYFpgBF6ig3aJ
	 LqLCyKBJmQ30uYq+JeWd/VID2TEbjp4ep62c3R3ZgLAlzeSssHyCN8kdAE0Zga/PgUJzO
	 mbncBifUNrARPJ55dnV0VSiv2J2cEXURKoRCR8tG82kiIY2jEWxXc/ct/zWQcwWL7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m84nsXAiurdAxPF8AqtyOeDE7YLH0x1Cgo7ifFW3znU=;
	b=2txvQejQHoSc8YXo0/i7Ne2wUEqAjHovahumBzoNXkKuF5qBv+P9yHdV4k3NjLU97Z9b
	 krdbnMR2Ny/CxP3/l1k9A0UAoVIWbJ5rQtWmToGcbdwt6I3Kew5qOhEJvtpQOXgn2CZUd
	 zW2i8NkfuDeIdLDDAUyo+FlBILDfX/a09uFiu+SCOGN5AbuawhDdF53xZGYXeyuq6KBAN
	 uWPp/xlulcpQeFbhXXmGoLi8nJLAnbYip2vhNEgI265R5+/NrG6jBIKp2e14NTRdLb73c
	 /a+fOhwvVdYkxkErpnJ/h8P4j2Ln3TRVlGm5dZ5ivZ28I7jq73MIw+WN2+d5+rg6laQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5O91NxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE8E606A6AD;
	Thu, 10 Dec 2026 14:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5O91NxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42DA41F00A06;
	Thu, 10 Dec 2026 14:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913363;
	bh=m84nsXAiurdAxPF8AqtyOeDE7YLH0x1Cgo7ifFW3znU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5O91NxADi2x5eRTiW1g2tdy2GgmrzkWByycfZzPVuXlRLdZhSjFrWouZfwH4cBEA
	 lqMlRd/zrRWSnEhj2XZK+fTngFGc2NuLo/ZE/xBf+eWa4ipdFtvKTBBrLxc0mYwIVs
	 VgX5Jk2UBP9Q43FNX/FrcaZPHU0JsTWPfcnxx3Kk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiwoo Kim <arpe1618@gmail.com>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH 6.18 469/588] xen-netback: serialise multicast filter list updates across queues
Date: Thu, 10 Dec 2026 14:39:01 +0100
Message-ID: <20261210134043.851784084@linuxfoundation.org>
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


