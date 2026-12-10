Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917885;
	b=RCcMAcXuMpXyGdlaeKWFk7mp/mNY/AuOd+1dTeHQvYclgv1RLr0Gs/cgSL7IM9N201T5
	 F5NA5czBWMSbKxgEO6p9S95E5E86FPSuiSvhhI/IYm2LKKXY3nBKMy1vAF8AWbEkxJG5W
	 62Mg++U9Te9jFY/ls+mpqTtowS0wzu8DVjovYbIrvThKm4rejb+gTMShl5/Y0paFVcsqR
	 j9OuAqMeBhLD/bVylQrzMZgkiNDgb5N3mKcBFXK8Nfy72qBKj0vAIeKSbk1Of1u7hJ/P7
	 JO+A9kEWuMJHbqFeRoZ3OJvpySZbKc3q8/TXc9VcXkBgWIlMWME9Vzf5+mvPiAJoF2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917885;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+0du7eX7jsl7cI200L3D65DMZoFw2xc0opnk6Scgu0=;
	b=d0nuMKAKWTegQqJRR0B152C02oaZNqK7wqyX3zkFgCO96sIaDMHtRrP38QG60ZdYqxeX
	 gIGWuS+/rbbOD4kHkSOrzpEoh+hnrsM2wIyZFwOgd5dAR+XSlifvbi0Tl/oWrF5CYymjp
	 jYpcNTX/57yvap16U/DGt6inQbkkV+80nTNHjUTyrc9hFbsQvfr50PVmkKZ200LRm1iFk
	 B0SKND31NdMQMhKXU6/BB4TKSvBz5smj5qaF8YAAWBsjadsDGWPn3HNkwR2RwkxNgF8ZC
	 JmToeo0KzNS1zvfq2TZvgN+TNTcDXjT7OHxo4xgVSOWIHKN3Q2esoz6uCOw+/vm3W8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g2pJYKvp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79E9606A31A;
	Thu, 10 Dec 2026 15:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g2pJYKvp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2933F1F0092B;
	Thu, 10 Dec 2026 15:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917885;
	bh=i+0du7eX7jsl7cI200L3D65DMZoFw2xc0opnk6Scgu0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2pJYKvpvUrBW14sthxC396g806pbfjTr1SG6LFgCyxGyCi1Kl4xS3KR/Vte+BrsO
	 0ko5QntLAsD0oAgzB+G85kWmVcfwgIAfx9qserl7OVJb07OijavqVKJ9XequxRqoRs
	 RHmI6dJ3O1gPGpzAzR/O/c1REIAOGh0Y9FEGcW90=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Debarghya Kundu <debarghyak@google.com>,
	Pin-yen Lin <treapking@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 387/443] gve: Fix backward stats when interface goes down or configuration is adjusted
Date: Thu, 10 Dec 2026 14:39:50 +0100
Message-ID: <20261210134030.370863370@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Debarghya Kundu <debarghyak@google.com>

[ Upstream commit 6752dfc316b94ce02998a79509df62a3aba51d1c ]

gve_get_base_stats() sets all the stats to 0, so the stats go backwards
when interface goes down or configuration is adjusted.
ndo_get_stats64 has the same problem, since gve_get_stats() only sums
the live rings, which are freed when the interface goes down.

This issue was discovered and actually triggered by the
drivers/net/stats.py selftest (check_down test case). Bringing down the
interface caused statistics counters to reset to 0, triggering selftest
assertion failures because netdevice stats must not go backwards.

Fix this by persisting baseline stats across queue teardown in
gve_queues_mem_remove() and single-queue stop in gve_rx_queue_stop().
The baseline is reported by both ndo_get_stats64 and
gve_get_base_stats().

Also report the live XDP TX ring counters in gve_get_base_stats(), as
those rings are not exposed as netdev queues.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: f5cedc84a30d ("gve: Add transmit and receive support")
Fixes: 2e5e0932dff5 ("gve: add support for basic queue stats")
Signed-off-by: Debarghya Kundu <debarghyak@google.com>
Co-developed-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-3-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: only the ndo_get_stats64 part applies; fold ring stats when
  clearing priv->tx/rx in gve_free_rings() ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve.h      |  2 ++
 drivers/net/ethernet/google/gve/gve_main.c | 42 ++++++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index ab5aad3dd7d6b..53b3eb7060838 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -570,11 +570,13 @@ struct gve_priv {
 	struct work_struct stats_report_task;
 	/* Protects the priv->tx/priv->rx arrays against stats readers that
 	 * do not hold rtnl_lock.
+	 * Also protects base_net_stats.
 	 */
 	spinlock_t stats_lock;
 	unsigned long service_task_flags;
 	unsigned long state_flags;
 
+	struct rtnl_link_stats64 base_net_stats;
 	struct gve_stats_report *stats_report;
 	u64 stats_report_len;
 	dma_addr_t stats_report_bus; /* dma address for the stats report */
diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index fb84f6710c627..f5df568eae0a5 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -40,6 +40,45 @@ static netdev_tx_t gve_start_xmit(struct sk_buff *skb, struct net_device *dev)
 		return gve_tx_dqo(skb, dev);
 }
 
+static void gve_add_base_stats(struct gve_priv *priv,
+			       struct rtnl_link_stats64 *s)
+{
+	struct rtnl_link_stats64 *base_stats = &priv->base_net_stats;
+
+	s->rx_packets += base_stats->rx_packets;
+	s->rx_bytes += base_stats->rx_bytes;
+	s->tx_packets += base_stats->tx_packets;
+	s->tx_bytes += base_stats->tx_bytes;
+}
+
+static void gve_save_ring_stats(struct gve_priv *priv, int tx_start,
+				int tx_end, bool save_rx)
+{
+	struct rtnl_link_stats64 *base_stats = &priv->base_net_stats;
+	int ring;
+
+	if (priv->tx) {
+		for (ring = tx_start; ring < tx_end; ring++) {
+			struct gve_tx_ring *tx = &priv->tx[ring];
+
+			base_stats->tx_packets += tx->pkt_done;
+			base_stats->tx_bytes += tx->bytes_done;
+			tx->pkt_done = 0;
+			tx->bytes_done = 0;
+		}
+	}
+	if (save_rx && priv->rx) {
+		for (ring = 0; ring < priv->rx_cfg.num_queues; ring++) {
+			struct gve_rx_ring *rx = &priv->rx[ring];
+
+			base_stats->rx_packets += rx->rpackets;
+			base_stats->rx_bytes += rx->rbytes;
+			rx->rpackets = 0;
+			rx->rbytes = 0;
+		}
+	}
+}
+
 static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -74,6 +113,7 @@ static void gve_get_stats(struct net_device *dev, struct rtnl_link_stats64 *s)
 			s->tx_bytes += bytes;
 		}
 	}
+	gve_add_base_stats(priv, s);
 	spin_unlock_bh(&priv->stats_lock);
 }
 
@@ -765,6 +805,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_tx_free_rings(priv);
 		tx = priv->tx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, priv->tx_cfg.num_queues, false);
 		priv->tx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(tx);
@@ -777,6 +818,7 @@ static void gve_free_rings(struct gve_priv *priv)
 		gve_rx_free_rings(priv);
 		rx = priv->rx;
 		spin_lock_bh(&priv->stats_lock);
+		gve_save_ring_stats(priv, 0, 0, true);
 		priv->rx = NULL;
 		spin_unlock_bh(&priv->stats_lock);
 		kvfree(rx);
-- 
2.53.0



