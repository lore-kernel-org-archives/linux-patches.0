Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438972;
	b=PPEfGMEjp6jTVecgZTTxskFn6pxJxXUpeTpUyEuz8RgVcPXpF93smez5Ft0zMzxm/kav
	 +ax4iUw/HuLplZFELkAzNjS8Oi42899LUmZKubcxlFymzoe1Q+IyVs17130hFoNMNys1N
	 MHzI+uLkUUBK7zyx8zmJDE/q6ZWLZyVm6hSUndXsgJ9cM+ePRatP0o0tc4LqPgiobd13F
	 9OZ76COOXmEx5/s8Oh+AOcjVlFEiBAWiZ1n1DUIjesnLlUPgo819JDm5ccAUG6QsmE//7
	 Dm6HeUqW/lKsikaQZN86ASB1K52UC7csP5I8r0GczITg4Qv+dhsBWPMrTlbrIEz3VmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P+h+fwvj0BNQyXfP6YdaBW6asXaES5kExPakM2q9o2M=;
	b=KiLtLvXii/ypbpdtumOoUxCDXjvJHye2vo2iJrjmnpqcRKhoHQKRbzUNL2/1qB0oxpss
	 P+/1RUnx2wTmCEUUlSisqqQa8essLpLh8w+9MlYBXBExQsxxUABz0Q/LCjDHJCSVwDNwR
	 8aGi59rtfzVxjDkfpy2quOisSd3HjQ9qwe6t9QMUJISdmXBlPF47d5zUmvS8nh5KwLsR9
	 3aisBT6g87GlCG+BC/tA9CvUhWEFuVaMAYkOiB5j2ZZzzzzoiIMuXSU86CSFj/ABbiXpG
	 i34nG3OdUwcYpG+WNLh0mQnNUhN+faDgwpy+wBvUNpgZCfuK5FqYMslcMbnSwBV6LKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPheFzIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326F1606A31D;
	Wed, 16 Dec 2026 16:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dPheFzIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84EB61F00936;
	Wed, 16 Dec 2026 16:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438972;
	bh=P+h+fwvj0BNQyXfP6YdaBW6asXaES5kExPakM2q9o2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPheFzIx7LK5NvCMpWjev6U7uZIp3LewWrRFiQAPCdF9k8I1mVEcYj9Ddi9s++d7/
	 +8R9U8mgHlifZ6OOHJSx5KkJ5ZVsUKkxQZz7D7lEa9KwzD59SFenPob+ZiMwk0F4bs
	 m3KXZOLpihq2+iOA9tG4GuidEcIJUTWgbuR9VH/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 532/986] drm/xe: Bump the LRU on a successful page fault
Date: Wed, 16 Dec 2026 15:46:31 +0100
Message-ID: <20261216145341.719082685@linuxfoundation.org>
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

From: Matthew Brost <matthew.brost@intel.com>

[ Upstream commit 3f6c98658ae9245f4801ccc90f7117ebdcfd5c35 ]

Servicing a page fault validates the VMA's backing store and binds it,
making the BO part of the VM's active working set, but unlike exec it
never moves anything on the TTM LRU. In fault mode, where a VM may run
for a long time without a single exec, the BOs the GPU actually touches
therefore drift towards the LRU head and are picked by eviction and by
the shrinker ahead of genuinely cold BOs.

Bump the BO's LRU on a successful page fault.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
Link: https://patch.msgid.link/20261102223220.1411858-2-matthew.brost@intel.com
(cherry picked from commit 9eb10083b18e409a887ce614e6fd1d2dbc382fce)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
[ sashal: Applied the changes to handle_vma_pagefault() instead of xe_pagefault_handle_vma(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_gt_pagefault.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_pagefault.c b/drivers/gpu/drm/xe/xe_gt_pagefault.c
index a054d6010ae0c..3e7d99fd0e976 100644
--- a/drivers/gpu/drm/xe/xe_gt_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_gt_pagefault.c
@@ -129,6 +129,8 @@ static int handle_vma_pagefault(struct xe_gt *gt, struct xe_vma *vma,
 	/* Lock VM and BOs dma-resv */
 	xe_validation_ctx_init(&ctx, &vm->xe->val, &exec, (struct xe_val_flags) {});
 	drm_exec_until_all_locked(&exec) {
+		struct xe_bo *bo = xe_vma_bo(vma);
+
 		err = xe_pf_begin(&exec, vma, needs_vram == 1, tile->mem.vram);
 		drm_exec_retry_on_contention(&exec);
 		xe_validation_retry_on_oom(&ctx, &err);
@@ -145,6 +147,10 @@ static int handle_vma_pagefault(struct xe_gt *gt, struct xe_vma *vma,
 			xe_validation_retry_on_oom(&ctx, &err);
 			goto unlock_dma_resv;
 		}
+
+		if (bo) {
+			ttm_bo_move_to_lru_tail_unlocked(&bo->ttm);
+		}
 	}
 
 	dma_fence_wait(fence, false);
-- 
2.53.0



