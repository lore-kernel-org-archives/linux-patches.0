Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911069;
	b=ZWDImGzT0nJSUeze3MHcgvvYC/1Ok1qDmySggU1q90fZzEaZMx53SwYDaEGoCTNZpkTv
	 KMo/gllzl53GRDMUWCapRNf7SerglqDPjmSSvy9/oGmormXE7PzYpa/WtEkLPTz9/sqyk
	 gs2SSZyzekRP79DizrAEeiHd3MXcRvPh1RQ/cUx+TbRrl1teWEg8W8KUSQgKcCQBnwJKy
	 jpkRNFfTECrbrBq2xC05sMMLGtQy0GWcXYfbMqWL0w7SAdxbB+dnus4Df+PnpHhl/Bt5X
	 zYCoMgNdjpBPFzhZmKx1f91NcDg7BDH7A8WPTDUsAQ3AykPEeAcDP0nx1iq/MmAQ9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9GLHWCpK0tmWhhRW60XeIeRxovDPtnqsC6sKThIiAxc=;
	b=etXkPRc6GUz0RJAzuRO2hp9eu0foqN0w3apkhrivXT0rLAe3Q3n/J9nE1E/qAlvMMmYJ
	 x1Es7p0OFyHFyaniAkEAzNnkjD76h5HB2ujsCBmLDaw/9HWX9Vi4E/Tpc5v4I2iYcktnr
	 aELHyHP4E7HwANkaG8w3VF4XjxxtzjsIfwr13TKMGs5fKSg8WlDHUwv5iFZLtmWXO9qS3
	 5zdJVKgIMzGPih2ASbExBW/tOeQBCXYSChWyh4ouPnS3/l/4Z90MHAEj+JPtETowfhlUw
	 7ShdR25OZOjHfRny9jYJzT6c+BzmYsYiQkPWNn+ikLviJpZrGoFiZV+uIUAa3eycELA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HLXevFCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0650A606A31D;
	Thu, 10 Dec 2026 13:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HLXevFCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E3941F0092B;
	Thu, 10 Dec 2026 13:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911068;
	bh=9GLHWCpK0tmWhhRW60XeIeRxovDPtnqsC6sKThIiAxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HLXevFCVHFGQ7+x7OFxdJfS02VVpeeX1sDyQPqZfE9yUOyNwJhio200BLljxgW1CX
	 JVJ5tLxCFliGz5k1RP+0n/4LAcHLOJ7UkgywX35qwYcoift80i40VW4YB4/dTsN7Lm
	 7rVpOQBEgUzTNQyD4R0duZcmNsgqLN184OUnLEWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 337/509] drm/xe/guc: Sanity check GuC-reported hwconfig table size
Date: Thu, 10 Dec 2026 14:38:04 +0100
Message-ID: <20261210134032.281745384@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit 768b0a41fe043deeacca43848f141cb8eff5eaca ]

The size of the hwconfig table is reported by the GuC in the DATA0 field
of the GET_HWCONFIG MMIO response. That field is 28 bits wide, so
theoretically the firmware can claim a table of up to ~256MB, but in
reality the table is much smaller.

Use an upper bound of 4K to check the returned size.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>
Link: https://patch.msgid.link/20260908231854.1218934-6-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 264ec299c7001ec40f589d1f71cd5542a04cf65a)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_hwconfig.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_hwconfig.c b/drivers/gpu/drm/xe/xe_guc_hwconfig.c
index b300901dbb8e1..fb8caf6e9240f 100644
--- a/drivers/gpu/drm/xe/xe_guc_hwconfig.c
+++ b/drivers/gpu/drm/xe/xe_guc_hwconfig.c
@@ -5,16 +5,29 @@
 
 #include "xe_guc_hwconfig.h"
 
+#include <linux/sizes.h>
+
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
 #include "abi/guc_actions_abi.h"
 #include "xe_bo.h"
 #include "xe_device_types.h"
+#include "xe_gt_printk.h"
 #include "xe_gt_types.h"
 #include "xe_guc.h"
 #include "xe_map.h"
 
+/*
+ * The hwconfig table is a small KLV blob, but its length is reported by the
+ * GuC in the 28-bit DATA0 field of the MMIO response, i.e. it can claim up to
+ * 256MB. Since the reported size drives both a GGTT-pinned BO allocation that
+ * lives for the whole device lifetime and several kzalloc()s in the readers,
+ * sanity check it against a generous upper bound instead of trusting the
+ * firmware value blindly.
+ */
+#define XE_GUC_HWCONFIG_MAX_SIZE	SZ_4K
+
 static int send_get_hwconfig(struct xe_guc *guc, u64 ggtt_addr, u32 size)
 {
 	u32 action[] = {
@@ -34,6 +47,12 @@ static int guc_hwconfig_size(struct xe_guc *guc, u32 *size)
 	if (ret < 0)
 		return ret;
 
+	if (ret > XE_GUC_HWCONFIG_MAX_SIZE) {
+		xe_gt_err(guc_to_gt(guc), "GuC reported invalid hwconfig table size %u (max %u)\n",
+			  ret, (u32)XE_GUC_HWCONFIG_MAX_SIZE);
+		return -EPROTO;
+	}
+
 	*size = ret;
 	return 0;
 }
-- 
2.53.0



