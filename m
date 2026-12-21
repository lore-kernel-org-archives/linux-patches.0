Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869825;
	b=xvEySm9LE08V+irD82sciYQwD9CA7zFgIwVRRxOc/9MxVGnuqoJotEYzsLC/Pq5r3/as
	 Go4P7TVOsMhdn2jeg+ipfWgBnIFpUJ+sTjtYFJPml6OQHZBt/Vr3bQJ7ksqBuLEEBMGqN
	 we+n7K7lyzSFMa6zZS1SL47KAv5dUZ61RNzsggZQ+eWumKdPM05tSvSDwxKxgumDZVXkq
	 9JS+XgjYaqR21/aA0xVIgu12JEC+qCEybOfULsFyfhRyLRb5tU0dEsCh/s7JgL82X6cDl
	 d4QxT1ImIf0meYsKemZylS6xvNTgALTKd0Ko96cy8Bt4auQfbSipV/wmI1xgnPuW9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ez8EF0RdMwBdT32d0DTLAFpzzJhgnu+DpkV4xd+LTMM=;
	b=sNjpmF3Ntrc7YZ+hSfnBh0Rvvt1CC7TlIBXsl5xgdosuYcz9a8I5LrExW4FAsBe5nX1W
	 YqFrtyAbFsTV+rHN3d9Hc7nGNf46VRRgup+d0kAVQb6umk7XKBNaOy3QGHxFTRYINHMAz
	 WHvRl84BtKbGqMd9oZrttDkuvlytOUzIOBy1Ew2w80QI+3+3/jkYsfFROoaXM+fvVMbsq
	 YKVVTd56I6y08jShVNQW3oen4cVYex3lsUbouFRQrs6P7XRXbtoju7gDocvCGOs8fHctq
	 QyHuIPEspmT17g8BJpdKCa7GWx/9+BvIVgwttd+Wtmj/kaU93xjWR83zdQmrlgKriwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILy3t2GO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAFB606A33D;
	Mon, 21 Dec 2026 16:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILy3t2GO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB811F000D9;
	Mon, 21 Dec 2026 16:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869825;
	bh=Ez8EF0RdMwBdT32d0DTLAFpzzJhgnu+DpkV4xd+LTMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ILy3t2GOIK6hzTU4HliPBPdZdRmWazXxbo0nGLW81ZuzBoXIMupl316qhWVPG/+lo
	 LLQHMyPRSD+5DStV5UjhW7uObjHyms797XfZi5nE1BFefaMfE1zv4L8ryjgEZpl7y1
	 i3hp42grRVIjjnnfKIoxp5lHp1ijhpvjTHqtgvF8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 6.18 174/336] drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
Date: Mon, 21 Dec 2026 16:51:55 +0100
Message-ID: <20261221155107.379868771@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

commit 4ef04e585c18eaa60627c5885c346027e0b8ec08 upstream.

When BAR2 is disabled during FBSR resume (while restoring BAR2 page
tables through the BAR0 PRAMIN window), r535_bar_flush() falls back to
g84_bar_flush(), which polls 0x070000 (NV_PFLUSH). That register does not
exist on Hopper+. OpenRM instead flushes FB writes via the
NV_XAL_EP_UFLUSH_FB_FLUSH (0x10f800 / 0x10f804) registers.

Store the hardware flush callback on struct nvkm_bar_func for r535 BAR
instances, add gh100_bar_flush() and gh100_bar_new() using the XAL_EP
UFLUSH registers, and wire GH100, GB10x, and GB20x to gh100_bar_new().

Fixes: 53dac0623853 ("drm/nouveau/gsp: add support for 570.144")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Link: https://lore.kernel.org/r/20261215193227.60877-3-mohamedahmedegypt2001@gmail.com
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h |    9 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h              |    2 
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c              |   16 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c                |   64 ++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h                 |    1 
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c          |    8 -
 7 files changed, 90 insertions(+), 11 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

--- a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
+++ b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
@@ -5,6 +5,15 @@
 #ifndef __gh100_pri_nv_xal_ep_h__
 #define __gh100_pri_nv_xal_ep_h__
 
+#define NV_XAL_EP_UFLUSH_FB_FLUSH                                              0x0010f800
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN                                              30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED                                    0x0010f804
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_TOKEN                                    30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS                                  31:31
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_IDLE                               0x0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_BUSY                               0x1
+#define NV_XAL_EP_MEMOP_MAX_OUTSTANDING                                               140
+
 #define NV_XAL_EP_BAR0_WINDOW_BASE_SHIFT                                         0x000010
 #define NV_XAL_EP_BAR0_WINDOW_BASE                                                   21:0
 #define NV_XAL_EP_BAR0_WINDOW                                                  0x0010fd40
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
@@ -34,4 +34,6 @@ int gk20a_bar_new(struct nvkm_device *,
 int gm107_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gm20b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int tu102_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
+int gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type,
+		  int inst, struct nvkm_bar **pbar);
 #endif
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2685,7 +2685,7 @@ nv177_chipset = {
 static const struct nvkm_device_chip
 nv180_chipset = {
 	.name = "GH100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fault    = { 0x00000001, tu102_fault_new },
 	.fb       = { 0x00000001, gh100_fb_new },
 	.fsp      = { 0x00000001, gh100_fsp_new },
@@ -2806,7 +2806,7 @@ nv197_chipset = {
 static const struct nvkm_device_chip
 nv1a0_chipset = {
 	.name = "GB100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2821,7 +2821,7 @@ nv1a0_chipset = {
 static const struct nvkm_device_chip
 nv1a2_chipset = {
 	.name = "GB102",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2836,7 +2836,7 @@ nv1a2_chipset = {
 static const struct nvkm_device_chip
 nv1b2_chipset = {
 	.name = "GB202",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2852,7 +2852,7 @@ nv1b2_chipset = {
 static const struct nvkm_device_chip
 nv1b3_chipset = {
 	.name = "GB203",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2868,7 +2868,7 @@ nv1b3_chipset = {
 static const struct nvkm_device_chip
 nv1b5_chipset = {
 	.name = "GB205",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2884,7 +2884,7 @@ nv1b5_chipset = {
 static const struct nvkm_device_chip
 nv1b6_chipset = {
 	.name = "GB206",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2900,7 +2900,7 @@ nv1b6_chipset = {
 static const struct nvkm_device_chip
 nv1b7_chipset = {
 	.name = "GB207",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
@@ -7,3 +7,4 @@ nvkm-y += nvkm/subdev/bar/gk20a.o
 nvkm-y += nvkm/subdev/bar/gm107.o
 nvkm-y += nvkm/subdev/bar/gm20b.o
 nvkm-y += nvkm/subdev/bar/tu102.o
+nvkm-y += nvkm/subdev/bar/gh100.o
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
@@ -0,0 +1,64 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Valve Corp.
+ */
+#include "gf100.h"
+
+#include <nvhw/drf.h>
+#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
+#include <subdev/gsp.h>
+#include <subdev/timer.h>
+
+static bool
+check_completed_token(struct nvkm_device *device, u32 start_token)
+{
+	u32 v = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
+	u32 completed_token;
+
+	completed_token = NVVAL_GET(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, TOKEN);
+
+	/* Token advanced past ours - our flush is done regardless of BUSY. */
+	if (((start_token - completed_token) &
+	     DRF_MASK(NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN)) >
+	    NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
+		return true;
+
+	if (NVDEF_TEST(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, STATUS, ==, BUSY))
+		return false;
+
+	return true;
+}
+
+static void
+gh100_bar_flush(struct nvkm_bar *bar)
+{
+	struct nvkm_device *device = bar->subdev.device;
+	u32 start_token;
+
+	start_token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH);
+	start_token = NVVAL_GET(start_token, NV_XAL_EP_UFLUSH, FB_FLUSH, TOKEN);
+
+	nvkm_msec(device, 2000,
+		if (check_completed_token(device, start_token))
+			break;
+	);
+}
+
+static const struct nvkm_bar_func
+gh100_bar = {
+	.dtor = gf100_bar_dtor,
+	.oneinit = gf100_bar_oneinit,
+	.bar1.vmm = gf100_bar_bar1_vmm,
+	.bar2.vmm = gf100_bar_bar2_vmm,
+	.flush = gh100_bar_flush,
+};
+
+int
+gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_bar **pbar)
+{
+	if (!nvkm_gsp_rm(device->gsp))
+		return -ENODEV;
+
+	return r535_bar_new_(&gh100_bar, device, type, inst, pbar);
+}
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
@@ -23,6 +23,7 @@ struct nvkm_bar_func {
 	} bar1, bar2;
 
 	void (*flush)(struct nvkm_bar *);
+	void (*hw_flush)(struct nvkm_bar *bar);
 };
 
 void nv50_bar_bar1_fini(struct nvkm_bar *);
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -33,11 +33,12 @@
 static void
 r535_bar_flush(struct nvkm_bar *bar)
 {
-	/* Use NV_PFLUSH in resume path - needed on R570 to flush writes before
-	 * BAR2 page tables have been restored.
+	/* Use the hardware PRI flush in resume path - needed on R570 to flush
+	 * writes before BAR2 page tables have been restored.
 	 */
 	if (unlikely(!bar->bar2)) {
-		g84_bar_flush(bar);
+		if (bar->func->hw_flush)
+			bar->func->hw_flush(bar);
 		return;
 	}
 
@@ -183,6 +184,7 @@ r535_bar_new_(const struct nvkm_bar_func
 	rm->bar2.wait = r535_bar_bar2_wait;
 	rm->bar2.vmm = hw->bar2.vmm;
 	rm->flush = r535_bar_flush;
+	rm->hw_flush = hw->flush;
 
 	ret = gf100_bar_new_(rm, device, type, inst, &bar);
 	if (ret) {


