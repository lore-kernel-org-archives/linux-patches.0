Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441589;
	b=QPyieVP9+p0li6btZ6DqJhsbHnmcFFLsG6ELoKY/ylo1UWwLITJ2nwBGmKszuUPHJdBK
	 POxzcmXFoiLy9wMQQMlLE0aqg5yojblzctdSXQKdHoiVTSvGEX4+JzDIuTJhZzJp4X1/n
	 DNN1WsK3LR0GNYXvshntdcsNpN10bA8PkGliOK3b8WyN2uZ3YA/Q3gu+FfYsAJ6yDTF8s
	 nOUKEqaVdhLYaF3wzUlNNdAh018qbdA+4NLw17z1qdbrBZ4CcoNXQfgt7/xnx8L+mbvUb
	 yvTx27pwCY/KR8H67fAZ7d/AevFLCfOXjtxelDo2iWeR5V9kFHfeatU+yDoff9E1mhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jl9l8UTP33wQ6avbUz3KjzYkmvLxF+awn1gMPVTOY4A=;
	b=YjAlICGhkD6tYgL/AoFO/YvTqARF8gC7E8bF+cYxaZX4m/43hcVIIQolC2QRDD/KY70z
	 e7xncyH4zAxCtCKABKOLceSF+CBT74WE+bkY7qADsrSc9Edvh+XVlj9HB6J7LMLIvvsx7
	 4kqeyD+CgECbl5x2FoAl4ZV0OlSQnylMChHFdebVI4tCZLRXHrYTsmGNvJrlL8kakiAcZ
	 ysY17M3KtDBzXWObWRGSEMcKbxeJj0J0lEvZxlkNNfb22fzjp6RO70hH7V/rKoY84F+zl
	 DfQDaCrH69wJPuWJAyo2B063QKUju02EFPDdj0CGIIR97zPASfvWgg50G5HjOIrBikw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zWj2l8br;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBA4606A31D;
	Wed, 16 Dec 2026 17:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zWj2l8br
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0576A1F00936;
	Wed, 16 Dec 2026 17:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441588;
	bh=Jl9l8UTP33wQ6avbUz3KjzYkmvLxF+awn1gMPVTOY4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zWj2l8brVpOPIWnY+6Om+gajUNzSf+J/zwGctf4bOzRuwsI0z9JMpToqMsb0hEXbX
	 NyueDNzwGZwkTf1epyoZOsJMiPmmsChmGsT6KqPicll/3jnsKvrFlQeQ8EqEn3xaj2
	 9JMym1D34JI7IuH6qAfLFMUNW5lFEwtc5e6xVnaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 479/747] drm/xe/guc: Sanity check GuC-reported hwconfig table size
Date: Wed, 16 Dec 2026 15:49:09 +0100
Message-ID: <20261216145318.951993779@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Kept xe_device.h and xe_gt.h instead of their _types.h equivalents. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_hwconfig.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_hwconfig.c b/drivers/gpu/drm/xe/xe_guc_hwconfig.c
index af2c817d552ca..5a9c9baad258d 100644
--- a/drivers/gpu/drm/xe/xe_guc_hwconfig.c
+++ b/drivers/gpu/drm/xe/xe_guc_hwconfig.c
@@ -5,6 +5,8 @@
 
 #include "xe_guc_hwconfig.h"
 
+#include <linux/sizes.h>
+
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
@@ -12,9 +14,20 @@
 #include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_gt.h"
+#include "xe_gt_printk.h"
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



