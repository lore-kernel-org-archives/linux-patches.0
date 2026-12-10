Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912359;
	b=c2ulM6yCYDy0MDYTE59gKzf0r/baEN0tS0CYyoPNRvGkOUo1hBbIB4aDYeF4ROZrks/D
	 6pgJyqL1BvLoTi/f8EezWgDGym4Eju+3VSx1nngMZEg5+xVtdNvLOKFMDczyDgnjf5hVI
	 ZX+K/7N6tOS6Wj0b/E3J6sPjxuArYw8i39LYSpLFBfOX7AkQRklYx5J+x7PyqNYuVhNl4
	 yGDCbXWSYVEbKycB0Cp7OvY3h+6RjijxA3vVvgE+2eri60p5zwCMChl2a68pgK/VQOVAN
	 14sNSH8KjT2jX9kMltYno/DTV9TjEA8guXOecWHzANdTOCWDijpR9nws8Kzf5eCqrdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBRr3NhSNquhB+DiREGFUoHsxpmct7pFcmIteP5wJpU=;
	b=dmofgMTxvF4aAbLOGJH3QkUblVXh9mkRPxghIumz5X7SFXvUQQRrwFfHC05JuuwGvTGM
	 HetLahsvyCopvd1VvwUsZFtomfjmRknLv0G5Q3sniUHHG3LgZ0I9tjEOJMJeNWOWYymDw
	 458I0Pk6ONZ5w/prBWHLOZ3XhVjHdZHOqWYOEDt5MFyfiiQygf5YOg++wxAdkhBsyxrj0
	 xnaVohAleHe5lNoRjzOqI08wZB2GQ3h+ktWOGLRkaI/IiJ/5hFOYfZhq/dlj10m7H0TDh
	 xW7RANTQ8Wz1F7vCCr77GrrucwnH90bReHxu5HRUmpS7ErekMEVsFEul9epeEMl9Cww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nI77M2Ti;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB71606A31D;
	Thu, 10 Dec 2026 14:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nI77M2Ti
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B32FB1F00936;
	Thu, 10 Dec 2026 14:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912359;
	bh=CBRr3NhSNquhB+DiREGFUoHsxpmct7pFcmIteP5wJpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nI77M2Tiic6TgvrZGW3wCD+e8Ktc1m0YtvkqwV2L8xjYWxgrQHPqUv70iwdgFstfe
	 qdIpock18w6Snd9SsnuQBFZTRUj14zGd2U8VZDym5L3Z6HM00UZRH8lsiS3ZcdWTqq
	 q43e16kbOEqjMXl1+i3H9IYjh+PLXyhwTGNlPU4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matthew Brost <matthew.brost@intel.com>,
	Bommu Krishnaiah <krishnaiah.bommu@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 286/588] drm/xe: Hold a fence reference while waiting for migration
Date: Thu, 10 Dec 2026 14:35:58 +0100
Message-ID: <20261210134039.420181867@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 36e163222c2d3..829de7197892d 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -1832,8 +1832,16 @@ xe_migrate_update_pgtables(struct xe_migrate *m,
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



