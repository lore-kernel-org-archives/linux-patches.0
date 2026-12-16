Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441640;
	b=cMX38vkGKsxY/qgU/gYIUm0VKMbuFkHnUX08Zytgqrv6sgCPB5F0Uxq9iro0IoifuSwR
	 6n1ezDYLMEiFDClR2c5UGIowiYdBRPfEmxt/Qib8c0scEJ8Tg2btEU2ZYxGMy5DFrCmjs
	 71P5iOKC4FXGvDBuaphF5RMNl/Ruy5EfIduYpyZ0H2Xhfh7DLma+w33r2KhgcWHtg9+qG
	 KVZS0+o3MRFHSPhDE5pEfb67NPpqIe+MC9T2eWDIIXsQonrrwmns0GSL8G16bZJqTrO2E
	 6q0+DdJ9Q0e4UF8bt92FONK+N5u8/CE7rY0M/J7tFe1lUG1loPJdKLgpSnc50FQj4hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5i33DadyiHzyBzLCftL7fAbLbAvjaJpy+6tejR2fiPo=;
	b=gm8V3jjqk84FeIoXDHCAq2bbuK8ZrMFEaPlyoGDy4DOZ9jrGtJT1DWKolGry6CGLf3bc
	 3x/utjkcg+XEXssuw+Fq2HbcBLG/siVS0h9BJj8ArHb2U3FBYGbxdrX0LmFsSu0wzR8Ys
	 UEFNtDzMf0l3TngCAS9aDLMzUsarFJCuKfo2Erq/sloyUA5vBOfGOhN4B58xcR5YcpFon
	 C3KbgQmiEAtbb+6PrgAlbrFbyn+sJ1g3DCZPL/xHSCJwj/QnB2FEFcoE7LfFY6+Ywpdw2
	 fAcC/6amXww4aXA7OVNRi9HsshcBc2XLVApi/rem2fcR3rf6fiaqkiosBSGKvcsBPqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hf8gv3C5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB73606A320;
	Wed, 16 Dec 2026 17:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hf8gv3C5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB4DE1F00936;
	Wed, 16 Dec 2026 17:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441640;
	bh=5i33DadyiHzyBzLCftL7fAbLbAvjaJpy+6tejR2fiPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf8gv3C5H4/9m98UI7H7VOKjAFarkEHPva3N8/dPR8qnOVkG0EWevFDE5M+zKubXG
	 DZlgnELKZMgyEZrcbMTsNyhcFhVLWLElk8x9Hv6LOu5rvBRBoNK4wSiA3LSEPpufL7
	 XNLqy4QyPiCDcXxUOjKtN3b0KBGTkRAUVlqZkZ30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 495/747] drm/amdgpu: reject userptr BOs at address 0
Date: Wed, 16 Dec 2026 15:49:25 +0100
Message-ID: <20261216145319.320202011@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jesse Zhang <Jesse.Zhang@amd.com>

commit 969fb2be04314c2d0f9071ab511d8ab71035cd05 upstream.

amdgpu_gem_userptr_ioctl() accepts a userptr at address 0 and registers
the MMU notifier for it, but the rest of the driver treats
gtt->userptr == 0 as no userptr. amdgpu_vm_bo_del() then frees its
bo_vas without the notifier_lock:

  BUG: KASAN: slab-use-after-free in amdgpu_vm_bo_needs_update+0x5d9/0x6a0 [amdgpu]
   amdgpu_vm_bo_invalidate
   amdgpu_hmm_invalidate_gfx
   __mmu_notifier_invalidate_range_start
   madvise_vma_behavior
  Freed by:
   kfree
   amdgpu_vm_bo_del
   amdgpu_gem_object_close
   drm_gem_close_ioctl

Reject address 0, as KFD already does.

Reviewed-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit e0bbd4360522b17a66251789d1d158ece22325ac)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c
@@ -447,7 +447,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_
 
 	args->addr = untagged_addr(args->addr);
 
-	if (offset_in_page(args->addr | args->size))
+	if (!args->addr || offset_in_page(args->addr | args->size))
 		return -EINVAL;
 
 	/* reject unknown flag values */


