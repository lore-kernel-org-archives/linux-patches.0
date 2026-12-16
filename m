Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435276;
	b=Z4J7j3Zd5HT2TjtKPBu1YIgTWSJ6P9A4EYe7TBwZMqbex2Dg1NpV8BJbKQYzopNmKP4q
	 A9IEsWES/jV55xMpcIKzLHzF+ag8sbWv83mLEmmlohCkxvzmkikxzF3QjtNv4XmqDNme5
	 h+QJHnDM41KYv7Ykw2ZfH59Fjx223xj67kj143Qe3mQXQifXyL3JW+FLTsw+HU6NlDFJl
	 HJOmzGu/uVTuSvBT6qDCcYNQbfmTXgbjJVJcE0Fq9ZDrAwOlMNNxGYmK9VOc2bpL3/8B5
	 eTEqzF2XjKC6Lu9Q+jzNNeOrSb8dTBvGhJJBFVFTFGb2F46mx7iBUN7rn87Wnzwj/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UWYMC6W5VnkLaxVdP9sNxEPEVfoyD0NPLxEchSXu5Pk=;
	b=h4mhy+Y2UogF+fjdOC8CFUIrK0TGrKqrCLFyXFkmg2ApeJDAqYzm9YG8RXISWQlsY4jk
	 dtgod3fhzxMGwYhhkUU5M88a9UzK/8H4LmH8I4xYJpmfPU5ejry2YAtmnYicgbcCirXDP
	 T9YHmf4YXTS2Ft90cgof1St1lFcU51JbY2ehWwJGak95+k2zhXZxOmFqrDy8PpkXLZI86
	 RVGd11p34Ljmt9OxQMy9TuKP+Sp6yxeF/17zCUY+Au3AgZLg49P1TLqUNAJiCQEqnSXBW
	 dPFZxPXoVgGaS1vxi6RjCT1Biqv8gzvfCBrOtLrPCHnLn3K2mhXXG39Up2i/UZP7sqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJzlGVdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE86606A31D;
	Wed, 16 Dec 2026 15:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJzlGVdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9341F00936;
	Wed, 16 Dec 2026 15:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435276;
	bh=UWYMC6W5VnkLaxVdP9sNxEPEVfoyD0NPLxEchSXu5Pk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJzlGVdVVx6J9Y+5RtYqiFQEy3zD7Jy3Lc0agnYA/wv6kd0Gdo9eYITAa2YunwfEg
	 Nvwf1SJKb/m/WM4mCvn81GQrlj9wbVrgMUBuyhY6xqhfEaaTPi48mVbf6Qh5DtHpHW
	 ORAiRpoQGfsfJ0+gD7MQ5MFismV1lqsbGVR7TJ4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0642/1124] drm/amdgpu: unlink userptr bo_vas under the notifier_lock
Date: Wed, 16 Dec 2026 15:46:23 +0100
Message-ID: <20261216145358.732189299@linuxfoundation.org>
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

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 07b8608a4c3564bde3d4e48a4cf5ed0ea099d037 upstream.

The userptr MMU notifier walks bo->vm_bo under notifier_lock, but
amdgpu_vm_bo_del() removes and frees entries with only the BO and VM
reservations held. Concurrent invalidation can access a freed bo_va.

On Navi48, racing userptr BO close with MADV_DONTNEED triggers:

  BUG: KASAN: slab-use-after-free in amdgpu_vm_bo_needs_update
   amdgpu_vm_bo_invalidate
   amdgpu_hmm_invalidate_gfx
   __mmu_notifier_invalidate_range_start
   zap_vma_range_batched
   madvise_vma_behavior

  Freed by:
   kfree
   amdgpu_vm_bo_del
   amdgpu_gem_object_close
   drm_gem_close_ioctl

Take notifier_lock when unlinking userptr bo_vas to serialize with
the notifier.

Fixes: b6444d1bcbc3 ("drm/amdgpu: fix calling VM invalidation in amdgpu_hmm_invalidate_gfx")
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 2d5be782e120de8ab47542492d0a6d079dd45d0d)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2226,10 +2226,18 @@ void amdgpu_vm_bo_del(struct amdgpu_devi
 	dma_resv_assert_held(vm->root.bo->tbo.base.resv);
 
 	if (bo) {
+		/*
+		 * The MMU notifier of a userptr walks bo->vm_bo under the
+		 * notifier_lock, it can't take the BO reservation.
+		 */
+		bool userptr = amdgpu_ttm_tt_is_userptr(bo->tbo.ttm);
+
 		dma_resv_assert_held(bo->tbo.base.resv);
 		if (amdgpu_vm_is_bo_always_valid(vm, bo))
 			ttm_bo_set_bulk_move(&bo->tbo, NULL);
 
+		if (userptr)
+			mutex_lock(&adev->notifier_lock);
 		for (base = &bo_va->base.bo->vm_bo; *base;
 		     base = &(*base)->next) {
 			if (*base != &bo_va->base)
@@ -2239,6 +2247,8 @@ void amdgpu_vm_bo_del(struct amdgpu_devi
 			*base = bo_va->base.next;
 			break;
 		}
+		if (userptr)
+			mutex_unlock(&adev->notifier_lock);
 	}
 
 	spin_lock(&vm->individual_lock);


