Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445216;
	b=UDGjuxqOc4CLATYVcIyi/IVrIlB45R6ojfjjuL/kuMpU1T29TJzm7k26908PLkDjGJlW
	 XSqIjdzmBRajLqDe+aJLlNhLXu1+aPpJozz7I5GiBRU/gP2vcteC9NAM3c3t5quKBA6Gt
	 Zbtw+oWYdA4TtxsRxaGH/NzpBMAictw1C2wkX8JJ9IGjnl3m+rtowNAPEbDnoWrrSrzjj
	 aXZzGXPtJK0Db+Tvy32u4x2UsG5de/XDPx+E4p4Y5uG9tK4zcMcoAdUMDK6Fz4OSQoXbr
	 J9LP8dxWaaTQwTqHLH7rC8AIHutOXhtzNc0o6fQEphw6l/DFmveoL+GLmgXlgf5qV0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NYcP2hcT5Z29nMXs3DfKZL9LSFOZJxprXxeG5cB3JAE=;
	b=SWGwlYCnylF4/GQfayClp5fvV9UjDkptiRy/i2Qqn4hrmQ+nbq3nsBwxACvJIUz0yu4N
	 zCFC0AdOVUhbWQOD3qnUp+3M8CZGU++BShn+x6Sqtm7zaQWXEEsuVS2LueJdl+halKf0w
	 wK6OOR+l0vbKbyqwPD4BFHl7MDE6WheGgB1wtcsugIHa44IZ85MF3VTlwBKst/blT/BGT
	 kS+J7KlycTYXAz5NVxbjIuG6r08bkL29gFiKn7KWU3uVuUymOWSkWcGpMXllD0srgjjYb
	 EW8AKrg9qVIR4YtzJLZFE6yDBDuKU8eyQ92hxvboTIGgZ7SCPYqgCPVUaXzsYzQvVpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMSlMc5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA98F606A31D;
	Wed, 16 Dec 2026 18:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pMSlMc5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0221F00936;
	Wed, 16 Dec 2026 18:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445216;
	bh=NYcP2hcT5Z29nMXs3DfKZL9LSFOZJxprXxeG5cB3JAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pMSlMc5csyvzodx00bBhTYzoU1VQhFncgdW82Ij654HypUp2xKHMUAdOwKvikSRXP
	 qum0kKpvbBtUDiw0mQh5ZI+u63+9a1yoCHv3D2zHDAiqDAjhIJA53tYsP1ykZz+s1e
	 GIttYqC5FRBH6/ChABvL5KoI2JFBUXgoQw46joMU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 382/540] drm/amdgpu: reject userptr BOs at address 0
Date: Wed, 16 Dec 2026 15:50:39 +0100
Message-ID: <20261216145256.863606422@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -407,7 +407,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_
 
 	args->addr = untagged_addr(args->addr);
 
-	if (offset_in_page(args->addr | args->size))
+	if (!args->addr || offset_in_page(args->addr | args->size))
 		return -EINVAL;
 
 	/* reject unknown flag values */


