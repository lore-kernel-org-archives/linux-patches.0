Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914496;
	b=Y7xgodqIEiT8HmMNUG3vw4qhpdbaAmvKzqVN0H2RasIHW3m6izOriEZHBV3e9wns+2Ol
	 r0CHe8vnfDSOqBf9ftRNy3PlSTrqmAwrI2BxkPfQnqRdSxoIyRZxKhnAeXX50mIoDcVSz
	 XjyiamUXnRu8kMGlkJ2940C4+qhRMo+b2yTcbzKV2DkMyoajpUvqhYd100Qv70Raw5Ecv
	 fWAw936Ko0eNdhGgh8YF6fHWoZCTflhn9/yD3uXN/Q5hDo+OyyGuDP3YUkLUakSQ3D3tJ
	 brO1gvVrhB4AKkauAEtdaqC3EgK82Lz71mxKGM0k1yqbo5ZO/pFx7+ajex7SG62wMvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bhOyc2RevXmV80T7atbo4acJuYeds0Y2+te8zeevRRs=;
	b=SVnImq4ux/dd9Z/3ogu49khORptCKR728R+o11a5pkcIJu8NFRHqKLJcl49N6WsN5zYM
	 6CW1jvDKX5A7h4KMLh0Ea78YQi3nNRLtWdrj0LJLz1d+GXHgtG4SFpbIfbxr1zQ4T/iKz
	 ss6fpFmvqsUY1pdQIj29Jrz9qYDTC5iIqk1aQyduHz3zYSULzkSW5qaU0/tvFX1ivc98L
	 L2QUsyaWRwvP1PqGMQsmxTFAhegJ9/Jn3GGAimTGXXVhlyfhvkhoADONhxLy1WNvMX2aQ
	 NX4MH1vBBf5UtVNEZ7MSVK+4u0MHLGKps9H9OATo5BUYI7fJ8rhYd3TSxuM3al/13pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gPBVH1uY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDA0606A31A;
	Thu, 10 Dec 2026 14:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gPBVH1uY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E016D1F0092B;
	Thu, 10 Dec 2026 14:54:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914496;
	bh=bhOyc2RevXmV80T7atbo4acJuYeds0Y2+te8zeevRRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gPBVH1uYvPOsRsozFdQ3jCSwcllWqsObCGaaLgIdbQEUNiCCqaFdQOQb25oHWt0Lp
	 mZHdOd9iIHRq6A7sb05KDA6Uolxvm0eAV9lF6Uq6tQKNIOOHNPcAAJQ3Clepwx0IJP
	 7UsVosTYgp/Rv2ihL6AKaBCt4WxZkyv97oRfG420=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 288/592] drm/xe: Hold a fence reference while waiting for migration
Date: Thu, 10 Dec 2026 14:35:59 +0100
Message-ID: <20261210134039.753543179@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index c2da2691fd2b9..f974c33fd9549 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -1540,8 +1540,16 @@ xe_migrate_update_pgtables(struct xe_migrate *m,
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
 
 #if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
-- 
2.53.0



