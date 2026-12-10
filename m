Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913206;
	b=eNwl6FDeMvuHolV6rPTRCmIH9pI/qkXgm1d1fEVFCXU2AurxgB3cBPEs0r/46TxsbPIO
	 OX3+NvqSG79/iMqtQiQBBvxbXVhe+4z+JszfpHW2Eug8wV778EvO2SYvYbqIwbQN+jBpa
	 BewOPuLirEiwpTG7xsw/XY2qVZI95CRI4Qpveqf9Own2VoBo9DDeDpiG8AHBoH7tta/48
	 LJLfkwmpb0D3LHOIKUYAbU3Pja5skWLEt1H2Q7AMbgdwilHh/RcFiEbwpNEEO41boi1Ml
	 Alh/jSwu/DZntX7OCiWZhhEloIFBZeqVJa1yFm85QVmnllREYFJxnh7L4MTF9Ifh7fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Jusn2D2vXCVJM93Ooai+ks/x79CHVvjQ/lqB6bAD2U=;
	b=ITHs6JAP9qljuNxsnZftmzfDIDgvQ5qmNZGlV/5MAfhcHskPA1NfrKppp7bsPs0n5xKK
	 pNXcfbZwp/uPhlkka01IF2Ph0fojSPSenrzaSAR2eZ65y9WL8Qvf622OMtVag/eZ5LVOI
	 wghV5Y/v57lyzzOdYO07Hbb/8JpItvqihYBy+JD+fOdKpENQTuxcN1MHOoo+bODLgeNDG
	 VkOFh7vcEezTtJf5cG+CIQiznuj68S50PCE4dmobLU6rt2ILFpJIZx9i/+c2qOkeG9NLT
	 kFcLhiM5IcYW9T9zm1DtuoP2nAupuwlC2qNiqNwXyOfvyAkG+bioW1MYvTsBKJiu9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mNYR53vz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34048606A31A;
	Thu, 10 Dec 2026 14:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mNYR53vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 875101F00A06;
	Thu, 10 Dec 2026 14:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913206;
	bh=4Jusn2D2vXCVJM93Ooai+ks/x79CHVvjQ/lqB6bAD2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mNYR53vzH6c4ByUzOYNLP9NBC4e29OuEHNU+eKNpN39cCw/0gVtvlU8Fm/4T/U6N+
	 P30X3cxQxSTvLy0SweS2v4RZsD3zrBCReqA+5skdYDf+5P1eAjU0TyBIJ4oREw+av2
	 8MNMshoMhakTt5z7yj4NgiKb+0GIo+mrnjxjWLus=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 394/588] fbnic: Cover all of the HW stats with the stats lock
Date: Thu, 10 Dec 2026 14:37:46 +0100
Message-ID: <20261210134042.012001095@linuxfoundation.org>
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

From: Alexander Duyck <alexanderduyck@fb.com>

[ Upstream commit 52a64e64230e03b45c13c615d7cdf0aeea39b210 ]

The hw_stats lock covers the PHY, TMI, TTI, RPC, RXB, queue and PCIe
stats, but the MAC stats are left to RTNL: the fbnic_reset_hw_stats
function resets them outside the lock and asserts RTNL, on the grounds
that the ethtool API is their only other user and holds RTNL. That is no
longer the case. ethtool only takes RTNL on the Netlink path for the
operations a driver lists in op_needs_rtnl, and fbnic lists only the
pause getter among the stats ones, so the eth-mac, eth-ctrl and rmon
getters update the MAC stats with only the netdev instance lock held,
racing each other and the reset.

Take the stats lock around the MAC stats updates in those getters and in
the reset, and drop the RTNL assertion. Take it in the pause getter as
well: it still runs under RTNL, but that no longer serializes it against
the reset once the reset does not rely on RTNL. The PCIe stats debugfs
read never needed RTNL, as the fbnic_get_hw_stats function updates those
stats under the stats lock, so drop it there too. The values are printed
from their 64-bit fields without the lock, as the counters keep changing
during the read anyway.

The issue was found by code review.

Fixes: 45079e00133e ("net: ethtool: optionally skip rtnl_lock on Netlink path for GET ops")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
Link: https://patch.msgid.link/179460250360.8819.2203630667210523871.stgit@ahduyck-xeon-server.home.arpa
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 4b5153b38962 ("fbnic: Initialize and reset the HW stats before they can be read")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c  |  3 ---
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c  |  8 ++++++++
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c | 13 +------------
 3 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c b/drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c
index 3a98b28380d87..1c9a0cf10c038 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_debugfs.c
@@ -3,7 +3,6 @@
 
 #include <linux/debugfs.h>
 #include <linux/pci.h>
-#include <linux/rtnetlink.h>
 #include <linux/seq_file.h>
 
 #include "fbnic.h"
@@ -247,7 +246,6 @@ static int fbnic_dbg_pcie_stats_show(struct seq_file *s, void *v)
 {
 	struct fbnic_dev *fbd = s->private;
 
-	rtnl_lock();
 	fbnic_get_hw_stats(fbd);
 
 	seq_printf(s, "ob_rd_tlp: %llu\n", fbd->hw_stats.pcie.ob_rd_tlp.value);
@@ -266,7 +264,6 @@ static int fbnic_dbg_pcie_stats_show(struct seq_file *s, void *v)
 		   fbd->hw_stats.pcie.ob_rd_no_cpl_cred.value);
 	seq_printf(s, "ob_rd_no_np_cred: %llu\n",
 		   fbd->hw_stats.pcie.ob_rd_no_np_cred.value);
-	rtnl_unlock();
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
index 343e14d09561d..72eb38a856b7b 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
@@ -1721,10 +1721,12 @@ fbnic_get_pause_stats(struct net_device *netdev,
 
 	mac_stats = &fbd->hw_stats.mac;
 
+	spin_lock(&fbd->hw_stats.lock);
 	fbd->mac->get_pause_stats(fbd, false, &mac_stats->pause);
 
 	pause_stats->tx_pause_frames = mac_stats->pause.tx_pause_frames.value;
 	pause_stats->rx_pause_frames = mac_stats->pause.rx_pause_frames.value;
+	spin_unlock(&fbd->hw_stats.lock);
 }
 
 static void
@@ -1780,6 +1782,7 @@ fbnic_get_eth_mac_stats(struct net_device *netdev,
 	mac_stats = &fbd->hw_stats.mac;
 	mac = fbd->mac;
 
+	spin_lock(&fbd->hw_stats.lock);
 	mac->get_eth_mac_stats(fbd, false, &mac_stats->eth_mac);
 
 	fbnic_set_counter(&eth_mac_stats->FramesTransmittedOK,
@@ -1808,6 +1811,7 @@ fbnic_get_eth_mac_stats(struct net_device *netdev,
 			  &mac_stats->eth_mac.BroadcastFramesReceivedOK);
 	fbnic_set_counter(&eth_mac_stats->FrameTooLongErrors,
 			  &mac_stats->eth_mac.FrameTooLongErrors);
+	spin_unlock(&fbd->hw_stats.lock);
 }
 
 static void
@@ -1820,12 +1824,14 @@ fbnic_get_eth_ctrl_stats(struct net_device *netdev,
 
 	mac_stats = &fbd->hw_stats.mac;
 
+	spin_lock(&fbd->hw_stats.lock);
 	fbd->mac->get_eth_ctrl_stats(fbd, false, &mac_stats->eth_ctrl);
 
 	eth_ctrl_stats->MACControlFramesReceived =
 		mac_stats->eth_ctrl.MACControlFramesReceived.value;
 	eth_ctrl_stats->MACControlFramesTransmitted =
 		mac_stats->eth_ctrl.MACControlFramesTransmitted.value;
+	spin_unlock(&fbd->hw_stats.lock);
 }
 
 static const struct ethtool_rmon_hist_range fbnic_rmon_ranges[] = {
@@ -1855,6 +1861,7 @@ fbnic_get_rmon_stats(struct net_device *netdev,
 
 	mac_stats = &fbd->hw_stats.mac;
 
+	spin_lock(&fbd->hw_stats.lock);
 	fbd->mac->get_rmon_stats(fbd, false, &mac_stats->rmon);
 
 	rmon_stats->undersize_pkts =
@@ -1870,6 +1877,7 @@ fbnic_get_rmon_stats(struct net_device *netdev,
 		rmon_stats->hist[i] = mac_stats->rmon.hist[i].value;
 		rmon_stats->hist_tx[i] = mac_stats->rmon.hist_tx[i].value;
 	}
+	spin_unlock(&fbd->hw_stats.lock);
 
 	*ranges = fbnic_rmon_ranges;
 }
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
index 8b9b2076beecd..c3b9e8fae396f 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
@@ -1,8 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) Meta Platforms, Inc. and affiliates. */
 
-#include <linux/rtnetlink.h>
-
 #include "fbnic.h"
 
 static void fbnic_hw_stat_rst32(struct fbnic_dev *fbd, u32 reg,
@@ -551,17 +549,8 @@ void fbnic_reset_hw_stats(struct fbnic_dev *fbd)
 	fbnic_reset_rxb_stats(fbd, &fbd->hw_stats.rxb);
 	fbnic_reset_hw_rxq_stats(fbd, fbd->hw_stats.hw_q);
 	fbnic_reset_pcie_stats_asic(fbd, &fbd->hw_stats.pcie);
-	spin_unlock(&fbd->hw_stats.lock);
-
-	/* Once registered, the only other access to MAC stats is via the
-	 * ethtool API which is protected by the rtnl_lock. The call to
-	 * fbnic_reset_hw_stats() during PCI recovery is also protected
-	 * by the rtnl_lock hence, we don't need the spinlock to access
-	 * the MAC stats.
-	 */
-	if (fbd->netdev)
-		ASSERT_RTNL();
 	fbnic_reset_hw_mac_stats(fbd, &fbd->hw_stats.mac);
+	spin_unlock(&fbd->hw_stats.lock);
 }
 
 void fbnic_init_hw_stats(struct fbnic_dev *fbd)
-- 
2.53.0



