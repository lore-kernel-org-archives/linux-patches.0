Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911085;
	b=aRulodrSkOjOUm6gEGrSL33UA+r7JMhHA1kaC4y+qy6IrhkSzJ6qiYEoFK+TaoNEVgp5
	 Fh2J8D5m2RyrSLyErStmE7PkftkUnKPtHJ79Xa6/bqGUw3ZhOm3oO4I8OlQTTBABbM7Jn
	 eiDK6+sRQlcqWe2PqHTKq428mZZhY5H5o/r98rNfhm8dQCVwo5Wm/jeP0NOem+CdnO+fV
	 IZkE684O+Eq2Ie4rSdPo1cgZ8KWrVvnTmM2bOcaTULQRVsz26IPhTBkLhthb+Rl7eerD2
	 xpe8BIM9up6gIb3DfYZvmTP8YfFxNbIBU2BBwZ7FAcKKZo+pYoQM/4GLAph6ORCn5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1TllGanXVH73F80DZR/lNmQbJ4n7E47IlFk2D039RDQ=;
	b=aF8A432cDGclfQa40KF/5YFjxnaSDS6crxKWCkr25lBsrem1GA09adt1o5xWTkBAay0c
	 7PEXdGhbmVsgL8M+itjp2jrGQ9Q2ir0xOoAV7nkU2xsefB0KR5oFyoPj+fPflUh89AV7S
	 YVsQUdGGoygzM+owty9fpNe3ZyY9li4c5JGUuaMokeVhdt0Nme5CHAKjdhYKcomHpp/OL
	 RmkfuL7o038qh1SlZys7GMObslzYr2VNZc+dn/FzQQ+CL4YXJRA+DY4iPf6sgNKCof1qn
	 SKJxveU4luCUbzqHgLJxgvi4J+nwnyCb6O7NOStq58Ct2W0j01sZDdD0UWuE2g1eGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTEbnz0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50CA606A31A;
	Thu, 10 Dec 2026 13:58:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTEbnz0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF3A1F0092B;
	Thu, 10 Dec 2026 13:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911085;
	bh=1TllGanXVH73F80DZR/lNmQbJ4n7E47IlFk2D039RDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yTEbnz0JsdbuzBy8wIpKmdg5fMma0tzuSAwDnqSjghntv6Jr1x+eTCL0qGfjMJBpV
	 nvDwqH5zkQt+xN0i1E0bMq/mTYRQwV6POmVyfCM/eJOtdDAFlTAIbXcewbmo1LrHcV
	 EGE/pNTcW33thpnE/EGmxZVJNvHeytNopU5jDVgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 325/509] drm/xe: Hold a fence reference while waiting for migration
Date: Thu, 10 Dec 2026 14:37:52 +0100
Message-ID: <20261210134031.965971761@linuxfoundation.org>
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

From: Bommu Krishnaiah <krishnaiah.bommu@intel.com>

[ Upstream commit 9380796af998e82fc9165ccd98c6876a1afddac3 ]

xe_migrate_wait() reads m->fence without job_mutex, while migration
submissions replace the pointer and drop the previous reference under
that mutex. A concurrent replacement could leave the waiter accessing
a fence whose reference has been released.

Take a fence reference under job_mutex, then wait and release
the reference outside the lock. This protects the snapshot without holding
the submission mutex throughout the wait. Callers must still quiesce
submissions when they require the migration context to be idle.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")

Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261120070822.3834209-2-krishnaiah.bommu@intel.com
(cherry picked from commit bf8dbfda7968df072e703d8742d6f53d733af71e)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_migrate.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
index f79d0047bec69..80e3b481188bd 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -2091,8 +2091,16 @@ xe_migrate_update_pgtables(struct xe_migrate *m,
  */
 void xe_migrate_wait(struct xe_migrate *m)
 {
-	if (m->fence)
-		dma_fence_wait(m->fence, false);
+	struct dma_fence *fence;
+
+	mutex_lock(&m->job_mutex);
+	fence = dma_fence_get(m->fence);
+	mutex_unlock(&m->job_mutex);
+
+	if (fence) {
+		dma_fence_wait(fence, false);
+		dma_fence_put(fence);
+	}
 }
 
 static u32 pte_update_cmd_size(u64 size)
-- 
2.53.0



