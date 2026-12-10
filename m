Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917888;
	b=N3D2V6ahHSMjO7tODTCMANjYd6QhfvSZpIMZCtDpKz+f9mtaYrBI8S8e8UYeQCUPBOU6
	 cT2OFjpZHRBL5/bprtDwIM+cbsqm98i83Cbth+OZvC2nfGoJad4VI3Dde31vOmpw4399A
	 +lnUR72I7G+tn3BJbC0RHDzNTUYYmCgV10qTOF9oQ4Nfo03fE1ucIUVVkPaKxFHcQfcMU
	 ohN02q/C6X0rrzeZwA8gjYT61uJmKRsSr/2jPUMfHqCuSy7I69jn+raSLOYtibBxN/lSz
	 RF24d2/UrWnJPsyBuVXyiE3H+iTDatSB3HtmazUIRPFqdYDxAkBDKvO/Vy1kAKbG3UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubxEVd0sGxFWVpaiV8rG90mYUmiCG2uLHsFEjleP9OE=;
	b=VnsRQsu/GwgtpvqaeHy7rVNXpp63OaIT8PvhBEuDkscQkucmqI3m4pxBRO+rIl/yMuYR
	 BGeYzNlknu42yn8mvrtCRyJiLlPaJeDoOWB6IxAXBcC9HZCcIp940DtyJtEvJQgYnMIXX
	 pBD/QTlzaaaL1ganPGuIr+0+rgILCPnc/aBafIv6ZNeylJP5b4n7lCK7Djy3um6YYOman
	 d6sFFAcxKm8r9wHBOLD5DePxhIZqXznfaLg+deNFH8W5VE/Xb98k9bX8FtgFL93QpMBxQ
	 /Iyw734bMp4DYt6aEsiQ2ZlVqGakeDRQFp39Uqd75+/sijVFGJUFHAhcazqMvCOkYTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w0LZmPml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BAC0606A31A;
	Thu, 10 Dec 2026 15:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w0LZmPml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE2081F00936;
	Thu, 10 Dec 2026 15:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917888;
	bh=ubxEVd0sGxFWVpaiV8rG90mYUmiCG2uLHsFEjleP9OE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w0LZmPmlQ4RHMOEyXp2RMtwkKREcRT7KJ5SqouGFB1SIFM9hicx5qx1LJ6WHA/9mG
	 zTTXklyHKsvbnQ7Ps6rz/p9/4fxXzYwGI3sOVmkEPeMddxDOi+aqaQzdrI/Wf1zsE/
	 f0OJ8XKewq1T3dzS3ODvQ0ln/KDZqam/yyzotTRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pin-yen Lin <treapking@google.com>,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 388/443] gve: Fix link flap after ethtool ops
Date: Thu, 10 Dec 2026 14:39:51 +0100
Message-ID: <20261210134030.395323937@linuxfoundation.org>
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
[ Pin-yen: no ctrl_ops or gve_queues_start(); check link status in
  gve_open() and hold rtnl_lock() for the service task's link update ]
Signed-off-by: Pin-yen Lin <treapking@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_main.c | 54 ++++++++++++++--------
 1 file changed, 36 insertions(+), 18 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_main.c b/drivers/net/ethernet/google/gve/gve_main.c
index f5df568eae0a5..8ac72912b50e3 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -987,6 +987,34 @@ static int gve_reset_recovery(struct gve_priv *priv, bool was_up);
 static void gve_turndown(struct gve_priv *priv);
 static void gve_turnup(struct gve_priv *priv);
 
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
 static int gve_open(struct net_device *dev)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -1028,7 +1056,7 @@ static int gve_open(struct net_device *dev)
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1396,23 +1424,6 @@ void gve_handle_report_stats(struct gve_priv *priv)
 	spin_unlock_bh(&priv->stats_lock);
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
 /* Handle NIC status register changes, reset requests and report stats */
 static void gve_service_task(struct work_struct *work)
 {
@@ -1423,7 +1434,14 @@ static void gve_service_task(struct work_struct *work)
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
 
 static int gve_init_priv(struct gve_priv *priv, bool skip_describe_device)
-- 
2.53.0



