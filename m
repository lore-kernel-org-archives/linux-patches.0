Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440193;
	b=s2bL12tgyYgvY4xUvzxsxrti0YfGFJaZTHerhf8eQh+Qz4p7qdx24yhBMnNZJ1EfgmGu
	 TPC3D1lX2sIz6IJvD4Q+l6bKHAlw2fEAdGSUANcQRL2JHfiRrdHvt7NKeMo3n3CpDQ8VL
	 8sYMGlEHeVl8V0Jned0QQsGkSjRJBbFy4agQFwnNrzJDfhy6NALa55BbKdMTlHhSycKCS
	 A0/i1dBpfJTb3xkhJjyr5g2mAr2jrzwviRvFzSZEZ+CrztybYRlGNcLadLwgkteAc8QZW
	 YcnKy4LX6iVunvvDzAKLw2jyHh9JX0NEPq1SUiuqqhA5P/O/vdG/MWFWwL3nqTMIPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440193;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yLa4BTSJNHN3ZbjubIXDIc9zqjoLZDHEvWmeg2OsCLg=;
	b=a648oQ4grwe9M5JhhzxvErmz2X0GgYmIHpldcG0fjwtUgnXDgxxjoDKKoZ1EsBrCtC8M
	 vHeDDmvl8Q40J3Xj4PIItwsJwwZ+8hyCTx9CI3x7yEVThE0GBajLay/KHjaVUpWA9RfYk
	 meI2M8Do95PbI3iXflvlNm734Ceo76p1hCxVUptjFKf+UZHSvB+Yiq/CJCAYCj4FTeb4Q
	 6TLVMgiUww1EKoQb1uy2Kb0asY649VGiLOZ45WLv2s3u6IcwfE815tWf+vUZ/eXnX+R/m
	 sGWmfwEGrMT2XG56S/Rwv341L+oUVNHMNE/0tK85jkDGFJj4fFQwJd9RUOGdRsSeXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9oHpCnL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29171606A6B0;
	Wed, 16 Dec 2026 16:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o9oHpCnL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5391F1F01562;
	Wed, 16 Dec 2026 16:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440192;
	bh=yLa4BTSJNHN3ZbjubIXDIc9zqjoLZDHEvWmeg2OsCLg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o9oHpCnLMpgpdtfwXjvciORwb1qwI0a/9zwsamdoNmTx7MB0ArmuydLCH00tQbqNi
	 hLb+9Ki+8Ku/2zckIXy5SLnl2Rf2Vgd5RoIp211BEcHEjAB1W3Aw/yKWDBIWIDdcGn
	 5IpjFgmYKy+RgvUm+N0yQHkn1hBoPNauuI7sC40Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 928/986] drm/xe/sa: allow callers to specify interruptible suballocator waits
Date: Wed, 16 Dec 2026 15:53:07 +0100
Message-ID: <20261216145351.225157325@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Matthew Auld <matthew.auld@intel.com>

[ Upstream commit e825028ae19d6cf6af47ee2105c6a7611fc68bf9 ]

__xe_sa_bo_new() currently hardcodes intr=true when calling
drm_suballoc_new(), making every suballocator wait interruptible even
when the caller cannot tolerate -ERESTARTSYS.

Plumb a bool intr parameter through __xe_sa_bo_new(), xe_sa_bo_new(),
and __xe_bb_new(), while defaulting xe_bb_new() to false for
kernel-internal callers.

v2:
  - Add Fixes/stable tags (Thomas)

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org # v6.12+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Link: https://patch.msgid.link/20261127-migrate-bb-optimise-v2-1-808d0d520ddb@intel.com
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
(cherry picked from commit b4f12bf43927241e8e1fa406e8322c18009f8256)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Adapted the older xe_bb_ccs_new() caller to pass true for interruptible waits. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bb.c      |    6 +++---
 drivers/gpu/drm/xe/xe_bb.h      |    8 +++++++-
 drivers/gpu/drm/xe/xe_guc_buf.c |    4 ++--
 drivers/gpu/drm/xe/xe_sa.c      |    6 ++++--
 drivers/gpu/drm/xe/xe_sa.h      |    9 ++++++---
 5 files changed, 22 insertions(+), 11 deletions(-)

--- a/drivers/gpu/drm/xe/xe_bb.c
+++ b/drivers/gpu/drm/xe/xe_bb.c
@@ -29,7 +29,7 @@ static int bb_prefetch(struct xe_gt *gt)
 		return SZ_512;
 }
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm)
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr)
 {
 	struct xe_tile *tile = gt_to_tile(gt);
 	struct xe_bb *bb = kmalloc(sizeof(*bb), GFP_KERNEL);
@@ -45,7 +45,7 @@ struct xe_bb *xe_bb_new(struct xe_gt *gt
 	 * requirements.
 	 */
 	bb->bo = xe_sa_bo_new(!usm ? tile->mem.kernel_bb_pool : gt->usm.bb_pool,
-			      4 * (dwords + 1) + bb_prefetch(gt));
+			      4 * (dwords + 1) + bb_prefetch(gt), intr);
 	if (IS_ERR(bb->bo)) {
 		err = PTR_ERR(bb->bo);
 		goto err;
@@ -79,7 +79,7 @@ struct xe_bb *xe_bb_ccs_new(struct xe_gt
 	 */
 
 	bb_pool = xe->sriov.vf.ccs.contexts[ctx_id].mem.ccs_bb_pool;
-	bb->bo = xe_sa_bo_new(bb_pool, 4 * (dwords + 1));
+	bb->bo = xe_sa_bo_new(bb_pool, 4 * (dwords + 1), true);
 
 	if (IS_ERR(bb->bo)) {
 		err = PTR_ERR(bb->bo);
--- a/drivers/gpu/drm/xe/xe_bb.h
+++ b/drivers/gpu/drm/xe/xe_bb.h
@@ -6,6 +6,8 @@
 #ifndef _XE_BB_H_
 #define _XE_BB_H_
 
+#include <linux/types.h>
+
 #include "xe_bb_types.h"
 
 struct dma_fence;
@@ -15,7 +17,11 @@ struct xe_exec_queue;
 struct xe_sched_job;
 enum xe_sriov_vf_ccs_rw_ctxs;
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm);
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr);
+
+#define xe_bb_new(gt, dwords, usm) \
+	__xe_bb_new((gt), (dwords), (usm), false)
+
 struct xe_bb *xe_bb_ccs_new(struct xe_gt *gt, u32 dwords,
 			    enum xe_sriov_vf_ccs_rw_ctxs ctx_id);
 struct xe_sched_job *xe_bb_create_job(struct xe_exec_queue *q,
--- a/drivers/gpu/drm/xe/xe_guc_buf.c
+++ b/drivers/gpu/drm/xe/xe_guc_buf.c
@@ -96,7 +96,7 @@ struct xe_guc_buf xe_guc_buf_reserve(str
 	struct drm_suballoc *sa;
 
 	if (cache->sam)
-		sa = __xe_sa_bo_new(cache->sam, dwords * sizeof(u32), GFP_ATOMIC);
+		sa = __xe_sa_bo_new(cache->sam, dwords * sizeof(u32), GFP_ATOMIC, false);
 	else
 		sa = ERR_PTR(-EOPNOTSUPP);
 
@@ -118,7 +118,7 @@ struct xe_guc_buf xe_guc_buf_from_data(s
 {
 	struct drm_suballoc *sa;
 
-	sa = __xe_sa_bo_new(cache->sam, size, GFP_ATOMIC);
+	sa = __xe_sa_bo_new(cache->sam, size, GFP_ATOMIC, false);
 	if (!IS_ERR(sa))
 		memcpy(xe_sa_bo_cpu_addr(sa), data, size);
 
--- a/drivers/gpu/drm/xe/xe_sa.c
+++ b/drivers/gpu/drm/xe/xe_sa.c
@@ -158,12 +158,14 @@ void xe_sa_bo_sync_shadow(struct drm_sub
  * @sa_manager: the &xe_sa_manager
  * @size: number of bytes we want to suballocate
  * @gfp: gfp flags used for memory allocation. Typically GFP_KERNEL.
+ * @intr: whether to wait interruptibly if space is not immediately available
  *
  * Try to make a suballocation of size @size.
  *
  * Return: a &drm_suballoc, or an ERR_PTR.
  */
-struct drm_suballoc *__xe_sa_bo_new(struct xe_sa_manager *sa_manager, u32 size, gfp_t gfp)
+struct drm_suballoc *__xe_sa_bo_new(struct xe_sa_manager *sa_manager, u32 size,
+				    gfp_t gfp, bool intr)
 {
 	/*
 	 * BB to large, return -ENOBUFS indicating user should split
@@ -172,7 +174,7 @@ struct drm_suballoc *__xe_sa_bo_new(stru
 	if (size > sa_manager->base.size)
 		return ERR_PTR(-ENOBUFS);
 
-	return drm_suballoc_new(&sa_manager->base, size, gfp, true, 0);
+	return drm_suballoc_new(&sa_manager->base, size, gfp, intr, 0);
 }
 
 void xe_sa_bo_flush_write(struct drm_suballoc *sa_bo)
--- a/drivers/gpu/drm/xe/xe_sa.h
+++ b/drivers/gpu/drm/xe/xe_sa.h
@@ -17,7 +17,8 @@ struct xe_tile;
 #define XE_SA_BO_MANAGER_FLAG_SHADOW	BIT(0)
 struct xe_sa_manager *__xe_sa_bo_manager_init(struct xe_tile *tile, u32 size,
 					      u32 guard, u32 align, u32 flags);
-struct drm_suballoc *__xe_sa_bo_new(struct xe_sa_manager *sa_manager, u32 size, gfp_t gfp);
+struct drm_suballoc *__xe_sa_bo_new(struct xe_sa_manager *sa_manager, u32 size,
+				    gfp_t gfp, bool intr);
 
 static inline struct xe_sa_manager *xe_sa_bo_manager_init(struct xe_tile *tile, u32 size, u32 align)
 {
@@ -28,14 +29,16 @@ static inline struct xe_sa_manager *xe_s
  * xe_sa_bo_new() - Make a suballocation.
  * @sa_manager: the &xe_sa_manager
  * @size: number of bytes we want to suballocate
+ * @intr: whether to wait interruptibly if space is not immediately available
  *
  * Try to make a suballocation of size @size.
  *
  * Return: a &drm_suballoc, or an ERR_PTR.
  */
-static inline struct drm_suballoc *xe_sa_bo_new(struct xe_sa_manager *sa_manager, u32 size)
+static inline struct drm_suballoc *xe_sa_bo_new(struct xe_sa_manager *sa_manager,
+						u32 size, bool intr)
 {
-	return __xe_sa_bo_new(sa_manager, size, GFP_KERNEL);
+	return __xe_sa_bo_new(sa_manager, size, GFP_KERNEL, intr);
 }
 
 void xe_sa_bo_flush_write(struct drm_suballoc *sa_bo);


