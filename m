Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438963;
	b=PFRQx+b/ugdrub8tdfWeI7+TbyLV7ZRPe1thl3NTj7TXIFsOc1lDbx8Wd9Dow6ZFfdDS
	 nmHa9v4KFGUTJbZNmkjqLQJc77QEuAfBkENcesikvkKspfAijqgIah19CTz/4r3ntUVCa
	 f1E+7+lnKTxSrycxuv90H6X4IdLKIr1mf1Og0EEujsq7Vgw6NwHDpyIl1917OKpT3aH/q
	 zOTa460P0JefLPKfOW9TnO26jxQBTY1lLmwP/N6UQhutU5z6SmORKVqzwYAon6udhEnEU
	 w7decWzK11001+wSx/YOssEFOyDIV3x2mhWsSCQiqj5rUDXHnsUh6uaIkeuZ5b2XWMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iCtIlXR4Lb9QvzMQIafY8xmmokMtyV+VRElmstFTRyc=;
	b=ZsrSFj4kxubDR3+FpihI8IJ07VxPdnoa8OQGpUY1z8lIV4Q9Io3qisna8CnW0h6HzlgE
	 7yRv2KWkXewcoR0gRO921LYokox6w9FI8rXTjkSZ4DsZ5gV6R/2MJNBGBBsRE02yR7GlM
	 ZhzvHLJbYiqwTiVBo0lJc/3Jt6E8csZZbikdYP2Wv/lJifSKnoecEGdFS5J8EBmLqtkgu
	 RUCfryse3qsh2sFRglPYAeznJjuCEdy4LwgykyCjhOjWANfQpx8jBNo5DyxRjGqHY5fo8
	 PObLkwFPkGlYytxcQYBgb6VqXhXqlCCIAKHKVv5SXmXAO6iKI7Quk4KEYSWS82etvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvcNi7Fh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A314F606A320;
	Wed, 16 Dec 2026 16:36:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvcNi7Fh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3B91F00936;
	Wed, 16 Dec 2026 16:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438963;
	bh=iCtIlXR4Lb9QvzMQIafY8xmmokMtyV+VRElmstFTRyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kvcNi7FhXnZS0B1O1a/toLae7/l+mmSnZnr6qlZpycbewBnsQl5PJTE8dPED3YbMP
	 hz3AVJKdifqK9d8tc4nvQUZ9N6sYtvy8itE0YYP2oDB8CgmYa+eSFKWmmngLfAPUmO
	 47sGleP5GZGlS593VzjmCAw9UG1oU/y60EVLqbEQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 530/986] drm/xe/hwmon: Improve mailbox power limit init and visibility
Date: Wed, 16 Dec 2026 15:46:29 +0100
Message-ID: <20261216145341.674747598@linuxfoundation.org>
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

From: Karthik Poosa <karthik.poosa@intel.com>

[ Upstream commit 6126421f7b2484144276e83c6246e5ee9f65f961 ]

On platforms with mailbox power limits, a failed boot-time power limit
read causes two issues:

- The power, energy and time shifts are only set if all reads succeed.
  Otherwise they stay 0, while the other reads still fill pl1_on_boot[]
  and pl2_on_boot[], so power values are reported 8x too high. Since
  mailbox units are fixed, set them before the reads.

- Writes to power_max and power_cap are clamped to the boot limits, but
  visibility comes from a separate pcode read. A channel whose boot read
  failed (limit 0) can still be visible, and any write sets a 0 limit.
  Base visibility on the boot limits instead.

Fixes: 7596d839f622 ("drm/xe/hwmon: Add support to manage power limits though mailbox")
Fixes: c713b9a23c73 ("drm/xe/hwmon: Add support to manage PL2 though mailbox")
Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Link: https://patch.msgid.link/20261126055530.1629019-2-karthik.poosa@intel.com
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
(cherry picked from commit 78dae1efb53e95c0187f2434cd5de66938450f96)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 6e7501e5198bd..dac2598bda3e1 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -696,7 +696,8 @@ static umode_t xe_hwmon_attributes_visible(struct kobject *kobj,
 	xe_pm_runtime_get(hwmon->xe);
 
 	if (hwmon->xe->info.has_mbx_power_limits) {
-		xe_hwmon_pcode_read_power_limit(hwmon, power_attr, channel, &uval);
+		uval = power_attr == PL1_HWMON_ATTR ? hwmon->pl1_on_boot[channel] :
+						      hwmon->pl2_on_boot[channel];
 	} else if (power_attr != PL2_HWMON_ATTR) {
 		rapl_limit = xe_hwmon_get_reg(hwmon, REG_PKG_RAPL_LIMIT, channel);
 		if (xe_reg_is_valid(rapl_limit))
@@ -867,7 +868,8 @@ xe_hwmon_power_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	case hwmon_power_max:
 	case hwmon_power_cap:
 		if (hwmon->xe->info.has_mbx_power_limits) {
-			xe_hwmon_pcode_read_power_limit(hwmon, attr, channel, &uval);
+			uval = attr == hwmon_power_max ? hwmon->pl1_on_boot[channel] :
+						   hwmon->pl2_on_boot[channel];
 		} else if (attr != PL2_HWMON_ATTR) {
 			reg = xe_hwmon_get_reg(hwmon, REG_PKG_RAPL_LIMIT, channel);
 			if (xe_reg_is_valid(reg))
@@ -898,7 +900,8 @@ xe_hwmon_power_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 		break;
 	case hwmon_power_label:
 		if (hwmon->xe->info.has_mbx_power_limits) {
-			xe_hwmon_pcode_read_power_limit(hwmon, attr, channel, &uval);
+			uval = (hwmon->pl1_on_boot[channel] | hwmon->pl2_on_boot[channel]) &
+			       PWR_LIM_EN;
 		} else {
 			reg = xe_hwmon_get_reg(hwmon, REG_PKG_POWER_SKU, channel);
 			if (xe_reg_is_valid(reg))
@@ -1273,6 +1276,10 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
 	struct xe_reg pkg_power_sku_unit;
 
 	if (hwmon->xe->info.has_mbx_power_limits) {
+		/* Mailbox units are fixed; set them even if the limit reads below fail. */
+		hwmon->scl_shift_power = PWR_UNIT;
+		hwmon->scl_shift_energy = ENERGY_UNIT;
+		hwmon->scl_shift_time = TIME_UNIT;
 		/* Check if GPU firmware support mailbox power limits commands. */
 		if (xe_hwmon_pcode_read_power_limit(hwmon, PL1_HWMON_ATTR, CHANNEL_CARD,
 						    &hwmon->pl1_on_boot[CHANNEL_CARD]) |
@@ -1289,9 +1296,6 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
 			/* Write default limits to read from pcode from now on. */
 			if (xe_hwmon_pcode_set_default_power_limits(hwmon))
 				drm_warn(&hwmon->xe->drm, "Failed to set default power limits\n");
-			hwmon->scl_shift_power = PWR_UNIT;
-			hwmon->scl_shift_energy = ENERGY_UNIT;
-			hwmon->scl_shift_time = TIME_UNIT;
 		}
 	} else {
 		drm_info(&hwmon->xe->drm, "Using register for power limits\n");
-- 
2.53.0



