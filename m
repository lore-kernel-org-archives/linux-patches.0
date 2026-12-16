Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435268;
	b=AhsM98HBQr0T86Ph4uA6kTzy1Ohq7vr1G9Fh3LjRKUEdaHL6hHn+ZbqOWW9hS2F8nOq9
	 8FfsLZteyDIX6H7D8kqEpDQW53aCNsfQBgIjPiXOMPbSp7g1rix9baWePNY/PHvgohjfp
	 trpnsfw5B5hhTHhsjsDU8yX+6AnFapwZnGc+ANUTIVC8eFfqWdj6jRIVNDr0Z3XZy1JO9
	 HB3ZyTo7iVQ+NXksEAUwlHIxAQfVKHDrFgkADs2svr7Mjss69EtAm2Ki66ukhmS0lrTJx
	 LFRCEhqsgOMhQ3skUk/XacFY4iIMpKRSryPs2u7Q6KKu2ONCSARephCVaKVExBEQe1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Evr7FqvHMzmgwfnWy9I3IOFUSrxU1gu0CFd964T3aL4=;
	b=Qb1ohYCF9s00uNaunskXEsSpsdta4repY4O8KGKQPL0WVllG4BcYhHOllVHIfdumN2Bt
	 IaBilqtafuUl5rQM8BgS8DU8MPmmdtSDJoJZECK3tFNMSCnqwZjWwj2jkrs/6lwEy9nhW
	 FFfteTMFAFWedlug2E3pJukHMeOahQCgt9xIzckY4EEWyBjigqimwTNLpjuCH3GoZG1Yd
	 KFXhbb6jCn1ty8JXn3bMRiwvln5mfz+x7wE8BO/7pmro24Cy7cfnZwRDi2JUHCMvQBNBc
	 nu4TOA+BgjQE/QoyxEYJw8PYFSNdQgwkNjAIZkaC+PoRQVIcfk552rs3yq02/O3aGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PJrm8lqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC817606A31D;
	Wed, 16 Dec 2026 15:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PJrm8lqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0A11F00936;
	Wed, 16 Dec 2026 15:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435267;
	bh=Evr7FqvHMzmgwfnWy9I3IOFUSrxU1gu0CFd964T3aL4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PJrm8lqA/dd8CDAb9bjly0jKh0mdh0kHt6yqnTPlWPTyJ5cLYVD2Xh5aayebZOdR1
	 r8QHMlsesiSFid9lMsz1I6srDt+UH3web280yZnURegWN+E7OT8oIUjnbdyGBKOhFB
	 dLOyIsGu+qVg0Z3v/dSTBFJSTo8LGWMZS/7C1Aes=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0639/1124] drm/amdgpu: reject userptr BOs at address 0
Date: Wed, 16 Dec 2026 15:46:20 +0100
Message-ID: <20261216145358.650331375@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -542,7 +542,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_
 
 	args->addr = untagged_addr(args->addr);
 
-	if (offset_in_page(args->addr | args->size))
+	if (!args->addr || offset_in_page(args->addr | args->size))
 		return -EINVAL;
 
 	if (!access_ok((void __user *)(uintptr_t)args->addr, args->size))


