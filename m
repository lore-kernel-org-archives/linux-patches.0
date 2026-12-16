Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439025;
	b=hENgYOKDBolBkuMkJJ/uerOwlNVKUCZmDLy9EamWGknlECSDXqVPszAXsfRDAmN2vtIT
	 wRvLe9jAEKxzmTI/go8qeAUXHxrqr9qOgz+q3b8cH+BBvq3ifACfq93+dhSS2zffchms/
	 kXp/uFscZWXnironJ08x6MvLSYBkGGfiXpv0wIn6k4ZYhcwygP4PfRFNTkwB4lFHCblDT
	 Bh7I8cLTMMRA4Mr3kORffzb3vxZvIfR7ojwaqWkMHKn5QeW2Chb+upSnaht4D+fLtxu/R
	 Jx3HvPI/NIgtLveOLnQzvXMz0YMvufYXA2Bk4/L2AMi6j6iLH+zQdrbcHWdVMa65Wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439025;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HRxIdlv7vzYLBj4+g3Ruj5sPWZVPuaKiNRUm+bF10RI=;
	b=KW3ywLxxKskJAU6Reb9aDq4mxwh2wwgIuFtmdqOz9XCvpvbvdQhisn7vsXXwXcF/0yfy
	 ykNzaSAJs1/NaYLbrA0ospHrkuoxgmxpWW7I33NjmmlcknAaG9gtJLpKFvpkOATkcimoS
	 VE340HWTOO1Q1BHLl6AGmzUcim3s8tLTbeaNp79ExPi8ToXzW937sE5O8VdPizh6HZyzS
	 VENF5TwRHabXCm+JyMSP/03bHgrM64gkbkJ0SMJjHmT1EHSBISiMtPuwdTfFGibMy5w6o
	 /1orrvXp5vjRmIFNMEvxwqaVxgYd9AVUiA/9kH60efoUzzE9U7YIMe+nl1rgiiInC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1B9g/Wq8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC161606A31D;
	Wed, 16 Dec 2026 16:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1B9g/Wq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052FB1F00936;
	Wed, 16 Dec 2026 16:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439025;
	bh=HRxIdlv7vzYLBj4+g3Ruj5sPWZVPuaKiNRUm+bF10RI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1B9g/Wq8lhBlVjAIvN1q/RkDiY48Dbyx+Gv9hjhx3MaMwBRSeVNqMG3HjsDWpGFiu
	 5pUMtCOJ7tIem4b2MDxVr4btqSJ2b0Ma+RvWN5X6qq4efbijHKYvWwN8APxpQn1Ot1
	 VMZYjepMELDIhnnXJ1EKiJs8D/ftjRx6hW2PLLBs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 550/986] drm/amdgpu: reject userptr BOs at address 0
Date: Wed, 16 Dec 2026 15:46:49 +0100
Message-ID: <20261216145342.127283526@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -526,7 +526,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_
 
 	args->addr = untagged_addr(args->addr);
 
-	if (offset_in_page(args->addr | args->size))
+	if (!args->addr || offset_in_page(args->addr | args->size))
 		return -EINVAL;
 
 	/* reject unknown flag values */


