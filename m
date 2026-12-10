Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913200;
	b=tC2FVaob/NGHVD4FvV12Kw7lppYaEVQEeZTPaOjg1r2IdeRS9l1pZeanEjmeIFBLv3JA
	 86xMcuL5+4fOLgBD+/ZRH/8AXQ/6NPu8JpMcvfDsz/1V2lRY5UaG/YaMe1Xw9JgGWxi9z
	 wj8ujPIc9WT57P4KJC4GIB5n+7Q2md6Kwa5tSYpS7F1aLUzSyS6+wtw+hoU40xaOSbl/H
	 lZ5CpZn8dXrqHlfqfb0CSyhKDcZHBI+EQ1srsa7WgbURiHIqhiPNufQq32WVNtNFbmnYZ
	 ItnHTeWLEXQGqpjK3fSy28zjcB+pfX07+Wb0O7RU2lJ5XJ2JnmfWNUFRUOJiEfVyBVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4PwGQAhrmdi+2is7NiNVpakw/C645vArhpvgQwE+b24=;
	b=tLX72oEmAPYhuCcmg/Tt+GODSxcciXhk3uqP40Ky72ePXFBYW94xWXiJwrJdduhuhmXL
	 1a9ZPTeOdv0Wn09K18sz3orjYY4DBGMxloPdjnJT1aCqus+6eLRPNycGW6rWJRIhm8Aku
	 hJyoTR6T2TIOkxrjKz7qFA07hAafED4xVOs7MOv9GsiLmkeCZX+5A+hEsF6d6wTrJa3lK
	 oRdU9WqBZ8cLs6v0SPEace44P9T50btOTE+/fT7fDqP0bJN1OxAXng8ZCiAD5IZ1h60BX
	 lxqTlVwTKm0mkpetKPolG5nqD6knzyAYGOI9hBfTk6EXmttxFf9LpoiwdP7+epUTGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I86obZCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57F2606A327;
	Thu, 10 Dec 2026 14:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I86obZCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1A071F00A06;
	Thu, 10 Dec 2026 14:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913200;
	bh=4PwGQAhrmdi+2is7NiNVpakw/C645vArhpvgQwE+b24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I86obZCT8LHRLeZYMpiuzmk4yt0djLdwm2P4r2r6394vYAEciLUFf9DF3X6J5S3mK
	 bkxvJcUq7WcCYpoSl8oU23LUJXp2cUhw12wPD7Q9ymfNu4EJQx5zbh9KptwtT052ux
	 dlkxUdN3xiqqEhfemv4fqOsG+kDq2SejqAnI8UC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 428/588] drm/amdgpu: wait for tlb flush before freeing BO
Date: Thu, 10 Dec 2026 14:38:20 +0100
Message-ID: <20261210134042.827888141@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Benjamin Cheng <benjamin.cheng@amd.com>

[ Upstream commit 11f1080ba1bd3df2b2539dab878b3e2a0a89681f ]

On gem object close, we previously only attached the fence of its own
clear_freed() call to the BO's resv. If an unmap of this BO happened
prior to the close call, clear_freed() would be invoked, leaving
vm->freed empty, and no meaningful fence to be attached to the resv.
Because of that the memory may be freed before the TLB flush is
complete, and give a running userq potential access to a stale
address translation.

Fix this by attaching the last_tlb_inv fence to the BO's resv.

Fixes: a1d201e16940 ("drm/amdgpu: enable GFX-V11 userqueue support")
Signed-off-by: Benjamin Cheng <benjamin.cheng@amd.com>
Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit ab88e18030a1f2c340f64172287af19d1a48d3cc)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
index c80c8f1e008c5..c2d8a34f891bf 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -315,7 +315,7 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 
 	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 0);
 	drm_exec_until_all_locked(&exec) {
-		r = drm_exec_prepare_obj(&exec, &bo->tbo.base, 1);
+		r = drm_exec_prepare_obj(&exec, &bo->tbo.base, 2); /* clear_freed + last_tlb_inv */
 		drm_exec_retry_on_contention(&exec);
 		if (unlikely(r))
 			goto out_unlock;
@@ -346,11 +346,14 @@ static void amdgpu_gem_object_close(struct drm_gem_object *obj,
 		dev_err(adev->dev, "failed to clear page "
 			"tables on GEM object close (%ld)\n", r);
 	if (r || !fence)
-		goto out_unlock;
+		goto out_tlb;
 
 	amdgpu_bo_fence(bo, fence, true);
 	dma_fence_put(fence);
 
+out_tlb:
+	amdgpu_bo_fence(bo, vm->last_tlb_inv, true);
+
 out_unlock:
 	if (r)
 		dev_err(adev->dev, "leaking bo va (%ld)\n", r);
-- 
2.53.0



