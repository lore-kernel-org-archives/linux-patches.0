Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440056;
	b=3MAWSn/H6ZeOIGUhzGLD4/l6wbVzNSXasN8ceOaKQdJ+zXtUvPv7ksi9Rv3oIsi7b9Sp
	 j9ygzYTlp1vgg986aOXwRTI7TvZfJfNTQbvFMoZiyOaFybv02L9onBsBbJ8rBcPHMXWks
	 UxdTYNn6ba7c7IuCHFa+30xSN6nutno6cp35nHMSBvPTu5gVn096wmoRoC5ofeAndTpJK
	 FuTfu5niD+UdMk8cvH1KwYHyAb67q5+A/3+tL1t75iILkszJZukQJrcHJU5U0/1bmdCG2
	 gY3dv1IIR0IpqcF+wpWWfZ9uSXTg6qSok1RXkPpL2zJ1IzYYQVf+2D1gtysq9ZkY9Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y+9Xc+DGmIowBIJ7HeqCQWhuYhlFWvK7wk5zx8BpJgM=;
	b=YKvFkPgTHb4SeaeTmgZbeoeAUJhoNwL5ZDwLQmubrzHZJzsfG6PA76O6tDF8L+TzbIz7
	 KVRfOT0jlcVu1LJ080neQ70LvsIW0o/CP99z7gHhFrljeViOc19zxld6x2V68mV+lCW53
	 7XcOQrsAtKzO9/ZdA/6RY6TIy5ov494HXh6ope6PRt9mi1ZxBEBhQcIjyrao86CMyZsmv
	 MngXA2NLTMDPmWL54suvTAGa8KTOLHzhaKgUt2iks+5+//5L/yA0Dwn/NIEYCaGbVkO1q
	 WHJOxZBzYE7/qFRC8bjfxY8SCBKK2Kuhkf6UnTvGwzyKCsHf+6GYXVkaC/bja8sGyKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fldmuHpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BE7606A31D;
	Wed, 16 Dec 2026 16:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fldmuHpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5031F00936;
	Wed, 16 Dec 2026 16:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440056;
	bh=Y+9Xc+DGmIowBIJ7HeqCQWhuYhlFWvK7wk5zx8BpJgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fldmuHpWSFOo++phDG3ijdo+3vrKnpFHsXrI4W1zZAxZwfWUJSvxKoSbUd5X++uLr
	 ghTYNyy2vPojyuryJrM8PgESurb7a5mDgrhYL+c/dWhzZfx7EqE3JVNMxg+Fufpaqo
	 J0CDLKLTYaSdGY2Z5v99p2vZfA4GF/zIob/8T5PY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kevin Wang <kevin.wang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 916/986] drm/amdgpu: preserve userqueue WPTR BO relative offset
Date: Wed, 16 Dec 2026 15:52:55 +0100
Message-ID: <20261216145350.932072839@linuxfoundation.org>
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

From: Kevin Wang <kevin.wang@amd.com>

[ Upstream commit e78ada799a1bb8b459054c0337e874cfcae80318 ]

The WPTR producer word may live at a non-zero offset inside its backing BO,
e.g. when the user shares the BO with RPTR or the queue buffers.
MES polled the start of the BO instead of the actual producer word,
so pending work incorrectly appeared idle.

Track the offset of the producer word in the queue and apply it
when computing the WPTR GPU address at mapping and restore time.

Fixes: 5fb2f7fc21a3 ("drm/amdgpu: map wptr BO into GART")
Signed-off-by: Kevin Wang <kevin.wang@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1e3f8ba397302173d1642805b2da535fe0717856)
Cc: stable@vger.kernel.org
[ sashal: Adapted the WPTR mapping lookup to use GPU page units. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  |    2 ++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c |    8 +++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -65,6 +65,8 @@ struct amdgpu_usermode_queue {
 	struct amdgpu_userq_obj	db_obj;
 	struct amdgpu_userq_obj fw_obj;
 	struct amdgpu_userq_obj wptr_obj;
+	/* Byte offset of the producer word in the retained WPTR BO. */
+	u64 wptr_offset;
 	struct xarray		fence_drv_xa;
 	struct amdgpu_userq_fence_driver *fence_drv;
 	struct dma_fence	*last_fence;
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -51,7 +51,7 @@ mes_userq_create_wptr_mapping(struct amd
 		if (unlikely(ret))
 			goto fail_lock;
 
-		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr >> PAGE_SHIFT);
+		wptr_mapping = amdgpu_vm_bo_lookup_mapping(vm, wptr >> AMDGPU_GPU_PAGE_SHIFT);
 		if (!wptr_mapping) {
 			ret = -EINVAL;
 			goto fail_lock;
@@ -65,10 +65,12 @@ mes_userq_create_wptr_mapping(struct amd
 	}
 
 	wptr_obj->obj = amdgpu_bo_ref(wptr_mapping->bo_va->base.bo);
-	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE) {
+	if (wptr_obj->obj->tbo.base.size > PAGE_SIZE || !IS_ALIGNED(wptr, sizeof(u64))) {
 		ret = -EINVAL;
 		goto fail_map;
 	}
+	queue->wptr_offset = wptr - (wptr_mapping->start << AMDGPU_GPU_PAGE_SHIFT);
+	queue->wptr_offset += wptr_mapping->offset;
 
 	ret = amdgpu_ttm_alloc_gart(&wptr_obj->obj->tbo);
 	if (ret) {
@@ -76,7 +78,7 @@ mes_userq_create_wptr_mapping(struct amd
 		goto fail_map;
 	}
 
-	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset_no_check(wptr_obj->obj);
+	wptr_obj->gpu_addr = amdgpu_bo_gpu_offset_no_check(wptr_obj->obj) + queue->wptr_offset;
 
 	drm_exec_fini(&exec);
 	return 0;


