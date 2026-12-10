Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916714;
	b=1cZnoM/DJNKgrdTyRhRWWgfsBv7Kr4Vrh8T4QJJwoDmfFsBlyakohnrg/FergzClWLpe
	 a8yAqzuKNzQ8PmW41Q7Da3iMmy514q8OOlFfqSSOiqizU1eOLrrVrGwqFl9hMGqc1XdcL
	 WZKJj0cZlu/GtvQqSTdOp4pZvzcMslck9iSg4kx9J7T+1GoGClijA7EjH+t77cT/I3iXD
	 LGRQbMDp5odDlvu6S5E8NqdtK0+Vz70JYzG/GGQIxcFEYfkmG/r7t2/iiBCKIumZiAWJ1
	 sK+i8a1IcAXGfvfN/hauZtsaJdenLHc7KylsG3qY0VGKv/65YOA0n0TLYPrhnHynT+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmrJZ8t3aaKh4wgoQtfPrkh7w0dbPkHKEjiMZfLAsLU=;
	b=daSzdtfWZTae3TTdTMAdeQ6u9re4XIKeHASX7ZgxZVr8K9lFVlRda+NeAtSWZxZFNBd4
	 NdF7ZfRQhqYRmYfPZkoN2bZZXbeT0Wghvn0y+Dg9pBCTlul1BD3cd6Q3kNElrZInFekAb
	 gY8vRYxmhRzebabX/fAvJVWbkJV10eiW5fscIzyqXT6kX0EFyOHnDc6okGnEy3qBch9Bj
	 V16pKWANIAevy5X+HgY3tsOnJH8cngSHQ3rdLD7UwKX8akprqHh+JkTfEqleoWndjTBte
	 h/oFm4kJ4P1hkNIciWxC7ebRmJshPuXgfl+FcO/FfxXet7IRHdnBt28/vofUQXdX2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jvtTGHQA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC56606A31D;
	Thu, 10 Dec 2026 15:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jvtTGHQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A571F0092B;
	Thu, 10 Dec 2026 15:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916714;
	bh=TmrJZ8t3aaKh4wgoQtfPrkh7w0dbPkHKEjiMZfLAsLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jvtTGHQAFdq53/wJ/O4eMTD3MIZyKixp0sM6VGZYPj/R0dZmVBdU4GXGKsE3Tg/C+
	 5dnBqTanV/MP5IpwF8wDnHJJ/ZS0/echCfm+QaPCdkKTdfzG+8bdYupQQBXeUjBQUd
	 n5QybxHBkKlsrJw8R3EnA3wZZttVSIyBsJU6+3R4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pin-yen Lin <treapking@google.com>,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 436/502] gve: Fix link flap after ethtool ops
Date: Thu, 10 Dec 2026 14:39:44 +0100
Message-ID: <20261210134034.705689939@linuxfoundation.org>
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
index 6258eccff0521..97677e1a02ae2 100644
--- a/drivers/net/ethernet/google/gve/gve_main.c
+++ b/drivers/net/ethernet/google/gve/gve_main.c
@@ -1344,6 +1344,34 @@ static void gve_drain_page_cache(struct gve_priv *priv)
 		page_frag_cache_drain(&priv->rx[i].page_cache);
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
 static int gve_open(struct net_device *dev)
 {
 	struct gve_priv *priv = netdev_priv(dev);
@@ -1394,7 +1422,7 @@ static int gve_open(struct net_device *dev)
 			  round_jiffies(jiffies +
 				msecs_to_jiffies(priv->stats_report_timer_period)));
 
-	gve_turnup(priv);
+	gve_turnup_and_check_status(priv);
 	queue_work(priv->gve_wq, &priv->service_task);
 	priv->interface_up_cnt++;
 	return 0;
@@ -1511,23 +1539,6 @@ static int gve_add_xdp_queues(struct gve_priv *priv)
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
@@ -2083,7 +2094,14 @@ static void gve_service_task(struct work_struct *work)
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



