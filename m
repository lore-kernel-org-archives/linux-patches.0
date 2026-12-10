Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915179;
	b=t9qI7Em1O6btmLKoSlpENCEPOn6Zq4vJM5JqUFB3qWBAa/EN/0kooAtRqR3+QghWYmN1
	 bWrB3s9axiNHHxHdnSeS4zWpfKRdn+4hLtmLdxMsBgjcR9EyZL8171fALilzBj5UvQV58
	 ySd+KQpHTYoonfS5doknBByrVA6sPsKw/zcdIqWwSoql7JjV22xp94xb9bLZjP47gcfam
	 VKszWr4iEIJ6c3Q6Dgq3DmuKzrrabcCprygNBGFT88Y9mCl7OhIyvVNpUpPidc+fF3NrX
	 DaSMLGLz2XfxVoaNYGzmaeNE5O4yFp/VFDotoyhcTeA6m4MT4v3Xybt/ey2d0T7CPbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CynJSYqxIN5f6lLgjVd8sfVIGeh/zpK/H8JD/QtvcFU=;
	b=XccUrHr/fBXz1tHwZskQEI+ihlpPXBEq6Njd0ml9xlcFKyp/eMUScXVAiH1NatIPufLL
	 b7PiEatxT/r7TELXegvgVc2cV2U+9Vznh9XQmyZoeQQadar+Y7o/PnW3AzjT7Q7If9UdI
	 aPoiTtwpPLSnw1RteRL6ld6sxr2ptOd+9nh2eX8fCPQxwWCR1Cu5zNFmAU7ggioA0+FCY
	 K+cHjOc16j3l7ieC8MxzwueuL4/dDf3zvMXNcCeGaDZdFNmUIoL0Ig113Y7IQKzvFoJII
	 2ZtGqqJZRUZP448BLHdu6Aja3NwASez4hiRvcUObZ9cIUAxYaU44hSYIAG4Y2C2ondw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwe1I4Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1D1606A31A;
	Thu, 10 Dec 2026 15:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kwe1I4Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 159C91F0092B;
	Thu, 10 Dec 2026 15:06:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915179;
	bh=CynJSYqxIN5f6lLgjVd8sfVIGeh/zpK/H8JD/QtvcFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kwe1I4EeDQGr/zQBGYzIxnAh34edTcTjXl6+HlAfiJLiPDZCg17jaj6AXd95/wM+6
	 Kvv/tjZgEcB+iLTagETNv5dqYBA6S4TaVVx1tn3BNPvsQO4AjsbV5qzUj+h5CukdJ7
	 UC+d3mepT1U1q6BvcODXpML2ddMFWjT+gzGq2PcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pin-yen Lin <treapking@google.com>,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 514/592] gve: Fix link flap after ethtool ops
Date: Thu, 10 Dec 2026 14:39:45 +0100
Message-ID: <20261210134045.261109557@linuxfoundation.org>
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

From: Pin-yen Lin <treapking@google.com>

[ Upstream commit b1a53c452457d003909ea5a55fb8190012dac947 ]

When modifying device features via ethtool, GVE causes a short link-down
after the ethtool command completes, which can break scripts that use
the network interface right after the ethtool command.

This issue was discovered and actually triggered by the
drivers/net/ping.py selftest. Modifying checksum offload features via
ethtool caused a transient carrier drop ("Lost carrier", DHCP lease lost),
causing the immediate ping invocation to fail.

Fix it by calling gve_turnup_and_check_status() in gve_queues_start()
instead of deferring the link status update to the service task, so the
carrier status is updated synchronously before returning to userspace.

Take netdev_lock() around the link status update in gve_service_task(),
so that it is serialized with the synchronous update. All other callers
of gve_handle_link_status() already hold the instance lock.
Still queue the service task after the synchronous update, so that a
reset requested while the service task was disabled during gve_reset()
or suspend is handled once the queues come back up.

This change was tested using the DQO RDA queue format.

Cc: stable@vger.kernel.org
Fixes: 3b7cc73628ff ("gve: Use link status register to report link status")
Signed-off-by: Pin-yen Lin <treapking@google.com>
Reviewed-by: Joshua Washington <joshwash@google.com>
Signed-off-by: Harshitha Ramamurthy <hramamurthy@google.com>
Link: https://patch.msgid.link/20261109182036.2910559-5-hramamurthy@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Pin-yen: no ctrl_ops or instance lock; read device_status directly and
  hold rtnl_lock() for the service task's link update ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_main.c | 63 ++++++++++++----------
 1 file changed, 36 insertions(+), 27 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index 34e1e421cef85..892bed5000a29 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1399,6 +1399,34 @@ static void gve_queues_mem_remove(struct gve_priv *priv)
 	gve_queues_mem_free(priv, &tx_alloc_cfg, &rx_alloc_cfg);
 }
 
+static void gve_handle_link_status(struct gve_priv *priv, bool link_status)
+{
+	ASSERT_RTNL();
+
+	if (!gve_get_napi_enabled(priv))
+		return;
+
+	if (link_status == netif_carrier_ok(priv->dev))
+		return;
+
+	if (link_status) {
+		netdev_info(priv->dev, "Device link is up.\n");
+		netif_carrier_on(priv->dev);
+	} else {
+		netdev_info(priv->dev, "Device link is down.\n");
+		netif_carrier_off(priv->dev);
+	}
+}
+
+static void gve_turnup_and_check_status(struct gve_priv *priv)
+{
+	u32 status;
+
+	gve_turnup(priv);
+	status = ioread32be(&priv->reg_bar0->device_status);
+	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
+}
+
 /* The passed-in queue memory is stored into priv and the queues are made live.
  * No memory is allocated. Passed-in memory is freed on errors.
  */
@@ -1460,7 +1488,7 @@ static int gve_queues_start(struct gve_priv *priv,
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1603,23 +1631,6 @@ static int gve_add_xdp_queues(struct gve_priv *priv)
 	return err;
 }
 
-static void gve_handle_link_status(struct gve_priv *priv, bool link_status)
-{
-	if (!gve_get_napi_enabled(priv))
-		return;
-
-	if (link_status == netif_carrier_ok(priv->dev))
-		return;
-
-	if (link_status) {
-		netdev_info(priv->dev, "Device link is up.\n");
-		netif_carrier_on(priv->dev);
-	} else {
-		netdev_info(priv->dev, "Device link is down.\n");
-		netif_carrier_off(priv->dev);
-	}
-}
-
 static int gve_set_xdp(struct gve_priv *priv, struct bpf_prog *prog,
 		       struct netlink_ext_ack *extack)
 {
@@ -2015,15 +2026,6 @@ static void gve_turnup(struct gve_priv *priv)
 	gve_set_napi_enabled(priv);
 }
 
-static void gve_turnup_and_check_status(struct gve_priv *priv)
-{
-	u32 status;
-
-	gve_turnup(priv);
-	status = ioread32be(&priv->reg_bar0->device_status);
-	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
-}
-
 static struct gve_notify_block *gve_get_tx_notify_block(struct gve_priv *priv,
 							unsigned int txqueue)
 {
@@ -2285,7 +2287,14 @@ static void gve_service_task(struct work_struct *work)
 	gve_handle_status(priv, status);
 
 	gve_handle_reset(priv);
+
+	/* Serialize with the synchronous link status updates, which all run
+	 * under rtnl_lock.
+	 */
+	rtnl_lock();
+	status = ioread32be(&priv->reg_bar0->device_status);
 	gve_handle_link_status(priv, GVE_DEVICE_STATUS_LINK_STATUS_MASK & status);
+	rtnl_unlock();
 }
 
 static void gve_set_netdev_xdp_features(struct gve_priv *priv)
-- 
2.53.0



