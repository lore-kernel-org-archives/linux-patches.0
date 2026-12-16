Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443563;
	b=EZnQVveLEVRSOq5jjVG3FeewcSMwRCwJMl1m1r4jH9lU6SNrhfLDXpwdgAFizt1MFEvW
	 S/HbtDKIri71W3BcoDpHTpkiI4JqZMJLuyZvdzbybgc4Ib6EdAjwDsNr20PtXCV0bK1Fb
	 VoMDZ1v8Fs/F2gTzS0AVebDsNn5o6dgxsMb3G154V3B5MqjHhTEBaurwEwv91GXR5d0iz
	 jpSY+R2qrITM5GhBYVcAf8xQEfuKjcYibP46zOP3YTQi1SQfcCSposcwx6Rw7OXI21tYJ
	 B3jq5NLgttd+Q2NIcoFw4e5Z+B2GE/LHAbtN2h6YeG2yAI/pvp6IylqCVpvQ9jqU2rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UGk4B8QqmC+/tZvmYzD0t6yKxU2fsBsvjzvnG+5xq44=;
	b=XqiaTRCjNdLmf0BkEht3+++ZiUmJi/SPcuxHfS+UXxwpJjAjfvUE38Y3JeONPHQbx3xi
	 FmkBGq1INII0+yQ9MK1LG7wF3C046S5kQuVnRyed5F5ty82EQ+d0+XoKc6TvHp1EHbSpx
	 R0bb5C8yop5Yl3Jhs3+hBJTRJmjUgojRAWjzb2h2uSCXH7b2HthltNE7iuoQ1Rt3QVjpI
	 ebl8yFmgB/vI9AO660viv7intHI1T1JdTHfftcyhj5rwH4EDB1GUWvAzhKn1sb4hZFgdE
	 NFsivX8FRAjtrUajwXveAuf4LHXgMVCFnDU44b243xxSzFRZoGfL5HBDquzQhf6I7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTEm6rMM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD25606A333;
	Wed, 16 Dec 2026 17:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JTEm6rMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7252F1F01562;
	Wed, 16 Dec 2026 17:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443563;
	bh=UGk4B8QqmC+/tZvmYzD0t6yKxU2fsBsvjzvnG+5xq44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JTEm6rMMzE/tJa+Vu68ZP7YaUEM4X2muHImx5lfd1/EOHY+QU4xOSh6YxcUsaexlS
	 P25kA59sfeqbC7JIFn7SqE7aW7wgq8TutUAqtpThCGAHkNEYYBfKn64NqerVTIO1Ww
	 mMj/+bBuZGf8oViPHI5kH8cpkSNkWV4ufuFkzZKg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 430/631] drm/amdgpu: reject userptr BOs at address 0
Date: Wed, 16 Dec 2026 15:50:06 +0100
Message-ID: <20261216145305.427186174@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -412,7 +412,7 @@ int amdgpu_gem_userptr_ioctl(struct drm_
 
 	args->addr = untagged_addr(args->addr);
 
-	if (offset_in_page(args->addr | args->size))
+	if (!args->addr || offset_in_page(args->addr | args->size))
 		return -EINVAL;
 
 	/* reject unknown flag values */


