Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435265;
	b=xauD7D73HOgUyaOIf4WDHCpaj3daYnlscHha2akdweGN6QXW+9NbyakZAGi3bIRBwrfy
	 hfA4S2APg8+1Df4q7GximElEYErVlgRMT6EZsLaODhUCXDjXBCFxhpIAkXLJxpwS2U+38
	 moIvhFug7SmpA6ZDNveCOjms+HHmzTiBApI3biEymGYGDJcvY4Ex2bChSHPe5gAWDsDME
	 vrtDhE66n7AHE/PIf13wxQQgKz35Lg3UVr0Hw5FgtcHa0eJrFZ44quUMRSxnA8jlrSh21
	 p+PCr6VIk43vII0C5o9TC+u14TejyXLvd70gjQkABYJh0ZYW0WciRfCDqrm51ERXbHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZNDdcZguEIsmYWe3q5b2GhbN/onUes/trBKwtva/o+0=;
	b=gdC4OgQFkGLiKpScnHf06aWhIcBry+MyMJlMS1OTl66QM8X496deAkFzQgOkOUgXU9Gl
	 yRSINJySFIdrODmkGRDHo+8z1fDkSABk+0Cl6WT8XbkmPjtmoKBun28Hk8k90yDZv0FM2
	 Ca2D19s3PuX88ARaM4d1MiMwi/QpksKMN78CylHTUE+WMKpHe83RUPoyz6x6eZTcW7vTU
	 dXyJ++tOZ7/vDeEOWSVwU+Dq195KxQY7aP5Nhjw5UYa2c44oMVoH0w2cvuxqP80PVsD1G
	 UORk6VpNSMb2B++sHtEv/XutNtuj+h3abQiZ7nRU9BfjmoCoWqkHv5SaEZcU7rMzPSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="WSVoY8H/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CC0606A334;
	Wed, 16 Dec 2026 15:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WSVoY8H/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 884E41F00936;
	Wed, 16 Dec 2026 15:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435265;
	bh=ZNDdcZguEIsmYWe3q5b2GhbN/onUes/trBKwtva/o+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WSVoY8H/DVM8ptX/Rxp3XW9p83Q+fev39dmE5DJhJ9Q5ashz4zYMU9kZ5Ol+MmPo/
	 JM0d11ZqC0emNS+6Re2QICSj5vBKM7eVWk3TzlPL7ey09CMJIWOf8nX289kaqmorfw
	 odvGOGdkgK7rKHr/d/9BG+GNSCTk1D9tiJq5CWzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kevin Wang <kevin.wang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0638/1124] drm/amdgpu: preserve userqueue WPTR BO relative offset
Date: Wed, 16 Dec 2026 15:46:19 +0100
Message-ID: <20261216145358.622809644@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kevin Wang <kevin.wang@amd.com>

commit e78ada799a1bb8b459054c0337e874cfcae80318 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c  |    2 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h  |    2 ++
 drivers/gpu/drm/amd/amdgpu/mes_userqueue.c |    4 +++-
 3 files changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.c
@@ -1201,7 +1201,7 @@ retry_lock:
 			goto unlock_all;
 		}
 
-		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo);
+		queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(bo) + queue->wptr_offset;
 	}
 
 	ret = amdgpu_evf_mgr_rearm(&fpriv->evf_mgr, &exec);
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq.h
@@ -62,6 +62,8 @@ struct amdgpu_usermode_queue {
 	struct amdgpu_userq_obj	db_obj;
 	struct amdgpu_userq_obj fw_obj;
 	struct amdgpu_userq_obj wptr_obj;
+	/* Byte offset of the producer word in the retained WPTR BO. */
+	u64 wptr_offset;
 
 	/**
 	 * @fence_drv_lock: Protecting @fence_drv_xa.
--- a/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_userqueue.c
@@ -72,6 +72,8 @@ mes_userq_create_wptr_mapping(struct amd
 		ret = -EINVAL;
 		goto fail_map;
 	}
+	queue->wptr_offset = wptr - (wptr_mapping->start << AMDGPU_GPU_PAGE_SHIFT);
+	queue->wptr_offset += wptr_mapping->offset;
 	/* Keep WPTR BO under eviction-fence control instead of pinning. */
 	ret = amdgpu_evf_mgr_attach_fence(&uq_mgr_to_fpriv(uq_mgr)->evf_mgr, wptr_obj->obj);
 	if (ret) {
@@ -85,7 +87,7 @@ mes_userq_create_wptr_mapping(struct amd
 		goto fail_map;
 	}
 
-	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj);
+	queue->wptr_obj.gpu_addr = amdgpu_bo_gpu_offset(wptr_obj->obj) + queue->wptr_offset;
 
 	drm_exec_fini(&exec);
 	return 0;


