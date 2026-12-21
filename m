Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868941;
	b=U7nLubrFmrjNIb4MI+WBp6j4iVERFpHZ+EYVd3WK5QOUvhTfTKWBXJ5P+y3/KoE/IFZn
	 RcHf9mUbPDn8j7lbLXugAusBryRHKO12ult0uQWTc/40nsCwOcO4Rp6nmfdh+Hv0arNwa
	 2/KdwF9L5GbwZdKFbc8jWvIg21xDlMwby5GDVCDOUzF/D2eT2C2JjZn+akAHRaPL6qgUI
	 Zo9U0jrWSicxhbp+R9PVKi+2funGVk4SmZSjr2r0y7+6DFgCqASq/M2lWkaLAxU0QPjeS
	 X0zhF2yducucG2E5mex5x+zfbFjCYkHHNOmmZSgV099dYR3eyl5cn0CsS81bUeOwtbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mcmuxmE88loGxB2gxQBv4Aj2NjPPUgQs29OpCImEMuA=;
	b=z+/Jqh32IvYZYZ1znT1uBV0F1MHOtZQLO/DzBfwyfeWN9spw0iylK5+nd1vL2ThtSbUl
	 1mSUF4I+ts4mom3U+9+Q1cYB/IXV6cNCWzBmyDhjeuvBCJ4WGitbWpjYg3INwrftMl+3K
	 EwQ3or1/0bpY/26ZYB8Y0wqC958y260opl9CwKKGIuBSk+UlV7ajpZad1BXR03xO9oltp
	 d6Y2ICtcb+Rvu/vfKCgQQhWOJDwvRePwZ8ZsxaNbxlzCISS9epTXX24L3T1AY2iYbwO8v
	 0Sb7HAU7deWpDX7V0LqKZJ6jQ92FDb4T8DgetcTtDJN+5vs/7pQAV1GMRi3e89kptrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bw93FLHY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA46606A31A;
	Mon, 21 Dec 2026 16:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bw93FLHY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC1891F000D9;
	Mon, 21 Dec 2026 16:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868941;
	bh=mcmuxmE88loGxB2gxQBv4Aj2NjPPUgQs29OpCImEMuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bw93FLHYTi7OQCT5CRUknX86Hylw9aTGmELrsQ6fkv3DQsbUdNMtxZfi17ghPtsh1
	 +V8OG1WoBobivKdkB3NzQElR8KK+p/Nkm80ZxcbbXxDsHT7oArxtTpAIaoQ2oJFs0n
	 YBfw2EIpN0gocwyvqYjYx5VFFTmKmssvYdyJSlNw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	William Palacek <William.Palacek@amd.com>,
	Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 198/359] drm/amdkfd: fix eviction of a secondary context used after execve()
Date: Mon, 21 Dec 2026 16:51:38 +0100
Message-ID: <20261221155110.668980301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: William Palacek <William.Palacek@amd.com>

commit d6f336b47c118a2b4d6f2bd36cafc6f9cd84e0da upstream.

A program can create a secondary KFD context with
AMDKFD_IOC_CREATE_PROCESS on a /dev/kfd file opened without O_CLOEXEC,
call execve(), and keep using the context from the new program. If the
new program acquires the context's VM and runs a queue, evicting that
context's buffers does not stop the queue. TTM moves the buffer while
the queue keeps writing through the old page table entries: the writes
land in VRAM that has already been freed, and the program's data is
lost. The context is never restored, and later evictions do nothing
for it.

The eviction fence records the mm of the task that acquired the VM,
which is the new program's mm. Eviction looks the context up by the mm
it was created with, the old program's mm. The lookup fails with
-ENODEV and the fence signals as if the queues were already stopped.

Fix it in three parts:
- Store the context's own mm in the fence (process_mm) and use it for
  the eviction lookup.
- Keep fence->mm as the mm of the task that acquired the VM. TTM uses
  it so a process's allocations do not evict that process's own
  buffers; that behavior is unchanged.
- After execve() nothing holds the old mm, so it could be freed while
  the context still uses it as its lookup key. A secondary context now
  holds a reference on its mm until it is released. The primary
  already holds one through its MMU notifier.

A primary context already released by its MMU notifier has no mm. Its
fence keeps using current->mm, as before.

Fixes: 18a695030bf9 ("amdkfd: fence handler evict and restore a kfd process by its context id")
Signed-off-by: William Palacek <William.Palacek@amd.com>
Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 48d75dc6d4b9c7f60204207bcc16d9212007e243)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h       |    4 ++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c |    8 ++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c |    5 +++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c         |    8 ++++++++
 4 files changed, 23 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -102,7 +102,10 @@ struct kgd_mem {
 /* KFD Memory Eviction */
 struct amdgpu_amdkfd_fence {
 	struct dma_fence base;
+	/* mm of the task that acquired the VM, for amdkfd_fence_check_mm() */
 	struct mm_struct *mm;
+	/* mm the KFD context was created with, the eviction lookup key */
+	struct mm_struct *process_mm;
 	spinlock_t lock;
 	char timeline_name[TASK_COMM_LEN];
 	uint16_t context_id;
@@ -200,6 +203,7 @@ int amdgpu_queue_mask_bit_to_set_resourc
 
 struct amdgpu_amdkfd_fence *amdgpu_amdkfd_fence_create(u64 context,
 				struct mm_struct *mm,
+				struct mm_struct *process_mm,
 				u16 context_id);
 
 int amdgpu_amdkfd_drm_client_create(struct amdgpu_device *adev);
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c
@@ -62,6 +62,7 @@ static atomic_t fence_seq = ATOMIC_INIT(
 
 struct amdgpu_amdkfd_fence *amdgpu_amdkfd_fence_create(u64 context,
 				struct mm_struct *mm,
+				struct mm_struct *process_mm,
 				u16 context_id)
 {
 	struct amdgpu_amdkfd_fence *fence;
@@ -70,9 +71,11 @@ struct amdgpu_amdkfd_fence *amdgpu_amdkf
 	if (fence == NULL)
 		return NULL;
 
-	/* This reference gets released in amdkfd_fence_release */
+	/* These references get released in amdkfd_fence_release */
 	mmgrab(mm);
 	fence->mm = mm;
+	mmgrab(process_mm);
+	fence->process_mm = process_mm;
 	get_task_comm(fence->timeline_name, current);
 	spin_lock_init(&fence->lock);
 	fence->context_id = context_id;
@@ -126,7 +129,7 @@ static bool amdkfd_fence_enable_signalin
 	if (dma_fence_is_signaled(f))
 		return true;
 
-	if (!kgd2kfd_schedule_evict_and_restore_process(fence->mm, fence->context_id, f))
+	if (!kgd2kfd_schedule_evict_and_restore_process(fence->process_mm, fence->context_id, f))
 		return true;
 	return false;
 }
@@ -150,6 +153,7 @@ static void amdkfd_fence_release(struct
 		return; /* Not an amdgpu_amdkfd_fence */
 
 	mmdrop(fence->mm);
+	mmdrop(fence->process_mm);
 	kfree_rcu(f, rcu);
 }
 
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1442,9 +1442,13 @@ static int init_kfd_vm(struct amdgpu_vm
 		INIT_LIST_HEAD(&info->userptr_valid_list);
 		INIT_LIST_HEAD(&info->userptr_inval_list);
 
+		/* The lookup key differs from current->mm after execve(). A
+		 * context already released by its MMU notifier has no mm.
+		 */
 		info->eviction_fence =
 			amdgpu_amdkfd_fence_create(dma_fence_context_alloc(1),
 						   current->mm,
+						   process->mm ?: current->mm,
 						   process->context_id);
 		if (!info->eviction_fence) {
 			pr_err("Failed to create eviction fence\n");
@@ -3162,6 +3166,7 @@ int amdgpu_amdkfd_gpuvm_restore_process_
 			amdgpu_amdkfd_fence_create(
 				process_info->eviction_fence->base.context,
 				process_info->eviction_fence->mm,
+				process_info->eviction_fence->process_mm,
 				process_info->context_id);
 
 		if (!new_fence) {
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1399,6 +1399,7 @@ static void kfd_process_table_remove(str
 
 void kfd_process_notifier_release_internal(struct kfd_process *p)
 {
+	struct mm_struct *mm = p->mm;
 	int i;
 
 	kfd_process_table_remove(p);
@@ -1448,6 +1449,9 @@ void kfd_process_notifier_release_intern
 		srcu_read_unlock(&kfd_processes_srcu, idx);
 	}
 
+	if (p->context_id != KFD_CONTEXT_ID_PRIMARY && mm)
+		mmdrop(mm);
+
 	if (p->context_id == KFD_CONTEXT_ID_PRIMARY)
 		mmu_notifier_put(&p->mmu_notifier);
 }
@@ -1753,6 +1757,10 @@ struct kfd_process *create_process(const
 		goto err_alloc_id;
 	}
 
+	/* The primary's MMU notifier holds its mm; a secondary holds its own */
+	if (!primary)
+		mmgrab(process->mm);
+
 	kfd_unref_process(process);
 
 	INIT_WORK(&process->debug_event_workarea, debug_event_write_work_handler);


