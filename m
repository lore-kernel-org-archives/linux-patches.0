Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916653;
	b=nyh2NtRW/xvotzSFaDJDnKG74TQ64oeD722t5XKSV4cWCVxT5I3h2sWaNiWUoByn0/xs
	 Sh95+LGWCnjsYbf3ai5lmZ0csowlZECbGdf33gWqpndCElsx1v+gC3+ewHMHuBCHhjXkB
	 lvg6JaPeLfg/qswuiXPEkB3VE6ElRumb9ynW1aSh04CqodzZN6mD1bKYCMmIko5W7kAj1
	 MkQ+goTJWPEb8s9GPerssCkW+DojDnkFKKQ6NoGB5O0gQmYGgl+tTf2bahfRuj0KuO9pm
	 xOEVgeomxNyTL0YzXVfvU1rxem9GvB2mhlENkWQgv0kzoWpNWF42le2HKyWeAwYSGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FTm7ZLLiC0H+NjNSWh/C2qwtGeiLrY48uB4GtQVb7C4=;
	b=d7X8sbzw7p5i95rqBCt0/TOC9hnpTQJWQnnNXKt87lzzmxFDqr+v+IUO1TKUXJ8iXlhf
	 bOJepfoBSiIBtcx6gGJ4CXATwzw29XQa5BpvcOyaFXzG3MgPq2NdU2W0IaWGIfI/AIyQq
	 jbZiXeVBs6kd+VnxI0bPJfnxxZI7WAAli5EOuYZKter9UsdvHfv9GSLA2cYN3Js+UvD2f
	 Obhax5FjaPvn+RDagcDwSdmW7tvnXy5S2rRTSEqeIiVXb+wcLAGQtMoBPFzAB/ZdaqqSm
	 DzOXI9luxT3ROBebETMMoCL7Wz3hYoa0Ttr+vnGB5Q0k7UlUlLR/RL3OiIqa8Y6egmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RwMO52KQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59642606A31A;
	Thu, 10 Dec 2026 15:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RwMO52KQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6082C1F0092B;
	Thu, 10 Dec 2026 15:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916652;
	bh=FTm7ZLLiC0H+NjNSWh/C2qwtGeiLrY48uB4GtQVb7C4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RwMO52KQ6qUEu5MLw64ZyhAvqvTSPTillqviJQgI0LrHIog/KHY0mX60tcvVZJftb
	 Q8bC47vwdHiZ8lwl5M+4+1KP4jYZPknx4XkwxWNdOkIaDGyqZXIO7DS5XnRzGFTdqP
	 g2HOq+GGMuYB6Ecc3mBWUmyFMa/3bV2gErB0k3Fw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Debarghya Kundu <debarghyak@google.com>,
	Pin-yen Lin <treapking@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 434/502] gve: Fix race between stats query and queue reconfig
Date: Thu, 10 Dec 2026 14:39:42 +0100
Message-ID: <20261210134034.657028535@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Pin-yen Lin <treapking@google.com>

[ Upstream commit 7de69da15088ac2add08eb2b5f5c0a79fd461c1e ]

Fix a concurrency bug where network statistics queries race with queue
reconfiguration or interface teardown, causing a Use-After-Free (UAF) or
NULL pointer dereference.

Currently, statistics queries access priv->tx and priv->rx without
locking. When an interface is brought down or reconfigured,
gve_queues_mem_remove() frees these arrays. A concurrent stats query
can dereference freed queue structures and crash the kernel.

This issue was discovered and actually triggered by the
drivers/net/stats.py selftest. When an interface was brought down,
querying per-queue statistics via Netlink caused a kernel NULL pointer
dereference in gve_get_rx_queue_stats():

  BUG: kernel NULL pointer dereference, address: 00000000000000a0
  RIP: 0010:gve_get_rx_queue_stats+0x17/0x50 [gve]
  Call Trace:
   <TASK>
   netdev_stat_queue_sum+0x11c/0x250
   netdev_nl_stats_by_netdev+0x21b/0x2d0
   netdev_nl_qstats_get_dumpit+0xd2/0x220
   genl_dumpit+0x32/0x90
   netlink_dump+0x1d2/0x450
   __netlink_dump_start+0x1db/0x2a0
   genl_family_rcv_msg_dumpit+0x9b/0x100
   ...

The per-queue stats callbacks run under the netdev instance lock, so
this NULL dereference is not a race; it happens on any query while the
interface is down.

Additionally, concurrent stats queries during queue reconfiguration can
race with gve_queues_mem_remove(), causing a Use-After-Free.
This affects gve_get_stats(), which does not hold the instance lock.
gve_handle_report_stats() also runs without it; it is stopped before
queue teardown, but can still read priv->rx[idx] while the single-queue
restart path rewrites it.

Fix this by introducing stats_lock to serialize stats queries against
queue teardown. In gve_queues_mem_remove(), queue pointers are set to
NULL under stats_lock before freeing. Stats readers acquire the lock
and verify pointers are non-NULL before reading counters.
The per-queue stats callbacks already run under the instance lock, but
take stats_lock as well for consistency.
The single-queue restart path also rewrites priv->rx[idx] in place, so
gve_rx_queue_stop() and gve_rx_queue_start() do those writes under
stats_lock as well.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: f5cedc84a30d ("gve: Add transmit and receive support")
Fixes: 2e5e0932dff5 ("gve: add support for basic queue stats")
Co-developed-by: Debarghya Kundu <debarghyak@google.com>
Signed-off-by: Debarghya Kundu <debarghyak@google.com>
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-2-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: no gve_queues_mem_remove() or per-queue stats; lock the
  priv->tx/rx updates in gve_alloc_rings() and gve_free_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve.h      |  4 ++
 drivers/net/ethernet/google/gve/gve_main.c | 43 +++++++++++++++++-----
 2 files changed, 37 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 9d36e6f02e644..2de0de7b8d9ad 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -708,6 +708,10 @@ struct gve_priv {
 	struct workqueue_struct *gve_wq;
 	struct work_struct service_task;
 	struct work_struct stats_report_task;
+	/* Protects the priv->tx/priv->rx arrays against stats readers that
+	 * do not hold rtnl_lock.
+	 */
+	spinlock_t stats_lock;
 	unsigned long service_task_flags;
 	unsigned long state_flags;
 
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 5f966f0a049d1..d339ea23a2f80 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -97,6 +97,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 	int num_tx_queues;
 	int ring;
 
+	spin_lock_bh(&priv->stats_lock);
 	num_tx_queues = gve_num_tx_queues(priv);
 	if (priv->rx) {
 		for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
@@ -124,6 +125,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->tx_bytes += bytes;
 		}
 	}
+	spin_unlock_bh(&priv->stats_lock);
 }
 
 static int gve_alloc_counter_array(struct gve_priv *priv)
@@ -839,13 +841,17 @@ static int gve_alloc_xdp_rings(struct gve_priv *priv)
 
 static int gve_alloc_rings(struct gve_priv *priv)
 {
+	struct gve_tx_ring *tx;
+	struct gve_rx_ring *rx;
 	int err;
 
 	/* Setup tx rings */
-	priv->tx = kvcalloc(priv->tx_cfg.max_queues, sizeof(*priv->tx),
-			    GFP_KERNEL);
-	if (!priv->tx)
+	tx = kvcalloc(priv->tx_cfg.max_queues, sizeof(*priv->tx), GFP_KERNEL);
+	if (!tx)
 		return -ENOMEM;
+	spin_lock_bh(&priv->stats_lock);
+	priv->tx = tx;
+	spin_unlock_bh(&priv->stats_lock);
 
 	if (gve_is_gqi(priv))
 		err = gve_tx_alloc_rings(priv, 0, gve_num_tx_queues(priv));
@@ -855,12 +861,14 @@ static int gve_alloc_rings(struct gve_priv *priv)
 		goto free_tx;
 
 	/* Setup rx rings */
-	priv->rx = kvcalloc(priv->rx_cfg.max_queues, sizeof(*priv->rx),
-			    GFP_KERNEL);
-	if (!priv->rx) {
+	rx = kvcalloc(priv->rx_cfg.max_queues, sizeof(*priv->rx), GFP_KERNEL);
+	if (!rx) {
 		err = -ENOMEM;
 		goto free_tx_queue;
 	}
+	spin_lock_bh(&priv->stats_lock);
+	priv->rx = rx;
+	spin_unlock_bh(&priv->stats_lock);
 
 	if (gve_is_gqi(priv))
 		err = gve_rx_alloc_rings(priv);
@@ -877,13 +885,17 @@ static int gve_alloc_rings(struct gve_priv *priv)
 	return 0;
 
 free_rx:
-	kvfree(priv->rx);
+	spin_lock_bh(&priv->stats_lock);
 	priv->rx = NULL;
+	spin_unlock_bh(&priv->stats_lock);
+	kvfree(rx);
 free_tx_queue:
 	gve_tx_free_rings(priv, 0, gve_num_tx_queues(priv));
 free_tx:
-	kvfree(priv->tx);
+	spin_lock_bh(&priv->stats_lock);
 	priv->tx = NULL;
+	spin_unlock_bh(&priv->stats_lock);
+	kvfree(tx);
 	return err;
 }
 
@@ -957,6 +969,8 @@ static void gve_free_xdp_rings(struct gve_priv *priv)
 static void gve_free_rings(struct gve_priv *priv)
 {
 	int num_tx_queues = gve_num_tx_queues(priv);
+	struct gve_tx_ring *tx;
+	struct gve_rx_ring *rx;
 	int ntfy_idx;
 	int i;
 
@@ -966,8 +980,11 @@ static void gve_free_rings(struct gve_priv *priv)
 			gve_remove_napi(priv, ntfy_idx);
 		}
 		gve_tx_free_rings(priv, 0, num_tx_queues);
-		kvfree(priv->tx);
+		tx = priv->tx;
+		spin_lock_bh(&priv->stats_lock);
 		priv->tx = NULL;
+		spin_unlock_bh(&priv->stats_lock);
+		kvfree(tx);
 	}
 	if (priv->rx) {
 		for (i = 0; i < priv->rx_cfg.num_queues; i++) {
@@ -975,8 +992,11 @@ static void gve_free_rings(struct gve_priv *priv)
 			gve_remove_napi(priv, ntfy_idx);
 		}
 		gve_rx_free_rings(priv);
-		kvfree(priv->rx);
+		rx = priv->rx;
+		spin_lock_bh(&priv->stats_lock);
 		priv->rx = NULL;
+		spin_unlock_bh(&priv->stats_lock);
+		kvfree(rx);
 	}
 }
 
@@ -1939,6 +1959,7 @@ void gve_handle_report_stats(struct gve_priv *priv)
 	if (!gve_get_report_stats(priv))
 		return;
 
+	spin_lock_bh(&priv->stats_lock);
 	be64_add_cpu(&priv->stats_report->written_count, 1);
 	/* tx stats */
 	if (priv->tx) {
@@ -2003,6 +2024,7 @@ void gve_handle_report_stats(struct gve_priv *priv)
 			};
 		}
 	}
+	spin_unlock_bh(&priv->stats_lock);
 }
 
 /* Handle NIC status register changes, reset requests and report stats */
@@ -2309,6 +2331,7 @@ static int gve_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	}
 	INIT_WORK(&priv->service_task, gve_service_task);
 	INIT_WORK(&priv->stats_report_task, gve_stats_report_task);
+	spin_lock_init(&priv->stats_lock);
 	priv->tx_cfg.max_queues = max_tx_queues;
 	priv->rx_cfg.max_queues = max_rx_queues;
 
-- 
2.53.0



