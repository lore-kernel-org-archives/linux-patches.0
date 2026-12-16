Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441586;
	b=sSxQ3O3mNSZg2Hn2sGkyO3+Xfrgk7MXU5wrSU3/R2iL+vbY61EtIoju3W2Chc7zGfvxO
	 0A4KgNvr6s+PKlXxZGyUuBCPLJ9bqf3KLyWqfhCxEx2TSaoe9+xqz631icHABBgRIbxXG
	 p4tCDle+IL9zAPDqm4Jfvy++1Xuw+tKc5jCAnP+gni9Zl9UQ4catdNElQC6lSGSDiDB26
	 FDr+0nr/HiIxHncqI9v5+DQOVQJ1YlPleHAHkPxU3uNVATrWZKPRTgugSS0YGrxRAddb/
	 ezf+SYNokHHhQ5DA9oGTU2nhEhSye/W9P6s45U934Q/oSb6uoWbkBc/eIj5eYQHE+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3UfUTDEUSnDOhBMUqpKMCSzIMgkVOBjQ1yzYHX77nvE=;
	b=w7wzShSMyanbh8KYTzEijFzn7G9lH+4mf67zp39SvORQG22qjMboWBjubbGoNFh5C2Vf
	 m/oXpYFccLCPfzs5m27UgoaxIHQRuw2PL7Mj8eG+qv4CkuleSlMCO1tG8eaPwZC9spE3+
	 s7KswOoEuKiSgRP1O4KeRNbjMtmTweorrHnmrxeflGcs5xhmL+TO+tJtoJGgZhHcor7IZ
	 S+64hTQCan+dEptZLRjg89fgl0zmJ+ovoDR4r5W8nb+n+UUvvcP4qnja7E7egaCvXPFZ8
	 gHxm6EgHunWdJOznVEgH5jGxyICM2DN3TuxaJFGd39meVJU9/vxs+7oFicS7Fgpo7AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQKXtXrb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A6C606A31D;
	Wed, 16 Dec 2026 17:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQKXtXrb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471E01F00936;
	Wed, 16 Dec 2026 17:19:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441585;
	bh=3UfUTDEUSnDOhBMUqpKMCSzIMgkVOBjQ1yzYHX77nvE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RQKXtXrbHHYdEigILARGFct2R84q0NXyBUYtX51XlXbTG403JABLfvKh6B/CJbwNI
	 i2IljBPyP5EVPU/gosD3UfO8nJjeEQlccUvinAbsXq/42fXRzv6N7cvHcekANmP6cr
	 Rmdis3+4aO+T8GMqv0O0LM87RUZTvtu5JJ5nFoMw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Matthew Auld <matthew.auld@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 478/747] drm/xe: Bump the LRU on a successful page fault
Date: Wed, 16 Dec 2026 15:49:08 +0100
Message-ID: <20261216145318.928096209@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Applied the change in the GT-specific handle_vma_pagefault() because the upstream location contains only stubs. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_gt_pagefault.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_gt_pagefault.c b/drivers/gpu/drm/xe/xe_gt_pagefault.c
index 656c2ab6ca9f3..de58e74ff24b1 100644
--- a/drivers/gpu/drm/xe/xe_gt_pagefault.c
+++ b/drivers/gpu/drm/xe/xe_gt_pagefault.c
@@ -155,6 +155,8 @@ static int handle_vma_pagefault(struct xe_tile *tile, struct pagefault *pf,
 	/* Lock VM and BOs dma-resv */
 	drm_exec_init(&exec, 0, 0);
 	drm_exec_until_all_locked(&exec) {
+		struct xe_bo *bo = xe_vma_bo(vma);
+
 		err = xe_pf_begin(&exec, vma, atomic, tile->id);
 		drm_exec_retry_on_contention(&exec);
 		if (xe_vm_validate_should_retry(&exec, err, &end))
@@ -171,6 +173,9 @@ static int handle_vma_pagefault(struct xe_tile *tile, struct pagefault *pf,
 				err = -EAGAIN;
 			goto unlock_dma_resv;
 		}
+
+		if (bo)
+			ttm_bo_move_to_lru_tail_unlocked(&bo->ttm);
 	}
 
 	dma_fence_wait(fence, false);
-- 
2.53.0



