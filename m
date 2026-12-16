Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436218;
	b=gK5kYQuzeR5fuHfKVKcG6p4HT2bvCeIdmdmAWSD95zZvjT/jhuEfcqwIAvTJC1+2G2MR
	 Nzrj2tPoG4bld8CVGxg+zi84G2HnLBtHGLRo/ODZHWJRVu/obX7kHBx4wFk573XsaouOX
	 FVd4j7o+q1+dufMP9FQUSCHySpYiZt8N8sn9wmbEzWhdsltC8yNXqJc7ZEbH9CKm+hmup
	 JqoghCDDo0HUOS+r/JK8t5gxTDcI1j5oUGuczgh0IESFRrPgHE6w0e2yn6Qe0d06XJj7m
	 hbPuIegZ0Z0X0p4tWnZit/Ck0xGYrm//V4mTnAIFEvqoE96MFYwjyeSACta1LhnRRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O9x8BWog+NHCs5viRP4XN6TKlDmDgQNcntRlEBDH0aw=;
	b=c7c97Iuhu2j9qxN+HebxcrDKWuuIbHiqbfej3uVQgJaVNitTE7Z73d7CGMt8JgZvaQv6
	 aj/ZJDiFKC7Wv8M0cnbDJLr9orVbgjDslfCvr3d5S4DEi2xRfI+/yAamvTiosr3VMnwmm
	 KjW3aia2itRrfDyfrL3Va7GUcuXD6Dw4ntMjuI6f6y6QG5zjSUGSzp3Qa4h4V9unw55bQ
	 nuraOVKDZP21hWHo543dI/JRiFfE0/F+yNBFYYkaCUFDSqajd3KtGfC2ydKwc18kO7dUt
	 qtluFoYSymtm5Cc6YCEiw88X6VP+DO7uHsUX0mRIy49siwltjTIyqWCqjCw7taUihJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mqZVLXqn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61216606A322;
	Wed, 16 Dec 2026 15:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mqZVLXqn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 758EB1F00936;
	Wed, 16 Dec 2026 15:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436218;
	bh=O9x8BWog+NHCs5viRP4XN6TKlDmDgQNcntRlEBDH0aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mqZVLXqnK2XiiH+GENwFbhwVFgNzLL+q93RE7IdgN+lInOlb2PDXzN96/u2liSpWx
	 aMqLaUrn1RIfTKzF30f71wnPywMpag8pKGCrsNAyg3Rpp4cidO0zOX0xPOL7aLc7x+
	 H0c6AkBGX/2LWH0pIfWIHcCKM+o19g4AXI1roYmw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0976/1124] wifi: nxpwifi: stop AP when delayed channel switch fails
Date: Wed, 16 Dec 2026 15:51:57 +0100
Message-ID: <20261216145407.240651780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit 2d9943c3aab162c84dd1f894efddf3c8b73b94f8 upstream.

The delayed channel-switch work can fail while stopping the BSS, setting
the beacon or restarting the AP. It then returns without telling
cfg80211, and TX stays enabled over the stopped BSS unless the request
set block_tx.

On each failure, stop the carrier and TX queues, clear uap_stop_tx and
request interface shutdown, then free the beacon update as on success.

Found by code review. Compile-tested with W=1.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/11h.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/11h.c b/drivers/net/wireless/nxp/nxpwifi/11h.c
index a6c87dfad9ee..d83f36b1c8a5 100644
--- a/drivers/net/wireless/nxp/nxpwifi/11h.c
+++ b/drivers/net/wireless/nxp/nxpwifi/11h.c
@@ -300,22 +300,22 @@ void nxpwifi_dfs_chan_sw_work(struct wiphy *wiphy, struct wiphy_work *work)
 	bss_cfg = &priv->bss_cfg;
 	if (!bss_cfg->beacon_period) {
 		nxpwifi_dbg(adapter, ERROR,
-			    "channel switch: AP already stopped\n");
-		goto out;
+			    "channel switch: AP configuration is missing\n");
+		goto stop_iface;
 	}
 
 	if (nxpwifi_send_cmd(priv, HOST_CMD_UAP_BSS_STOP,
 			     HOST_ACT_GEN_SET, 0, NULL, true)) {
 		nxpwifi_dbg(adapter, ERROR,
 			    "channel switch: Failed to stop the BSS\n");
-		goto out;
+		goto stop_iface;
 	}
 
 	if (nxpwifi_cfg80211_change_beacon(adapter->wiphy, priv->netdev,
 					   priv->ap_update_info)) {
 		nxpwifi_dbg(adapter, ERROR,
 			    "channel switch: Failed to set beacon\n");
-		goto out;
+		goto stop_iface;
 	}
 
 	nxpwifi_uap_set_channel(priv, bss_cfg, priv->dfs_chandef);
@@ -323,7 +323,7 @@ void nxpwifi_dfs_chan_sw_work(struct wiphy *wiphy, struct wiphy_work *work)
 	if (nxpwifi_config_start_uap(priv, bss_cfg)) {
 		nxpwifi_dbg(adapter, ERROR,
 			    "Failed to start AP after channel switch\n");
-		goto out;
+		goto stop_iface;
 	}
 
 	nxpwifi_dbg(adapter, MSG,
@@ -337,6 +337,13 @@ void nxpwifi_dfs_chan_sw_work(struct wiphy *wiphy, struct wiphy_work *work)
 		priv->uap_stop_tx = false;
 	}
 
+	goto out;
+
+stop_iface:
+	netif_carrier_off(priv->netdev);
+	nxpwifi_stop_net_dev_queue(priv->netdev, adapter);
+	priv->uap_stop_tx = false;
+	cfg80211_stop_iface(wiphy, &priv->wdev, GFP_KERNEL);
 out:
 	kfree(priv->ap_update_info);
 	priv->ap_update_info = NULL;
-- 
2.56.1



