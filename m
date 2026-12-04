Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381500;
	b=rO25KCQHdDNytFckIjG6nDVFc2NILq7aKLPCJp3vsfUGT5OCqDV/357lZIbT2v2mNimx
	 0Qf7lRGwJkR5w6xQpvtdb4tHp6qWgeQtPu34z0IpLsg7ePzMesZXRwd3wN2pAPg6OUPat
	 jHh/VyvgGeSKKIDG4vHz6SedCVGPl2c7QPp/wJK8cl7Dc1gRbiWO5r8//IKBKA02slJOx
	 JlsQzxZTyAQpUcfYx/lMhVSSpXPXAhzZrrOg7wYjUmkOyqDqo1O0vwN/U7B4RCl7QUPgj
	 XXbTK5uQAhFlOAOTi0LCZv3hzn/p27QlNJz/SDhhQU4VeHsS/xNV9QFnVSFCE4/k1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8a/ste0fNRB0p2izzGJdV5WKjqYQ0D3SVQxFppEpyIs=;
	b=GxjrlYVj2t5WmtKtqh2IxW9+RUqsxPKBteMlr4URWRyPzXAhpAw1Mwmv50X+bhrtnyyC
	 P4fg1OpunhVXdYNxLraStKxukjZSSKHu12K4ScLZQ7DKsc8Px8uZuOA19ZNjEuM/tp/Uh
	 f/47RpDYJwSen4sDUXyFGv3C8wb/HrQ/yE/0Pvmui/JTEQGIiTS4FsIrgxB0WWbCARYmB
	 ItFOEfTcsld2j+x61I5P8hpyW+r9ct9V8o2jnclhnvtGMQOdfWgj931CwzlpfCUCmKf8S
	 crAU/98XG8hYWycsyf8H8omhpFfGQdt7k/Qfbxm0PtQmHEkQlZGNhteN0Yji8M6oxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lC6qqIUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A8606A684;
	Fri,  4 Dec 2026 10:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lC6qqIUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1F21F000C2;
	Fri,  4 Dec 2026 10:51:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381500;
	bh=8a/ste0fNRB0p2izzGJdV5WKjqYQ0D3SVQxFppEpyIs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lC6qqIUAwftE0N6s+yshAIfGVcTfhWl8t3mJEvm1ybCHYpa3tJ0gzAot6ww8i2ygc
	 VDf1dwSd5Tef02c2RPxCkBpeNCEeFMSFWXoccGksblDVbSKLTAWrbD448C/DWaVkwC
	 CgSf3yvB1qSzETRyJ+CpT77lmmwoKukmZQ2o8Ihc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Chen, Junjia" <junjia.chen@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 730/742] drm/xe: Unwrap sync fences before adding them as job dependencies
Date: Fri,  4 Dec 2026 19:09:54 +0900
Message-ID: <20261204100654.477958900@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: "Chen, Junjia" <junjia.chen@intel.com>

[ Upstream commit e2cdad51ec53dd0f48e7f767cc1390dec69d54d4 ]

A timeline syncobj point is a dma_fence_chain node that carries its own
fence context, separate from the contexts of the fences it wraps.
xe_sync_entry_add_deps() passed that container straight to
drm_sched_job_add_dependency().

drm_sched_entity_add_dependency_cb() only drops a dependency when the
fence context is one of the entity's own (fence_context or
fence_context + 1). A chain node never matches, so a wait on a point
whose inner fence is the finished fence of an earlier job on the same
exec queue is treated like a cross-queue dependency: the job is held
until the previous job has completed on the GPU. Every job queued
behind it waits too, and the ring drains before the next batch of jobs
is released.

Unwrap the fence with dma_fence_unwrap_for_each() and add each
unsignaled underlying fence as a dependency, so drm_sched sees the real
fence contexts and ignores same-entity fences. Dependencies on other
exec queues still wait for completion. drm_sched_job_add_dependency()
keeps only the latest fence per context, so the dependency array does
not grow with the length of the chain.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Chen, Junjia <junjia.chen@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://lore.kernel.org/intel-xe/20261028161358.1917359-1-junjia.chen@intel.com/
(cherry picked from commit 3b8860fe2581a8db796150728687ba1c6b78ddab)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_sync.c |   33 +++++++++++++++++++++++++++++----
 1 file changed, 29 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/xe/xe_sync.c
+++ b/drivers/gpu/drm/xe/xe_sync.c
@@ -6,6 +6,7 @@
 #include "xe_sync.h"
 
 #include <linux/dma-fence-array.h>
+#include <linux/dma-fence-unwrap.h>
 #include <linux/error-injection.h>
 #include <linux/kthread.h>
 #include <linux/sched/mm.h>
@@ -234,11 +235,35 @@ ALLOW_ERROR_INJECTION(xe_sync_entry_pars
 
 int xe_sync_entry_add_deps(struct xe_sync_entry *sync, struct xe_sched_job *job)
 {
-	if (sync->fence)
-		return  drm_sched_job_add_dependency(&job->drm,
-						     dma_fence_get(sync->fence));
+	struct dma_fence_unwrap iter;
+	struct dma_fence *fence;
+	int err = 0;
 
-	return 0;
+	if (!sync->fence)
+		return 0;
+
+	/*
+	 * Unwrap fence containers (e.g. dma_fence_chain from a timeline
+	 * syncobj) so the scheduler sees the underlying fences. That lets it
+	 * drop dependencies on jobs from the same entity and only wait for
+	 * jobs on the same scheduler to be scheduled, rather than waiting for
+	 * the container, which forces a full GPU completion wait and drains
+	 * the queue.
+	 */
+	dma_fence_unwrap_for_each(fence, &iter, sync->fence) {
+		/*
+		 * There is no dma_fence_unwrap_stop() helper to drop the
+		 * reference the iterator holds, so keep iterating without
+		 * doing anything once an error has occurred.
+		 */
+		if (err || dma_fence_is_signaled(fence))
+			continue;
+
+		err = drm_sched_job_add_dependency(&job->drm,
+						   dma_fence_get(fence));
+	}
+
+	return err;
 }
 
 /**


