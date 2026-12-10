Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911060;
	b=VyAZIzUrS1pDKIVoXXydfB6KaCrUdZY67naOPiWBNighs4gcR+qqR/tCSYdDROjPTjA7
	 wBsKCHHmRhugPggCWxbilG4aIpqg2qAUBepVbxGJQI/6x6l+38vPjo4kW5zMURSDrMbtr
	 /74bSqgEM3MyS1V6ybHFh2o6grTWL49D9G6OQxrb21zgwFHh9/ak5dO26rtyneJDPOL7U
	 cnt4C25rzKKK5rgsU/xVuoQt7WO+kEx99CD8ybRYjeZkeWsiGGUwt9J8BkruUpoUZuPWz
	 puuQ1MvWl91P2HEG62xnCsYqI8BeAYBJR+61R7Zg4qurbVRtMIRK2opLUXHUIvZX3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2LkZEEFWSG9Hx3CGGeLa9v/2OPDgxbI03duWdj5vLt0=;
	b=bcwvR08AbWaezGjBYmvdhZ5nVmbqRD3r3RtGm7+exoBJy5fYYrvV/PI/fyVqLpXI7IdW
	 58oUH0iXyHSP42nTiGhFf+g2l8XCBdiJPA3Xom2vJlL8tX+m6Az929NCPM6s69bbqkMQ1
	 H8v5bwIAqRVc2v8+suCynJfILu48Z69yY6jPM3eKBMqcMVMhoUIjGCVZIg2OmkGAyzXED
	 0ojge3BAdQ0R3kzKj2SkZWKWyRZo3pYzxs7qp0ZixEynNxbMUZydWWpGF4s94Vs+fxRPE
	 pQGiULQtyyztSLNkxcT+TE8AbYoK3nfT4L7ndKsQ1GCOInujuiC9F+zL/ottslZnpYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnK+vxEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65440606A31A;
	Thu, 10 Dec 2026 13:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnK+vxEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7901F0092B;
	Thu, 10 Dec 2026 13:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911060;
	bh=2LkZEEFWSG9Hx3CGGeLa9v/2OPDgxbI03duWdj5vLt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnK+vxEYs7aTryxt6XIjJ1rlCywEaBGL9v4CFF4ftGy3Mj1jZBB8O7DUxlKOmNR4w
	 QyG2XenqtjLBP1UWstEdjtBVuvF5Uaz89CSqmCsj2hbQOqwK97hNBOG9qIKCenk6Gb
	 SCetWG1nWhA6VLTASOZoaVsHRlSMufA7g0JYJFfY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 334/509] drm/xe: Bump the LRU on a successful page fault
Date: Thu, 10 Dec 2026 14:38:01 +0100
Message-ID: <20261210134032.205998349@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_pagefault.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
index 097ddd0140fe8..eee993a119b8d 100644
--- a/drivers/gpu/drm/xe/xe_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_pagefault.c
@@ -120,6 +120,8 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
 		xe_validation_ctx_init(&ctx, &vm->xe->val, &exec,
 				       (struct xe_val_flags) {});
 		drm_exec_until_all_locked(&exec) {
+			struct xe_bo *bo = xe_vma_bo(vma);
+
 			err = xe_pagefault_begin(&exec, vma, tile->mem.vram,
 						 needs_vram == 1);
 			drm_exec_retry_on_contention(&exec);
@@ -137,6 +139,10 @@ static int xe_pagefault_handle_vma(struct xe_gt *gt, struct xe_vma *vma,
 				xe_validation_retry_on_oom(&ctx, &err);
 				break;
 			}
+
+			if (bo) {
+				ttm_bo_move_to_lru_tail_unlocked(&bo->ttm);
+			}
 		}
 		xe_validation_ctx_fini(&ctx);
 	} while (err == -EAGAIN);
-- 
2.53.0



