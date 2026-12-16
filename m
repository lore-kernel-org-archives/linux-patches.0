Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438975;
	b=MvZhD1nnr4ledWAL4wJe/RoHqBlGtszH1XIsR4IwLpFKgVa0opI9gF211yZuv20yT3dr
	 o2gv2ojBUjYm3p5xaaffTfDzIvYCKLEH6DrLDiyT4MjPwTco5dm+KFMjPetEDFO3O+bBW
	 OFGOsebYknRw64zX7szjAWuo27haa5BDMp0YjMj2TDFFsn2ozAqefe1RMiT8FPhNMy2dj
	 MTigHUZer0eqcByv//6FtIRAh+1XydHpD75pYdBVn/eUwzrQbDRkEUSrXsMZaJJZxyc2O
	 h5O8QlSDV0mv/NceYPVJYZdv0YnxTXom/6STTGeWSHOfLdD5UYvU1R1apHr3OI5K4QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438975;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ENhrD3yCCCgDNJmnx6vZQTxhbgzToIA4UeBrsMIP0es=;
	b=XkX7mtrAKH1/0XLU8WxvZ0huN/LTq+AV7FfKtiaFcOAc2NXDAMeKNjdswD7u3mXfvsmn
	 KUjceo49qu+lpXNa40gSNlQ/CXYNkNpCrjhWuHi+xiMK6STS+/DEph4B/wd7b8QY6RSJ5
	 nvBX4iFrlsRIRPy74ws3NAaAHbRpTzDYvexIliL4XZSZbX88gPA1hUxSNrPwqtsvu0nTW
	 5UIFnI2goMG3AFYD5I2r7bDvVIC0fR2e4T47ZWA5qJnGH7Ey7hhR9FTuBXyBI+cN7JD0R
	 4X93ymC4uFVbytjnKDbNtj1kI8UqD7j86bD+fChmuBcsRXXyY0fA5OmCT6H+sd426WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2wHLsGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F13C8606A321;
	Wed, 16 Dec 2026 16:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2wHLsGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EACD1F00936;
	Wed, 16 Dec 2026 16:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438974;
	bh=ENhrD3yCCCgDNJmnx6vZQTxhbgzToIA4UeBrsMIP0es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w2wHLsGEtv/JdOXM01o6sOL243Hy+7W4w8zmK78ZpuSVjbpwZucVQLnyK+D+4Iwbd
	 AoHnYUZXAf+U/i2lfUzKezTFf3GMcWb29c4f8Eo6d1WVW/uSe1BpPWQ+9acVlM6PsO
	 XTp/zzAMm2KLdiYQ3Mzc8+hq7YB9ELSpA1jXyfac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 533/986] drm/xe/guc: Sanity check GuC-reported hwconfig table size
Date: Wed, 16 Dec 2026 15:46:32 +0100
Message-ID: <20261216145341.742921855@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
[ sashal: Kept xe_device.h and xe_gt.h instead of their upstream _types.h equivalents. ]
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



