Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435412;
	b=EoMuCQHki0dvfRDc4ydqc/a0DwOYALsQ33uY1qxvivLE7fPySNbfdjoq3c9D0SPLcAMm
	 WIbPD3GLhWPEcc005xZSmAHjQxaOl6BFfGpOlADTQdngI/B1g9Yh8gi1SL/AUemrOj217
	 RYejusS5N5d5oIeFFuVbzahikJIbFGcReo+jUE7suskm1dTvAGit0uyB1wwsl3sUPU7+W
	 oJr0l8GM+x8DbsSMUDrqL8Qd8H85ek+zcRI4sHXjhiwuk3IRiTxTnVhLc7kS0zjDTHmtZ
	 QjgQhtiluxQCG/qZKwNhVmJa7XwFvA6BK22vlxtrShtIwx5NgyL5riKl83BgnkJ6zLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4cy0oQDFzXOujixyumzenwVqmGXtkJMFv3aGwXB2hjg=;
	b=gGr5fvFaB0Oidt00szHK2ujabOp0D28GxYY+levfxueQgfnkWzpX3IcfWt0QSZs4PGZj
	 GZ7EOTz9t5vgCuZwdq/p+OISZoKV0aZmiKLrn8P4MMCKo/w0CC1YBoxZHLH7KjaidY5wu
	 rpvHYDZpBcDbNgxm/wq69mCex38hT+dJG5KlB2YGlJKbFwUjmO0BuyPqKeqXX8ArG1Ujx
	 Jtdxh46Fziwbcd2BUgvThy6+OmN2uff6pdN+YNKBnEWyFqHV51ySA/8QoIaLVTY8NBRIU
	 5q22ClAoQs5RvUZy8QBQRJM1WwD8VBfj1o0mCvGvcYjJRECr1XLk0DoP+i51cmTIW3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=daAftFVZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F164606A31D;
	Wed, 16 Dec 2026 15:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=daAftFVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EADEB1F00936;
	Wed, 16 Dec 2026 15:36:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435412;
	bh=4cy0oQDFzXOujixyumzenwVqmGXtkJMFv3aGwXB2hjg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=daAftFVZIbhY7TlQCj+pfCPIFWjWAsOHCRmyp2f3phFH9HVm6G5U8n1IaKBzaxl7T
	 cIwm0nYiqFmg5siQ6idLPO7xY7mMQeG6qye7k+6oiVb/7QgIrlTgJcd/62+yvbnTXk
	 eJVbwZXfzgqvwkRZa27+oEx2nRHhM2Mgbjio5rOY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 7.3 0690/1124] drm/xe/sa: allow callers to specify interruptible suballocator waits
Date: Wed, 16 Dec 2026 15:47:11 +0100
Message-ID: <20261216145400.032973352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Matthew Auld <matthew.auld@intel.com>

commit e825028ae19d6cf6af47ee2105c6a7611fc68bf9 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_bb.c           |    4 ++--
 drivers/gpu/drm/xe/xe_bb.h           |    9 ++++++++-
 drivers/gpu/drm/xe/xe_guc_buf.c      |    4 ++--
 drivers/gpu/drm/xe/xe_page_reclaim.c |    2 +-
 drivers/gpu/drm/xe/xe_sa.c           |    6 ++++--
 drivers/gpu/drm/xe/xe_sa.h           |    9 ++++++---
 6 files changed, 23 insertions(+), 11 deletions(-)

--- a/drivers/gpu/drm/xe/xe_bb.c
+++ b/drivers/gpu/drm/xe/xe_bb.c
@@ -28,7 +28,7 @@ static int bb_prefetch(struct xe_gt *gt)
 		return SZ_512;
 }
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm)
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr)
 {
 	struct xe_tile *tile = gt_to_tile(gt);
 	struct xe_bb *bb = kmalloc_obj(*bb);
@@ -44,7 +44,7 @@ struct xe_bb *xe_bb_new(struct xe_gt *gt
 	 * requirements.
 	 */
 	bb->bo = xe_sa_bo_new(!usm ? tile->mem.kernel_bb_pool : gt->usm.bb_pool,
-			      4 * (dwords + 1) + bb_prefetch(gt));
+			      4 * (dwords + 1) + bb_prefetch(gt), intr);
 	if (IS_ERR(bb->bo)) {
 		err = PTR_ERR(bb->bo);
 		goto err;
--- a/drivers/gpu/drm/xe/xe_bb.h
+++ b/drivers/gpu/drm/xe/xe_bb.h
@@ -6,6 +6,8 @@
 #ifndef _XE_BB_H_
 #define _XE_BB_H_
 
+#include <linux/types.h>
+
 #include "xe_bb_types.h"
 
 struct dma_fence;
@@ -15,7 +17,12 @@ struct xe_exec_queue;
 struct xe_sa_manager;
 struct xe_sched_job;
 
-struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm);
+struct xe_bb *__xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm, bool intr);
+
+static inline struct xe_bb *xe_bb_new(struct xe_gt *gt, u32 dwords, bool usm)
+{
+	return __xe_bb_new(gt, dwords, usm, false);
+}
 struct xe_bb *xe_bb_alloc(struct xe_gt *gt);
 int xe_bb_init(struct xe_bb *bb, struct xe_sa_manager *bb_pool, u32 dwords);
 struct xe_sched_job *xe_bb_create_job(struct xe_exec_queue *q,
--- a/drivers/gpu/drm/xe/xe_guc_buf.c
+++ b/drivers/gpu/drm/xe/xe_guc_buf.c
@@ -95,7 +95,7 @@ struct xe_guc_buf xe_guc_buf_reserve(str
 	struct drm_suballoc *sa;
 
 	if (cache->sam)
-		sa = __xe_sa_bo_new(cache->sam, dwords * sizeof(u32), GFP_ATOMIC);
+		sa = __xe_sa_bo_new(cache->sam, dwords * sizeof(u32), GFP_ATOMIC, false);
 	else
 		sa = ERR_PTR(-EOPNOTSUPP);
 
@@ -117,7 +117,7 @@ struct xe_guc_buf xe_guc_buf_from_data(s
 {
 	struct drm_suballoc *sa;
 
-	sa = __xe_sa_bo_new(cache->sam, size, GFP_ATOMIC);
+	sa = __xe_sa_bo_new(cache->sam, size, GFP_ATOMIC, false);
 	if (!IS_ERR(sa))
 		memcpy(xe_sa_bo_cpu_addr(sa), data, size);
 
--- a/drivers/gpu/drm/xe/xe_page_reclaim.c
+++ b/drivers/gpu/drm/xe/xe_page_reclaim.c
@@ -76,7 +76,7 @@ struct drm_suballoc *xe_page_reclaim_cre
 
 	/* Maximum size of PRL is 1 4K-page */
 	prl_sa = __xe_sa_bo_new(tile->mem.reclaim_pool,
-				prl_size, GFP_ATOMIC);
+				prl_size, GFP_ATOMIC, false);
 	if (IS_ERR(prl_sa))
 		return prl_sa;
 
--- a/drivers/gpu/drm/xe/xe_sa.c
+++ b/drivers/gpu/drm/xe/xe_sa.c
@@ -164,12 +164,14 @@ void xe_sa_bo_sync_shadow(struct drm_sub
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
@@ -178,7 +180,7 @@ struct drm_suballoc *__xe_sa_bo_new(stru
 	if (size > sa_manager->base.size)
 		return ERR_PTR(-ENOBUFS);
 
-	return drm_suballoc_new(&sa_manager->base, size, gfp, true, 0);
+	return drm_suballoc_new(&sa_manager->base, size, gfp, intr, 0);
 }
 
 /**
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
 
 struct drm_suballoc *xe_sa_bo_alloc(gfp_t gfp);


