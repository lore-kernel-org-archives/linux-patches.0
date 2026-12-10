Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911160;
	b=zmfP9Ts+/9Tr2Cpp5wMPkRp6XdxQeCBtbEVW5KR0qiw1ZyI66a+fqYJx802E5wbDVM3b
	 ru6HHkAXq9ZKvEigF30eVtm9piUjPlpJnKd76dCCe2Mj16zFEyymlJ3LSJRiH+wlm7HjJ
	 ZoqpiSUPswDrR3S0hAyNJXzq5YiZCocNjFvzfND8YJExa/7ygs02KRhaRfU+xBKNSiQ46
	 xr7CI16tnH4w4m8Ji9KF8W3MOhxPKyv9WVAJocDCOOCSsq121U1K/j0xzJmhfx9gVVOdI
	 BMZ1hMfxz9BqTVXUJuOrJ49NzebmcfnBMl6EqvmWQdm+yv+IoNwk23nXHuJOU3ckRKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911160;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=av/4JGGYX4UV047qft5m+4bhZLJyU8d8qxOBt80KMdY=;
	b=Oh4t5xaZuxwvViJ5OOi4Dn07Op1n+2xBVVAn/9BUMNyrRURRvpTGOQUWR2w5LszEz9ci
	 /HWLasBnx6vhLxNxUII2MIh5WSHUinbk+KdhPIDvaTEGJ8XQIodSmvdqfh2yg8b5OIc9E
	 XIzIEvlhbSHpkuImUvGsF26o4qBlA68xE0+YCpGfD0LgtNKmWvhe5GG0pcC9cjDyMHaur
	 Gh6kt8AmLKxmJV+uWyg93hzA7JUtZRrp4sqIlwHyoSXzWYM7CV6tPuf5Bd0UzEDVF6yNl
	 mTPbTdw4fzn9sKD4zkG+yUvr+g55HzjVRgxUpx9CREXreoQbQhoyzaPwyXCEPaEemqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKMITkT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D782606A31A;
	Thu, 10 Dec 2026 13:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKMITkT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE6581F0092B;
	Thu, 10 Dec 2026 13:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911160;
	bh=av/4JGGYX4UV047qft5m+4bhZLJyU8d8qxOBt80KMdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKMITkT7saya00+V1RAsVMuVF+8RqxnjQh/wjvw3upbSTviL2ADKPmxA8jfkhX7ib
	 ZRKuo8Bi0s2THrF9zr1GTlwr5GvsD72LNcJ4X1ob86qfVacKWNBmUGl9kF7d82doOT
	 pYjmSFgs+rWmxw1TO0NkBMfHMRfvSwA45s1BGCss=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karthik Poosa <karthik.poosa@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 330/509] drm/xe/hwmon: Improve mailbox power limit init and visibility
Date: Thu, 10 Dec 2026 14:37:57 +0100
Message-ID: <20261210134032.098810547@linuxfoundation.org>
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
index 1997fd6be1746..e4b400334d123 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -752,7 +752,8 @@ static umode_t xe_hwmon_attributes_visible(struct kobject *kobj,
 	struct xe_mmio *mmio = xe_root_tile_mmio(hwmon->xe);
 
 	if (hwmon->xe->info.has_mbx_power_limits) {
-		xe_hwmon_pcode_read_power_limit(hwmon, power_attr, channel, &uval);
+		uval = power_attr == PL1_HWMON_ATTR ? hwmon->pl1_on_boot[channel] :
+						      hwmon->pl2_on_boot[channel];
 	} else if (power_attr != PL2_HWMON_ATTR) {
 		rapl_limit = xe_hwmon_get_reg(hwmon, REG_PKG_RAPL_LIMIT, channel);
 		if (xe_reg_is_valid(rapl_limit))
@@ -1180,7 +1181,8 @@ xe_hwmon_power_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 	case hwmon_power_max:
 	case hwmon_power_cap:
 		if (hwmon->xe->info.has_mbx_power_limits) {
-			xe_hwmon_pcode_read_power_limit(hwmon, attr, channel, &uval);
+			uval = attr == hwmon_power_max ? hwmon->pl1_on_boot[channel] :
+						   hwmon->pl2_on_boot[channel];
 		} else if (attr != PL2_HWMON_ATTR) {
 			reg = xe_hwmon_get_reg(hwmon, REG_PKG_RAPL_LIMIT, channel);
 			if (xe_reg_is_valid(reg))
@@ -1211,7 +1213,8 @@ xe_hwmon_power_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
 		break;
 	case hwmon_power_label:
 		if (hwmon->xe->info.has_mbx_power_limits) {
-			xe_hwmon_pcode_read_power_limit(hwmon, attr, channel, &uval);
+			uval = (hwmon->pl1_on_boot[channel] | hwmon->pl2_on_boot[channel]) &
+			       PWR_LIM_EN;
 		} else {
 			reg = xe_hwmon_get_reg(hwmon, REG_PKG_POWER_SKU, channel);
 			if (xe_reg_is_valid(reg))
@@ -1570,6 +1573,10 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
 	struct xe_reg pkg_power_sku_unit;
 
 	if (hwmon->xe->info.has_mbx_power_limits) {
+		/* Mailbox units are fixed; set them even if the limit reads below fail. */
+		hwmon->scl_shift_power = PWR_UNIT;
+		hwmon->scl_shift_energy = ENERGY_UNIT;
+		hwmon->scl_shift_time = TIME_UNIT;
 		/* Check if GPU firmware support mailbox power limits commands. */
 		if (xe_hwmon_pcode_read_power_limit(hwmon, PL1_HWMON_ATTR, CHANNEL_CARD,
 						    &hwmon->pl1_on_boot[CHANNEL_CARD]) |
@@ -1586,9 +1593,6 @@ xe_hwmon_get_preregistration_info(struct xe_hwmon *hwmon)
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



