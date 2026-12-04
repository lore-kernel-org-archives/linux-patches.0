Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380218;
	b=3g6qh3uYElcw710qLKvjEYNSY3BkPguED0Vt0wasBrh7joAajtStM6FwqSzfeDjTja7t
	 KjO0365e9NLqsNuSDD3oa8evPYKPdpkTAW/kYB6IXxBh9zcNAb4oJld48Y1j3RGkyl+re
	 2gfeSygPKrtQD4VzPjbzhvHsLhnc4suHyG+pn8VBMBu4mXPrPi7SJs68VG8fl5YIdP/Zo
	 FYMynUWfdA5zskLbGtwuVINy2KrE4acDu9EocyjKhCE41QNlx1S3uzRFztj9x/kNHwFKv
	 1CI5MqT50uijJeuSYio/Itk4DhIVanP3MdxwguViT9ep7V4qa+KGi469JGHrN6uh5oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380218;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WkuxyACKvOcG80zfXRmiM7Ka1fK1vbV6IEjhYn+1O5w=;
	b=D3FvRKGuVulszYWgsbjk6krF+DZ+0v6Bcwz1Bc123Fg+q0AXZpJBKbYkSUCBRju7kjZQ
	 ymex33gO1SP7YPnjnQxGRZNbPYakPoa6tBT2kHfHtcKwBC8Zl/ZZDgOazYiAKKswM1Orp
	 sC9T7PgrZBEonrcj07mJPsURLOmt9EmZ3Go2fgfINShE96p99VSBwP0oEbH3moafirPQj
	 hI36SP5/yHFYacDPwKVP3szJXGfDCj2PzaXLqIl/uEPI6O4aTgzQyxH18s9mUpRtoxSfQ
	 96gE0CftHWAYYjtAZ0Miz57kiY3TXKr0hcgokDA+OlJNMnZ1VLcY12xM8VJsjIZBP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CfVIMQGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20C7606A336;
	Fri,  4 Dec 2026 10:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CfVIMQGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392961F00931;
	Fri,  4 Dec 2026 10:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380218;
	bh=WkuxyACKvOcG80zfXRmiM7Ka1fK1vbV6IEjhYn+1O5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CfVIMQGVh78fU3qwLRfMQ8FobD1+jzTs5OBmlvEenKFhxorSpnJ4d/QmkxxCbJCIX
	 RUaMvpMsgQbtH2cfq3MpxoJVqpZujNv5TAWUDH3HH5Rp5crkNvjyfn0nsxeLzjdZ/c
	 4axzZ/e1P6MhEsX6pH40KwLdWJOKRZ+qKXBWcRuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Duyck <alexanderduyck@fb.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 137/742] fbnic: Initialize and reset the HW stats before they can be read
Date: Fri,  4 Dec 2026 19:00:01 +0900
Message-ID: <20261204100638.765747842@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Alexander Duyck <alexanderduyck@fb.com>

[ Upstream commit 4b5153b389627d81f80eef49a5f27032c36378f6 ]

The HW stats are kept as running totals that advance by the difference
between each counter and the value last read, so the last values have
to be captured before the first read, and rebased whenever the hardware
counters are reset. Three paths get the ordering wrong.

The fbnic_probe function creates the debugfs directory, including the
pcie_stats file, before it calls the fbnic_init_hw_stats function. A
read in that window takes the stats lock before it has been initialized,
and accumulates deltas against baselines that have not been captured.

On resume, the __fbnic_pm_attach function rebases the stats only after
it has returned early for a device in init failure mode, though such a
device still exposes the PCIe stats through debugfs. And during PCI
error recovery it runs from the resume callback, after the
__fbnic_pm_resume function has already restored MMIO access from the
slot_reset callback, so a debugfs read in between takes its delta
against the values from before the reset and the totals jump by close
to the full width of each counter.

Initialize the stats before the debugfs directory and the devlink
instance are registered. Rebase them in the __fbnic_pm_resume function,
in the same stats lock section that restores MMIO access, so no read can
see the reset counters first, ahead of its init failure check.

The issue was found by code review, and the recovery case confirmed by
hardware testing with forced AER/DPC recovery.

Fixes: 25ba596d137d ("eth: fbnic: add PCIe hardware statistics")
Fixes: 9f61eb2d185b ("eth: fbnic: add locking support for hw stats")
Fixes: 05ec5504ff69 ("fbnic: Fix service task races with ndo_stop and PM suspend")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
Link: https://patch.msgid.link/179460251204.8819.12233374584808838528.stgit@ahduyck-xeon-server.home.arpa
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c | 11 +++++++++--
 drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h |  1 +
 drivers/net/ethernet/meta/fbnic/fbnic_pci.c      | 16 ++++++++++------
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
index c3b9e8fae396f..076bfcac47d67 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.c
@@ -539,9 +539,10 @@ static void fbnic_reset_hw_mac_stats(struct fbnic_dev *fbd,
 	mac->get_rmon_stats(fbd, true, &mac_stats->rmon);
 }
 
-void fbnic_reset_hw_stats(struct fbnic_dev *fbd)
+void __fbnic_reset_hw_stats(struct fbnic_dev *fbd)
 {
-	spin_lock(&fbd->hw_stats.lock);
+	lockdep_assert_held(&fbd->hw_stats.lock);
+
 	fbnic_reset_phy_stats(fbd, &fbd->hw_stats.phy);
 	fbnic_reset_tmi_stats(fbd, &fbd->hw_stats.tmi);
 	fbnic_reset_tti_stats(fbd, &fbd->hw_stats.tti);
@@ -550,6 +551,12 @@ void fbnic_reset_hw_stats(struct fbnic_dev *fbd)
 	fbnic_reset_hw_rxq_stats(fbd, fbd->hw_stats.hw_q);
 	fbnic_reset_pcie_stats_asic(fbd, &fbd->hw_stats.pcie);
 	fbnic_reset_hw_mac_stats(fbd, &fbd->hw_stats.mac);
+}
+
+void fbnic_reset_hw_stats(struct fbnic_dev *fbd)
+{
+	spin_lock(&fbd->hw_stats.lock);
+	__fbnic_reset_hw_stats(fbd);
 	spin_unlock(&fbd->hw_stats.lock);
 }
 
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h
index caea4be46762a..5eb1e8b29ef9d 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_hw_stats.h
@@ -154,6 +154,7 @@ struct fbnic_hw_stats {
 
 u64 fbnic_stat_rd64(struct fbnic_dev *fbd, u32 reg, u32 offset);
 
+void __fbnic_reset_hw_stats(struct fbnic_dev *fbd);
 void fbnic_reset_hw_stats(struct fbnic_dev *fbd);
 void fbnic_init_hw_stats(struct fbnic_dev *fbd);
 void fbnic_get_hw_q_stats(struct fbnic_dev *fbd,
diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_pci.c b/drivers/net/ethernet/meta/fbnic/fbnic_pci.c
index 1335310a1cc18..51a1acc5fca17 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_pci.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_pci.c
@@ -347,13 +347,13 @@ static int fbnic_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 */
 	fbnic_fw_log_enable(fbd, true);
 
+	/* Capture snapshot of hardware stats so netdev can calculate delta */
+	fbnic_init_hw_stats(fbd);
+
 	fbnic_devlink_register(fbd);
 	fbnic_devlink_otp_check(fbd, "error detected during probe");
 	fbnic_dbg_fbd_init(fbd);
 
-	/* Capture snapshot of hardware stats so netdev can calculate delta */
-	fbnic_init_hw_stats(fbd);
-
 	fbnic_hwmon_register(fbd);
 
 	if (!fbd->dsn) {
@@ -495,10 +495,16 @@ static int __fbnic_pm_resume(struct device *dev)
 	struct fbnic_net *fbn;
 	int err;
 
-	/* Restore MMIO access */
+	/* Restore MMIO access and rebase the HW stats in one step, so that
+	 * no stats read can take its delta from counters the reset cleared
+	 * against the values read before it.
+	 */
 	iomap_table = pcim_iomap_table(to_pci_dev(dev));
+	spin_lock(&fbd->hw_stats.lock);
 	fbd->uc_addr0 = iomap_table[0];
 	fbd->uc_addr4 = iomap_table[4];
+	__fbnic_reset_hw_stats(fbd);
+	spin_unlock(&fbd->hw_stats.lock);
 
 	/* Rerequest the IRQs */
 	err = fbnic_alloc_irqs(fbd);
@@ -579,8 +585,6 @@ static void __fbnic_pm_attach(struct device *dev)
 	rtnl_lock();
 	netdev_lock(netdev);
 
-	fbnic_reset_hw_stats(fbd);
-
 	if (netif_running(netdev))
 		fbnic_up(fbn);
 
-- 
2.53.0



