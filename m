Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912581;
	b=5IuVzvS8A2VGNGQJtNLvtCfThHjWQku/gMCMHzE+yEUdSowdDvN5MTqgtzFWnqQLdmnM
	 /YPtYyQcCdBpL70BsmTkID56yl3rwqi/i9PWNbY9tO13aHSk7caWBrz8qoNeq4B0kgdt8
	 MY95iFczLct3JUgGDz4dvEPVREyWM/Wn+xSUJ4BSbXWKxaE1sLO4zf9UCu2Skt5AtDr67
	 62R8tqDMvWt6ghNC6MH6dMmynP6ak5tMO449WoFj1Qk9viLJTUrU4/tYb1CWt5cvajZH8
	 tJzr4hhuuw7LHpswDAMlaJJVS/QMklmgI+9lyb1BUQbTcVSne2jmtbYx1FWCp0FATug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m6tLNqb5r4FbVNSN4+wgA9HI0p8l3ED385OSuSLs65Q=;
	b=yAH1U0MhswhuZryA9jfuhRRDh+RVyZyaNWwX9ssdVrvh2UuGuFUFJcESW+lsbNdpN5DX
	 2K+vm+2FoHo9NqW90QOeQZY+3LqqLFpvxuoT8MMYIzRCRTfIYHQWbu02aN5vuq6tEWQ5j
	 3yzOn5bM5v0l74wHR1F829FhFEgwQAfNOvLG/Y7kZ4TLpPVwXDttONsH2ft4UNSQyhf2Y
	 dLTOYoY2+h5Y8UERf3pfqyNfceNHYYuVyjhLukrnHq6ypEfXKZV812SME0j56BJ9FdRRG
	 qPSdSmONSsx/R9XQqydch3iN/1KQV/Di9BQ0JQTnEOoekXD/i4H5bh7+lCM8Qu4dfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pXCJSVfE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DDC606A32D;
	Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pXCJSVfE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D2B1F0092B;
	Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912580;
	bh=m6tLNqb5r4FbVNSN4+wgA9HI0p8l3ED385OSuSLs65Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pXCJSVfEOYdnvK5uxn/NGsIq21Zq71PjpEbvORHHU1vRxKqYsWOeEGvh9XpIBa6bF
	 AfJlcRwdbUPhd7ZDXjZSPvWoMNLeaHbWPMrjfHNIhT112IAFwlBVGXvYfuKT4iMjs6
	 6S1b/szkHSK864SPmg2fo980ZCkEKMRV6kaIYRAk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	Stuart Summers <stuart.summers@intel.com>,
	Matt Roper <matthew.d.roper@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 366/588] drm/xe/pf: Program LMTT directory pointer from each GTs init path
Date: Thu, 10 Dec 2026 14:37:18 +0100
Message-ID: <20261210134041.348795693@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

[ Upstream commit 3654a4d734df960d303d2494037606c72525c0a3 ]

The LMTT directory pointer is configured on every GT of the tile only
from the primary GT's init/reset flow. On new platforms, both primary and
media GTs have their own forcewake. Primary GT's init holds only its own
forcewake, so the media GT write can be lost.

Program the LMTT directory pointer from each GT's own init and restart
path, while that GT's forcewake is held.

Also use MCR registers for primary GT and unicast registers for media GT.

Fixes: ad69d62588cd ("drm/xe/pf: Program LMTT directory pointer on all GTs within a tile")
Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Cc: Michał Winiarski <michal.winiarski@intel.com>
Cc: Stuart Summers <stuart.summers@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
Link: https://patch.msgid.link/20261105114923.880265-4-satyanarayana.k.v.p@intel.com
(cherry picked from commit a8653bee6a0404e9962e80894eae0afab355cbd3)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Adapted to a tree without MERT support: dropped the MERT_LMEM_CFG write and unused locals, adjusted includes and register-header context, and kept the existing xe_gt_sriov_pf_init() call in the PF init block. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
 drivers/gpu/drm/xe/xe_gt.c           | 11 ++---
 drivers/gpu/drm/xe/xe_lmtt.c         | 60 +++++++++++++++++++++-------
 drivers/gpu/drm/xe/xe_lmtt.h         |  5 ++-
 4 files changed, 54 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
index 7d90e4dd86d0e..be90843b81d20 100644
--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
@@ -93,6 +93,7 @@
 #define VE1_AUX_INV				XE_REG(0x42b8)
 #define   AUX_INV				REG_BIT(0)
 
+#define XE2_LMEM_CFG_MCR			XE_REG_MCR(0x48b0)
 #define XE2_LMEM_CFG				XE_REG(0x48b0)
 
 #define XEHP_TILE_ADDR_RANGE(_idx)		XE_REG_MCR(0x4900 + (_idx) * 4)
diff --git a/drivers/gpu/drm/xe/xe_gt.c b/drivers/gpu/drm/xe/xe_gt.c
index f0fba8ff28fc5..ed42ba5f6bf0a 100644
--- a/drivers/gpu/drm/xe/xe_gt.c
+++ b/drivers/gpu/drm/xe/xe_gt.c
@@ -626,10 +626,8 @@ static int gt_init_with_all_forcewake(struct xe_gt *gt)
 		xe_gt_apply_ccs_mode(gt);
 	}
 
-	if (IS_SRIOV_PF(gt_to_xe(gt)) && xe_gt_is_main_type(gt))
-		xe_lmtt_init_hw(&gt_to_tile(gt)->sriov.pf.lmtt);
-
 	if (IS_SRIOV_PF(gt_to_xe(gt))) {
+		xe_lmtt_init_hw(gt);
 		xe_gt_sriov_pf_init(gt);
 		xe_gt_sriov_pf_init_hw(gt);
 	}
@@ -828,11 +826,10 @@ static int do_gt_restart(struct xe_gt *gt)
 	if (err)
 		return err;
 
-	if (IS_SRIOV_PF(gt_to_xe(gt)) && xe_gt_is_main_type(gt))
-		xe_lmtt_init_hw(&gt_to_tile(gt)->sriov.pf.lmtt);
-
-	if (IS_SRIOV_PF(gt_to_xe(gt)))
+	if (IS_SRIOV_PF(gt_to_xe(gt))) {
+		xe_lmtt_init_hw(gt);
 		xe_gt_sriov_pf_init_hw(gt);
+	}
 
 	xe_mocs_init(gt);
 
diff --git a/drivers/gpu/drm/xe/xe_lmtt.c b/drivers/gpu/drm/xe/xe_lmtt.c
index 62fc5a1a332d7..6a6eb608cca24 100644
--- a/drivers/gpu/drm/xe/xe_lmtt.c
+++ b/drivers/gpu/drm/xe/xe_lmtt.c
@@ -11,13 +11,15 @@
 
 #include "xe_assert.h"
 #include "xe_bo.h"
-#include "xe_tlb_inval.h"
+#include "xe_gt.h"
+#include "xe_gt_mcr.h"
 #include "xe_lmtt.h"
 #include "xe_map.h"
 #include "xe_mmio.h"
 #include "xe_res_cursor.h"
 #include "xe_sriov.h"
 #include "xe_sriov_printk.h"
+#include "xe_tlb_inval.h"
 
 /**
  * DOC: Local Memory Translation Table
@@ -190,40 +192,70 @@ int xe_lmtt_init(struct xe_lmtt *lmtt)
 	return err;
 }
 
-static void lmtt_setup_dir_ptr(struct xe_lmtt *lmtt)
+static void lmtt_setup_dir_ptr_gt(struct xe_gt *gt, u32 config)
+{
+	struct xe_device *xe = gt_to_xe(gt);
+	struct xe_reg_mcr reg_mcr;
+	struct xe_reg reg;
+	u32 val_read;
+
+	if (GRAPHICS_VER(xe) < 20) {
+		reg = LMEM_CFG;
+		xe_mmio_write32(&gt->mmio, reg, config);
+		return;
+	}
+
+	if (xe_gt_is_main_type(gt)) {
+		reg_mcr = XE2_LMEM_CFG_MCR;
+		xe_gt_mcr_multicast_write(gt, reg_mcr, config);
+		val_read = xe_gt_mcr_unicast_read_any(gt, reg_mcr);
+		xe_gt_assert_msg(gt, val_read == config, "LMEM_CFG_MCR: %#x != %#x\n",
+				 config, val_read);
+	} else {
+		reg = XE2_LMEM_CFG;
+		xe_mmio_write32(&gt->mmio, reg, config);
+
+		if (MEDIA_VER(xe) >= 35) {
+			val_read = xe_mmio_read32(&gt->mmio, reg);
+			xe_gt_assert_msg(gt, val_read == config, "LMEM_CFG: %#x != %#x\n",
+					 config, val_read);
+		}
+	}
+}
+
+static void lmtt_setup_dir_ptr(struct xe_lmtt *lmtt, struct xe_gt *gt)
 {
-	struct xe_tile *tile = lmtt_to_tile(lmtt);
-	struct xe_device *xe = tile_to_xe(tile);
 	dma_addr_t offset = xe_bo_main_addr(lmtt->pd->bo, XE_PAGE_SIZE);
-	struct xe_gt *gt;
-	u8 id;
+	u32 config;
 
 	lmtt_debug(lmtt, "DIR offset %pad\n", &offset);
 	lmtt_assert(lmtt, xe_bo_is_vram(lmtt->pd->bo));
 	lmtt_assert(lmtt, IS_ALIGNED(offset, SZ_64K));
 
-	for_each_gt_on_tile(gt, tile, id)
-		xe_mmio_write32(&gt->mmio,
-				GRAPHICS_VER(xe) >= 20 ? XE2_LMEM_CFG : LMEM_CFG,
-				LMEM_EN | REG_FIELD_PREP(LMTT_DIR_PTR, offset / SZ_64K));
+	config = LMEM_EN | REG_FIELD_PREP(LMTT_DIR_PTR, offset / SZ_64K);
+
+	lmtt_setup_dir_ptr_gt(gt, config);
 }
 
 /**
  * xe_lmtt_init_hw - Perform LMTT hardware initialization.
- * @lmtt: the &xe_lmtt to initialize
+ * @gt: the &xe_gt for which lmtt is initialized
  *
  * This function is a second step of the LMTT initialization.
- * This function registers LMTT Root Directory prepared in xe_lmtt_init().
+ * This function registers LMTT Root Directory prepared in xe_lmtt_init()
+ * on the given GT.
  *
  * This function shall be called after every hardware reset.
  * This function shall be called only when running as a PF driver.
  */
-void xe_lmtt_init_hw(struct xe_lmtt *lmtt)
+void xe_lmtt_init_hw(struct xe_gt *gt)
 {
+	struct xe_lmtt *lmtt = &gt_to_tile(gt)->sriov.pf.lmtt;
+
 	if (!lmtt->pd)
 		return;
 
-	lmtt_setup_dir_ptr(lmtt);
+	lmtt_setup_dir_ptr(lmtt, gt);
 }
 
 static int lmtt_invalidate_hw(struct xe_lmtt *lmtt)
diff --git a/drivers/gpu/drm/xe/xe_lmtt.h b/drivers/gpu/drm/xe/xe_lmtt.h
index 75a234fbf3670..3a429ddb467a7 100644
--- a/drivers/gpu/drm/xe/xe_lmtt.h
+++ b/drivers/gpu/drm/xe/xe_lmtt.h
@@ -9,12 +9,13 @@
 #include <linux/types.h>
 
 struct xe_bo;
+struct xe_gt;
 struct xe_lmtt;
 struct xe_lmtt_ops;
 
 #ifdef CONFIG_PCI_IOV
 int xe_lmtt_init(struct xe_lmtt *lmtt);
-void xe_lmtt_init_hw(struct xe_lmtt *lmtt);
+void xe_lmtt_init_hw(struct xe_gt *gt);
 void xe_lmtt_invalidate_hw(struct xe_lmtt *lmtt);
 int xe_lmtt_prepare_pages(struct xe_lmtt *lmtt, unsigned int vfid, u64 range);
 int xe_lmtt_populate_pages(struct xe_lmtt *lmtt, unsigned int vfid, struct xe_bo *bo, u64 offset);
@@ -22,7 +23,7 @@ void xe_lmtt_drop_pages(struct xe_lmtt *lmtt, unsigned int vfid);
 u64 xe_lmtt_estimate_pt_size(struct xe_lmtt *lmtt, u64 size);
 #else
 static inline int xe_lmtt_init(struct xe_lmtt *lmtt) { return 0; }
-static inline void xe_lmtt_init_hw(struct xe_lmtt *lmtt) { }
+static inline void xe_lmtt_init_hw(struct xe_gt *gt) { }
 #endif
 
 #endif
-- 
2.53.0



