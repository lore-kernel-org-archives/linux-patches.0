Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383001;
	b=GSecDbszg9QCPYNpFB4sOJnp4AbH/N9YzbzrjETEZdbDW8Abwi7i3wRUpW97CqJ1vrYv
	 2zFGmfOySS2woTzXxyRJ29QCoozYEfuphrApLZ0h0EiBg6u8EcTQDAEM+TsEj67ewiiqZ
	 e6uwFA18THCv0n26t8oh1w6FqYOEWBM7eDMlEZnGZzsmM7MKRUZKOrd019/RdJPQqQE+A
	 V4F6+mNc2C2cPVzv1gKln5pP1Ppw2K3aafgLJCOdTdWzB1IeFXpx/RXZR3y5LO+o/Cc06
	 VK5BZDglWl47OChBLhOJFnnnu6Ygj6GgAAe5XlYb/5vhDBpVQyVYefKn1lIUAmIwnRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6OAU9CswbQiW55Rs+23kuvlb+PMf5iN9QdboNuSs91k=;
	b=jba9wPwi7/A7sMXzoDcIL0KLxmqr4LVAdD5ahlTlFwPyTfKTvanY+6ylcSGOHvdjBFNz
	 9l352AxYV5zoVS29o4BGX0tTfCj/B7Al+AqUgVuRwC7xHmt2t6xpniUIQK2kPSkkS0s1s
	 MA3pc9XB5nJ5CXtIdPpgjojlPHb5hDFVKVI5Dxq68o4IIELRh0B4VlQAtLmnkpzHsoNN/
	 Golms0cDcZ48NaRRlhXLyEngescKcDCzUoA/fqS9RVQuNC9hGxNqWTQHZ29zH7LVtX6Jk
	 yT6RDRqGsUvC+GtvCh0c7begCt/zwBRn1rjytGARx9EGX6gaXC+CrkQf/28zwTQtZAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EhXNJrkQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A11606A322;
	Fri,  4 Dec 2026 11:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EhXNJrkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511FD1F000C2;
	Fri,  4 Dec 2026 11:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383001;
	bh=6OAU9CswbQiW55Rs+23kuvlb+PMf5iN9QdboNuSs91k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EhXNJrkQXqxwX/mLviU2IA8R82FpWvL2Axw7KUV5M2X5ZkxQP+BzykJyYjD7o//qa
	 sfGT2CozUD4a2VbisvnxEzI7um1t6Od1sPrKPMePaWo+r184MpOeYewrW45s8/sZPA
	 gF5O7ONnb3UgTgys+doOSR2hxLJ3rjbST7bc+f4Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	intel-xe@lists.freedesktop.org,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 686/703] drm/xe/dma-buf: Validate BOs on export to charge the exporter
Date: Fri,  4 Dec 2026 19:09:45 +0900
Message-ID: <20261204100646.078784411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Thomas Hellström <thomas.hellstrom@linux.intel.com>

[ Upstream commit 22e05ee854e1bdacebcfa36ecd3f33ec80cf897a ]

xe_gem_prime_export() calls ttm_bo_setup_export() to make sure the
exporter is charged for the memory backing an exported BO. However,
that only populates a TTM_PL_SYSTEM tt. A BO that has been evicted, or
that has deferred backing, will instead get its memory allocated when
the importer maps it. For p2p imports this happens through
xe_bo_validate() in xe_dma_buf_map(), so the importer, not the
exporter, is charged for the allocation.

Call xe_bo_validate() at export time instead, so that the BO is moved
into its preferred placement and the exporter is charged.

Do the purgeable checks and the validation in the same
xe_validation_guard() transaction, to avoid locking the BO twice.

The commit message and code was drafted using LLM.

Link: https://patchwork.freedesktop.org/patch/747480/?series=172524&rev=1
Fixes: 91494dee1091 ("xe: populate buffers before exporting them.")
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org
Cc: stable@vger.kernel.org # v6.18+
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261111100929.2228-1-thomas.hellstrom@linux.intel.com
Signed-off-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
(cherry picked from commit 451162b9f6570d19da1c5944aa0a0e3e8f17773d)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Replaced ttm_bo_setup_export() with an xe_bo_validate() call under xe_validation_guard, omitting the purgeable-BO checks and willneed get/put that this tree lacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_dma_buf.c |   30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -203,20 +203,32 @@ static const struct dma_buf_ops xe_dmabu
 struct dma_buf *xe_gem_prime_export(struct drm_gem_object *obj, int flags)
 {
 	struct xe_bo *bo = gem_to_xe_bo(obj);
+	struct xe_validation_ctx ctx;
+	struct drm_exec exec;
 	struct dma_buf *buf;
-	struct ttm_operation_ctx ctx = {
-		.interruptible = true,
-		.no_wait_gpu = true,
-		/* We opt to avoid OOM on system pages allocations */
-		.gfp_retry_mayfail = true,
-		.allow_res_evict = false,
-	};
-	int ret;
+	int ret = 0;
 
 	if (bo->vm)
 		return ERR_PTR(-EPERM);
 
-	ret = ttm_bo_setup_export(&bo->ttm, &ctx);
+	xe_validation_guard(&ctx, &xe_bo_device(bo)->val, &exec,
+			    (struct xe_val_flags) {.interruptible = true}, ret) {
+		ret = drm_exec_lock_obj(&exec, &bo->ttm.base);
+		drm_exec_retry_on_contention(&exec);
+		if (ret)
+			break;
+
+		/*
+		 * Make sure the BO is backed in its preferred placement so that
+		 * the exporter, rather than the importer, is charged for the
+		 * memory allocation.
+		 */
+		ret = xe_bo_validate(bo, NULL, false, &exec);
+		drm_exec_retry_on_contention(&exec);
+		xe_validation_retry_on_oom(&ctx, &ret);
+		if (ret)
+			break;
+	}
 	if (ret)
 		return ERR_PTR(ret);
 


