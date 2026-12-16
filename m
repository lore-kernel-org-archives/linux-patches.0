Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436545;
	b=1IBizuGHo/625zCQZ5kRBLGizVDthaFs+uhwaVV74+gcM3PbErWWwwCEMz24IwR19tBa
	 //yrQVIP6V2pPqPOSWpWaAB27KGNDH4GVc/VGIRXS0qwfqNtTQDEeD/nP3+xVCHJjzqWo
	 7nIyfQ/Hc+t7Z6T9DY2vIOmYJaVpjRlDQafznuIyVfA3QdV5y43Y2KcFSxGuzWjqq69j1
	 1cDHkOJCL6mnbYrls8vk/MZKcFaBVd2cBa1lnEcxFv0lzdd2MfWAGdn3hdkgY5YHjscqL
	 jLF10yzL5d5rUYaXRYn4hlp1WkzUyAarKvGkaJmMUaMK7vajt/K54q0G+uNi4bCT8QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436545;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vzmQgNmqGUubc8r7oPXuX7Ey7VMCDD2zMn/xvKyO2X4=;
	b=In/jZA/2n/BGCQw0QKUC2vJKRUha44r2Y2koo0VvtmVwCjzievu+CrEazjldkENaDLiV
	 qqVeo2VyGXo+JC0ySnqV6JcWZW0kpl9ldDy6y4wpWIOkOCRh8iM1wYPE6yzRA2CMwjGy3
	 RuSVAU9qkiCXZO0IeKU44K/phpOoPgTrbCdIiifPMrguA/RpR4xrbgoS1Qw3ykmv7IFWt
	 1AsESVFWH9XAJlKep1VSu9Qnslw1Y1WXszJsKkx8HPmEYW0SUoaJgg845R9OUfpAyfd8m
	 uiEjEfNV41ueSQnwnazbeesNhmz53Jjeb8OLtQjNyOiumx0vRmRBv9bB6gre14XTkgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vV0Tzcog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60A7606A31D;
	Wed, 16 Dec 2026 15:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vV0Tzcog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F671F00936;
	Wed, 16 Dec 2026 15:55:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436545;
	bh=vzmQgNmqGUubc8r7oPXuX7Ey7VMCDD2zMn/xvKyO2X4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vV0TzcogOVoAQXoU3RqotIclyjOLosPCIO9KpLzeeLT9+KWofcKPvudX5+PBzFm7C
	 tDPz2QsgohYeguC0T1y/vULpCyNRzuSgywyA2tNZB2cXx4vxQuSEKx8xZKPQCmKXfI
	 iIqRbBTJUI+yjbub1s0nldg1QWinW255eC+tHpyk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	"Li, Chong(Alan)" <Chong.Li@amd.com>,
	chong li <chongli2@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1093/1124] drm/amdgpu: switch vm->tlb_seq to dma_fence_chain handling v4
Date: Wed, 16 Dec 2026 15:53:54 +0100
Message-ID: <20261216145410.214128651@linuxfoundation.org>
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

From: Christian König <christian.koenig@amd.com>

[ Upstream commit 512bf5c2e57d4b4a139fdc3ab055e069630ac897 ]

The vm->tlb_seq handling for per VMID based TLB invalidation was always
rather fragile and relied on grabbing the dma_fence spinlock to make sure
that callbacks executed in the right order. Otherwise it could happen that
different callbacks raced with each other (e.g. callback 1 starting
worker while callback 2 incremented the sequence which is read by
worker).

Alan now pointed out that even this doesn't work correctly because
different PTDE/PTE updates might use different locks and their signaling
is not necessarily in the same order and on the same GPU.

Ditch the whole approach and drop the callback, instead use a
dma_fence_chain to track all PDE/PTE updates and just iterate over them
to get the last completed one when asked. Also make sure that PDE updates
use the same path as PTE updates for consistency.

This not only fixes rare GPU page faults in the kernel queues but also
potentially issues with the user queues should a PDE update make a TLB
invalidation necessary.

v2: also handle the case where the chain head is already signaled as
    pointed out by Alan.
v3: keep stub fence and add NULL pointer check for CPU update
v4: fix memory leak in amdgpu_vm_update_pdes and improve GC.

Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6077
Signed-off-by: Christian König <christian.koenig@amd.com>
Reported-by: Li, Chong(Alan) <Chong.Li@amd.com>
Reviewed-by: chong li <chongli2@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit d4ff70871a0040681ae577f1a617d54a18cd152c)
Cc: stable@vger.kernel.org
[ sashal: Used existing eviction lock helpers with an explicit vm->evicting check in place of the missing critical section helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           |  180 ++++++++++++-----------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |   32 ----
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c       |    6 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c      |    3 
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c |    2 
 5 files changed, 104 insertions(+), 119 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -27,6 +27,7 @@
  */
 
 #include <linux/dma-fence-array.h>
+#include <linux/dma-fence-chain.h>
 #include <linux/interval_tree_generic.h>
 #include <linux/idr.h>
 #include <linux/dma-buf.h>
@@ -113,21 +114,6 @@ struct amdgpu_prt_cb {
 };
 
 /**
- * struct amdgpu_vm_tlb_seq_struct - Helper to increment the TLB flush sequence
- */
-struct amdgpu_vm_tlb_seq_struct {
-	/**
-	 * @vm: pointer to the amdgpu_vm structure to set the fence sequence on
-	 */
-	struct amdgpu_vm *vm;
-
-	/**
-	 * @cb: callback
-	 */
-	struct dma_fence_cb cb;
-};
-
-/**
  * amdgpu_vm_assert_locked - check if VM is correctly locked
  * @vm: the VM which schould be tested
  *
@@ -997,6 +983,74 @@ uint64_t amdgpu_vm_map_gart(const dma_ad
 }
 
 /**
+ * amdgpu_vm_tlb_seq - return tlb flush sequence number
+ * @vm: the amdgpu_vm structure to query
+ *
+ * Returns the tlb flush sequence number which indicates that the VM TLBs needs
+ * to be invalidated whenever the sequence number change.
+ */
+uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
+{
+	struct dma_fence *fence;
+	u64 tlb_seq = 0;
+
+	rcu_read_lock();
+	fence = dma_fence_get_rcu_safe(&vm->last_seq_flush);
+	rcu_read_unlock();
+
+	if (dma_fence_is_signaled(dma_fence_chain_contained(fence))) {
+		tlb_seq = fence->seqno;
+		dma_fence_put(fence);
+	} else {
+		do {
+			tlb_seq = to_dma_fence_chain(fence)->prev_seqno;
+			fence = dma_fence_chain_walk(fence);
+		} while (fence);
+	}
+	return tlb_seq;
+}
+
+/**
+ * amdgpu_vm_tlb_flush - prepare TLB flush
+ *
+ * @params: parameters for update
+ * @chain: dma_fence_chain for the signaling callback
+ * @fence: input fence to sync TLB flush with
+ *
+ * Increments the tlb sequence to make sure that future CS execute a VM flush.
+ */
+static void
+amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
+		    struct dma_fence_chain *chain,
+		    struct dma_fence *fence)
+{
+	struct amdgpu_vm *vm = params->vm;
+	struct dma_fence *prev;
+
+	++vm->tlb_seq;
+	prev = rcu_dereference_protected(vm->last_seq_flush,
+					 lockdep_is_held(&vm->eviction_lock));
+	dma_fence_chain_init(chain, prev, dma_fence_get(fence), vm->tlb_seq);
+	rcu_assign_pointer(vm->last_seq_flush, dma_fence_get(&chain->base));
+
+	/* Unlink chain nodes which have already signaled and drop initial ref */
+	dma_fence_put(dma_fence_chain_walk(&chain->base));
+
+	/* Prepare a TLB flush fence to be attached to PTs */
+	/* The check for need_tlb_fence should be dropped once we
+	 * sort out the issues with KIQ/MES TLB invalidation timeouts.
+	 */
+	if (!params->unlocked && vm->need_tlb_fence) {
+		amdgpu_vm_tlb_fence_create(params->adev, vm, fence,
+					   &vm->last_tlb_inv);
+
+		/* Makes sure no PD/PT is freed before the flush */
+		dma_resv_add_fence(vm->root.bo->tbo.base.resv,
+				   vm->last_tlb_inv, DMA_RESV_USAGE_BOOKKEEP);
+	}
+}
+
+/**
  * amdgpu_vm_update_pdes - make sure that all directories are valid
  *
  * @adev: amdgpu_device pointer
@@ -1013,6 +1067,7 @@ int amdgpu_vm_update_pdes(struct amdgpu_
 {
 	struct amdgpu_vm_update_params params;
 	struct amdgpu_vm_bo_base *entry, *tmp;
+	struct dma_fence_chain *chain;
 	bool flush_tlb_needed = false;
 	int r, idx;
 
@@ -1024,11 +1079,23 @@ int amdgpu_vm_update_pdes(struct amdgpu_
 	if (!drm_dev_enter(adev_to_drm(adev), &idx))
 		return -ENODEV;
 
+	chain = dma_fence_chain_alloc();
+	if (!chain) {
+		r = -ENOMEM;
+		goto error_dev_exit;
+	}
+
 	memset(&params, 0, sizeof(params));
 	params.adev = adev;
 	params.vm = vm;
 	params.immediate = immediate;
 
+	amdgpu_vm_eviction_lock(vm);
+	if (vm->evicting) {
+		r = -EBUSY;
+		goto error;
+	}
+
 	r = vm->update_funcs->prepare(&params, NULL,
 				      AMDGPU_KERNEL_JOB_ID_VM_UPDATE_PDES);
 	if (r)
@@ -1047,75 +1114,25 @@ int amdgpu_vm_update_pdes(struct amdgpu_
 	if (r)
 		goto error;
 
-	if (flush_tlb_needed)
-		atomic64_inc(&vm->tlb_seq);
+	if (flush_tlb_needed) {
+		amdgpu_vm_tlb_flush(&params, chain, vm->last_update);
+		chain = NULL;
+	}
 
 	list_for_each_entry_safe(entry, tmp, &vm->kernel.needs_update,
 				 vm_status)
 		amdgpu_vm_bo_idle(entry);
 
 error:
+	dma_fence_chain_free(chain);
+	amdgpu_vm_eviction_unlock(vm);
+
+error_dev_exit:
 	drm_dev_exit(idx);
 	return r;
 }
 
 /**
- * amdgpu_vm_tlb_seq_cb - make sure to increment tlb sequence
- * @fence: unused
- * @cb: the callback structure
- *
- * Increments the tlb sequence to make sure that future CS execute a VM flush.
- */
-static void amdgpu_vm_tlb_seq_cb(struct dma_fence *fence,
-				 struct dma_fence_cb *cb)
-{
-	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
-
-	tlb_cb = container_of(cb, typeof(*tlb_cb), cb);
-	atomic64_inc(&tlb_cb->vm->tlb_seq);
-	kfree(tlb_cb);
-}
-
-/**
- * amdgpu_vm_tlb_flush - prepare TLB flush
- *
- * @params: parameters for update
- * @fence: input fence to sync TLB flush with
- * @tlb_cb: the callback structure
- *
- * Increments the tlb sequence to make sure that future CS execute a VM flush.
- */
-static void
-amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
-		    struct dma_fence *fence,
-		    struct amdgpu_vm_tlb_seq_struct *tlb_cb)
-{
-	struct amdgpu_vm *vm = params->vm;
-
-	tlb_cb->vm = vm;
-	if (fence && !dma_fence_add_callback(fence, &tlb_cb->cb,
-					     amdgpu_vm_tlb_seq_cb)) {
-		dma_fence_put(vm->last_seq_flush);
-		vm->last_seq_flush = dma_fence_get(fence);
-	} else {
-		amdgpu_vm_tlb_seq_cb(NULL, &tlb_cb->cb);
-	}
-
-	/* Prepare a TLB flush fence to be attached to PTs */
-	/* The check for need_tlb_fence should be dropped once we
-	 * sort out the issues with KIQ/MES TLB invalidation timeouts.
-	 */
-	if (!params->unlocked && vm->need_tlb_fence) {
-		amdgpu_vm_tlb_fence_create(params->adev, vm, fence,
-					   &vm->last_tlb_inv);
-
-		/* Makes sure no PD/PT is freed before the flush */
-		dma_resv_add_fence(vm->root.bo->tbo.base.resv,
-				   vm->last_tlb_inv, DMA_RESV_USAGE_BOOKKEEP);
-	}
-}
-
-/**
  * amdgpu_vm_update_range - update a range in the vm page table
  *
  * @adev: amdgpu_device pointer to use for commands
@@ -1147,16 +1164,16 @@ int amdgpu_vm_update_range(struct amdgpu
 			   struct ttm_resource *res, dma_addr_t *pages_addr,
 			   struct dma_fence **fence)
 {
-	struct amdgpu_vm_tlb_seq_struct *tlb_cb;
 	struct amdgpu_vm_update_params params;
 	struct amdgpu_res_cursor cursor;
+	struct dma_fence_chain *chain;
 	int r, idx;
 
 	if (!drm_dev_enter(adev_to_drm(adev), &idx))
 		return -ENODEV;
 
-	tlb_cb = kmalloc_obj(*tlb_cb);
-	if (!tlb_cb) {
+	chain = dma_fence_chain_alloc();
+	if (!chain) {
 		drm_dev_exit(idx);
 		return -ENOMEM;
 	}
@@ -1260,14 +1277,14 @@ int amdgpu_vm_update_range(struct amdgpu
 		goto error_free;
 
 	if (params.needs_flush) {
-		amdgpu_vm_tlb_flush(&params, *fence, tlb_cb);
-		tlb_cb = NULL;
+		amdgpu_vm_tlb_flush(&params, chain, *fence);
+		chain = NULL;
 	}
 
 	amdgpu_vm_pt_free_list(adev, &params);
 
 error_free:
-	kfree(tlb_cb);
+	dma_fence_chain_free(chain);
 	amdgpu_vm_eviction_unlock(vm);
 	drm_dev_exit(idx);
 	return r;
@@ -2789,7 +2806,6 @@ void amdgpu_vm_fini(struct amdgpu_device
 	struct amdgpu_bo_va_mapping *mapping, *tmp;
 	bool prt_fini_needed = !!adev->gmc.gmc_funcs->set_prt;
 	struct amdgpu_bo *root;
-	unsigned long flags;
 	int i;
 
 	amdgpu_amdkfd_gpuvm_destroy_cb(adev, vm);
@@ -2798,10 +2814,6 @@ void amdgpu_vm_fini(struct amdgpu_device
 	amdgpu_bo_reserve(root, true);
 	dma_fence_wait(vm->last_unlocked, false);
 	dma_fence_put(vm->last_unlocked);
-	dma_fence_wait(vm->last_seq_flush, false);
-	/* Make sure that all fence callbacks have completed */
-	dma_fence_lock_irqsave(vm->last_seq_flush, flags);
-	dma_fence_unlock_irqrestore(vm->last_seq_flush, flags);
 	dma_fence_put(vm->last_seq_flush);
 	dma_fence_put(vm->last_tlb_inv);
 
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -402,8 +402,8 @@ struct amdgpu_vm {
 	struct drm_sched_entity	delayed;
 
 	/* Last TLB seq/fence */
-	atomic64_t		tlb_seq;
-	struct dma_fence	*last_seq_flush;
+	u64			tlb_seq;
+	struct dma_fence __rcu	*last_seq_flush;
 	atomic64_t		kfd_last_flushed_seq;
 	uint64_t		tlb_fence_context;
 	struct dma_fence	*last_tlb_inv;
@@ -625,33 +625,6 @@ int amdgpu_vm_pt_map_tables(struct amdgp
 
 bool amdgpu_vm_is_bo_always_valid(struct amdgpu_vm *vm, struct amdgpu_bo *bo);
 
-/**
- * amdgpu_vm_tlb_seq - return tlb flush sequence number
- * @vm: the amdgpu_vm structure to query
- *
- * Returns the tlb flush sequence number which indicates that the VM TLBs needs
- * to be invalidated whenever the sequence number change.
- */
-static inline uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
-{
-	unsigned long flags;
-	spinlock_t *lock;
-
-	/*
-	 * Workaround to stop racing between the fence signaling and handling
-	 * the cb. The lock is static after initially setting it up, just make
-	 * sure that the dma_fence structure isn't freed up.
-	 */
-	rcu_read_lock();
-	lock = dma_fence_spinlock(vm->last_seq_flush);
-	rcu_read_unlock();
-
-	spin_lock_irqsave(lock, flags);
-	spin_unlock_irqrestore(lock, flags);
-
-	return atomic64_read(&vm->tlb_seq);
-}
-
 /*
  * vm eviction_lock can be taken in MMU notifiers. Make sure no reclaim-FS
  * happens while holding this lock anywhere to prevent deadlocks when
@@ -683,6 +656,7 @@ void amdgpu_vm_update_fault_cache(struct
 				  uint64_t addr,
 				  uint32_t status,
 				  unsigned int vmhub);
+uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm);
 void amdgpu_vm_tlb_fence_create(struct amdgpu_device *adev,
 				struct amdgpu_vm *vm,
 				struct dma_fence *dep,
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_cpu.c
@@ -121,8 +121,10 @@ static int amdgpu_vm_cpu_commit(struct a
 {
 	struct amdgpu_device *adev = p->adev;
 
-	if (p->needs_flush)
-		atomic64_inc(&p->vm->tlb_seq);
+	if (fence) {
+		dma_fence_put(*fence);
+		*fence = dma_fence_get_stub();
+	}
 
 	mb();
 	/* A reset flushed the HDP anyway, so that here can be skipped when a reset is ongoing */
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
@@ -116,9 +116,6 @@ static int amdgpu_vm_sdma_commit(struct
 	WARN_ON(ib->length_dw == 0);
 	amdgpu_ring_pad_ib(ring, ib);
 
-	if (p->needs_flush)
-		atomic64_inc(&p->vm->tlb_seq);
-
 	WARN_ON(ib->length_dw > p->num_dw_left);
 	f = amdgpu_job_submit(p->job);
 
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_tlb_fence.c
@@ -112,7 +112,7 @@ void amdgpu_vm_tlb_fence_create(struct a
 	spin_lock_init(&f->lock);
 
 	dma_fence_init64(&f->base, &amdgpu_tlb_fence_ops, &f->lock,
-			 vm->tlb_fence_context, atomic64_read(&vm->tlb_seq));
+			 vm->tlb_fence_context, vm->tlb_seq);
 
 	/* TODO: We probably need a separate wq here */
 	dma_fence_get(&f->base);


