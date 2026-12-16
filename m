Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435418;
	b=rm4/z+ITem7RKgVPFqwGWztFu4VPxtOA3lYgyLxZzA98xDq726dsU+TxbBi+kikINyRG
	 ZIaljSaTfWFVEpnI7OrIM5mfwhWWbB9LCJ7Wrn+PQqDifH6+IIuGryYePjgrY+fl4yKlS
	 kncEXEcWjYTFXuUSUEABtH2t/BQotiuacIpkikrrXPU7SW8pmdr3FMXpzy4BNn8Emzo8q
	 hx7fDREzM1By9g/LQqZpvMj38PwQHOMjXQdDqkqmVRJFH6ae01Gz+Eg6ktm6puuIG9rqQ
	 HRR38qXKS2Cqzx+Z8bprgWVNawrWo9RMUNTjmIpTXJqTPE++XwYw77lVy62OhGw4ysA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Vdk65IOYJU/CvAhHb8adAzCWoOEamkvLFwNnyqN1DLE=;
	b=K/LpbPgV/fv7ONr+1feUr1o3vkiMTuMTZ1iUs4f1L+8orXDqy92+NsgacqBckR9oHH6s
	 urtYwMXD01lyUxQjItiw3kQPeu7pO8D6VmEZKlVLyh7gSbeMBD9QMkAe13GbR0pliBCkc
	 iaNV9JkCesIy3XZyeqaBhUL7FZ/PJixu2JD+QY83ow+h0GdDiVh8vv1KTQ4JWlU8KqFVx
	 4Ef61yc0zI131P+hFhWL4I21gY8U37CqZgm8E8kw5CfZJtxTGxHCwM5MyDS99euCNfVRI
	 wMUFyk3fUtpNbvgfjpSbCKZ+hpGEEigZRI+InoWgt4FOjsj/sb3z/rN8kqdn+cCQE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CZnDJoQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F5D606A31D;
	Wed, 16 Dec 2026 15:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CZnDJoQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FCD1F01562;
	Wed, 16 Dec 2026 15:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435418;
	bh=Vdk65IOYJU/CvAhHb8adAzCWoOEamkvLFwNnyqN1DLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CZnDJoQqfODWPPJECdtmc4zH8qzLFBQoGBI3KIMIDgL8Updj4EEC4LTj0oZPpPO6U
	 AEs3ejbg8n6xxOgShWiDIuBR0IbDr/+SR+W2ACfVdkfJYTE+shThHg6hCLNDFgcYlh
	 VeMa6Y+uTIHEIG/A2LbUr5OrOOmhUpRXmXwFYbFw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>
Subject: [PATCH 7.3 0692/1124] drm/xe/vm: restore userptr invalidations on VMA op unwind
Date: Wed, 16 Dec 2026 15:47:13 +0100
Message-ID: <20261216145400.089691891@linuxfoundation.org>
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

commit 9f2f8677e35a3542cb35270fefffc4742a65f056 upstream.

When xe_vma_op_commit() commits DRM_GPUVA_OP_UNMAP or
DRM_GPUVA_OP_REMAP, prep_vma_destroy() sets XE_VMA_DESTROYED while the
old VMA's GPU page tables remain live. If a subsequent step fails and
unwinds (for example splitting a userptr VMA where new_vma() fails, or a
later op in an array of binds failing), a concurrent MMU notifier
invalidation is lost on non-fault-mode VMs:

  CPU0 (VM_BIND / MADVISE)            CPU1 (MMU notifier)
  ------------------------            -------------------
  down_write(&vm->lock)
  xe_vma_op_commit()
    prep_vma_destroy(vma)
      flags |= XE_VMA_DESTROYED
  ...
  /* later step fails */
                                      xe_vma_userptr_invalidate_start()
                                        down_write(&notifier_lock)
                                        mmu_interval_set_seq()
                                        /* XE_VMA_DESTROYED set: skips
                                         * vm->userptr.invalidated
                                         */
                                        drm_gpusvm_unmap_pages()
                                        up_write(&notifier_lock)
  xe_vma_op_unwind()
    flags &= ~XE_VMA_DESTROYED
    xe_vm_insert_vma(vm, vma)
  up_write(&vm->lock)

Once vm->lock is dropped, the VMA remains in the VM with live GPU PTEs
pointing at unmapped pages, while neither exec nor the rebind worker
knows to repin and rebind it.

Add unprep_vma_destroy() to check xe_vma_userptr_check_repin() while
clearing XE_VMA_DESTROYED under the notifier lock and queue invalidated
non-fault-mode userptr VMAs onto vm->userptr.invalidated.

Fixes: b06d47be7c83 ("drm/xe: Port Xe to GPUVA")
Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: stable@vger.kernel.org # v6.12+
Reviewed-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261120-userptr-repin-v2-1-65e1f6e582ef@intel.com
(cherry picked from commit a26465d2077e8a92e1bda9823e2957d8bf10a9d9)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_vm.c |   35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

--- a/drivers/gpu/drm/xe/xe_vm.c
+++ b/drivers/gpu/drm/xe/xe_vm.c
@@ -41,6 +41,7 @@
 #include "xe_tile.h"
 #include "xe_tlb_inval.h"
 #include "xe_trace_bo.h"
+#include "xe_userptr.h"
 #include "xe_vm_madvise.h"
 #include "xe_wa.h"
 
@@ -2366,6 +2367,26 @@ static void prep_vma_destroy(struct xe_v
 		xe_vm_remove_vma(vm, vma);
 }
 
+static void unprep_vma_destroy(struct xe_vm *vm, struct xe_vma *vma,
+			       bool post_commit)
+{
+	xe_svm_notifier_lock(vm);
+	vma->gpuva.flags &= ~XE_VMA_DESTROYED;
+	if (IS_ENABLED(CONFIG_DRM_GPUSVM) && !xe_vm_in_fault_mode(vm) &&
+	    xe_vma_is_userptr(vma) &&
+	    xe_vma_userptr_check_repin(to_userptr_vma(vma))) {
+		struct xe_userptr_vma *uvma = to_userptr_vma(vma);
+
+		spin_lock(&vm->userptr.invalidated_lock);
+		list_move_tail(&uvma->userptr.invalidate_link,
+			       &vm->userptr.invalidated);
+		spin_unlock(&vm->userptr.invalidated_lock);
+	}
+	xe_svm_notifier_unlock(vm);
+	if (post_commit)
+		xe_vm_insert_vma(vm, vma);
+}
+
 #undef ULL
 #define ULL	unsigned long long
 
@@ -3031,13 +3052,8 @@ static void xe_vma_op_unwind(struct xe_v
 	{
 		struct xe_vma *vma = gpuva_to_vma(op->base.unmap.va);
 
-		if (vma) {
-			xe_svm_notifier_lock(vm);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			xe_svm_notifier_unlock(vm);
-			if (post_commit)
-				xe_vm_insert_vma(vm, vma);
-		}
+		if (vma)
+			unprep_vma_destroy(vm, vma, post_commit);
 		break;
 	}
 	case DRM_GPUVA_OP_REMAP:
@@ -3053,9 +3069,6 @@ static void xe_vma_op_unwind(struct xe_v
 			xe_vma_destroy_unlocked(op->remap.next);
 		}
 		if (vma) {
-			xe_svm_notifier_lock(vm);
-			vma->gpuva.flags &= ~XE_VMA_DESTROYED;
-			xe_svm_notifier_unlock(vm);
 			if (post_commit) {
 				/*
 				 * Restore the old va range, in case of the
@@ -3067,8 +3080,8 @@ static void xe_vma_op_unwind(struct xe_v
 					op->remap.old_start;
 				op->base.remap.unmap->va->va.range =
 					op->remap.old_range;
-				xe_vm_insert_vma(vm, vma);
 			}
+			unprep_vma_destroy(vm, vma, post_commit);
 		}
 		break;
 	}


