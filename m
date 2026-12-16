Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435426;
	b=FS+croYOMW1G8iH/CCKw6tru3Wds6sdSH/TEbPhXKH+mD/KAN1UEo4/6ovnGufBRb5Y+
	 D9n5aUQV0/DGCnrv17LaBKngeuiXo3hRKY9nJ2gOeOYBy2M6ZN3iXm3TDBDOApItrYuJr
	 YVAW0c54zn5zFQzpgFxCrrnFBSw4dQX94RlfrLbEVXwRPD3z+gHUy0RMnKP+B/DxPR+eE
	 rPZC5P7txF97gfM9WXFvTnyaklvaSVuVAuPnNgHM1TmuLWYEO1eielVukbXWuS2kNU1Cm
	 29mCL2Cf9g95NcjiMtzxOgfIi+KQ74G1K15ymQLirjb3WXliEbLOtSaV6xWS+KCwECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pI7XgRIQz50Qq6j8THuG2KFKYLnSK/Agh9spB1kMhwg=;
	b=aSP5eQGsGcu7WzJZ9PI+Oud7NsE6mDKTCtDB3Z4tyCCz386Kn5UjbwwnHL2Qa73LUtuC
	 BUDYd3bjEKXEJbxJnr9bJ4mCD3JMpdMDkRMxxo451+cG/sGC+9Ee6FWrcepWGutMHSRt6
	 Wt6sJQzTBe9V502MCqsUgX3DsyZ2AbGl1dloopk/yy+g0iaEodoJvLiRHu6DyTXPOAL9z
	 H/b2Gfk+7cnp9BrnDVYQuoz9wTodmhLwyecnzHByOgabiEhIp0dqd+Kw8VtBOwM11eUkY
	 zf9J7FXR7bQVajT5FRkFDAf8j+vZoY/aXD5zEIunHE6wHTHhysjTznP4Z13l1IEM5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvfiuFTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52FA606A680;
	Wed, 16 Dec 2026 15:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uvfiuFTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9301F01562;
	Wed, 16 Dec 2026 15:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435426;
	bh=pI7XgRIQz50Qq6j8THuG2KFKYLnSK/Agh9spB1kMhwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uvfiuFTBUquJTSEcZKsiGXymC+H4FIZawZquRG25JRIDhZUQz+12dxfqEWldOXvhc
	 /XZZBFd1j4FJSad0/Vi+3vbQGJQoqcF+7Llq3yrqO975xlY0AQMKWgO4u5fAKtDz22
	 h/pRCpScRLEJEoeInc92bYhkzYS/E7pwqCc+lPlo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 7.3 0694/1124] drm/xe/oa: Use the drm device address_space for the OA stream fd
Date: Wed, 16 Dec 2026 15:47:15 +0100
Message-ID: <20261216145400.139042866@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

commit a2b96a739d0d17647607c678d61af7596725856b upstream.

anon_inode_getfd() hands back a file whose f_mapping points at the
address_space of the kernel-wide singleton anon_inode_inode, shared by
every other anon_inode_getfd()/anon_inode_getfile() user in the system.
Any code that needs to invalidate userspace mappings of the OA buffer
via that mapping (e.g. unmap_mapping_range()) would end up operating on
an address_space it doesn't own, with the potential to affect unrelated
mappings.

Keep the anon inode singleton and only point the file's f_mapping at the
drm device's address_space (drm.anon_inode->i_mapping), same as drm_file
does for drm fds. f_mapping must be set before the fd is visible to
userspace, so reserve the fd with get_unused_fd_flags(), create the file
with anon_inode_getfile() and install it with fd_install() after setting
f_mapping.

To keep the OA buffer mmaps of different streams apart from each other
and from GEM mmaps in that shared address_space, reserve a GEM fake
offset for the OA buffer with drm_gem_create_mmap_offset(), and move
the vma to that offset in xe_oa_mmap() by setting vm_pgoff, the same
way drm_gem_prime_mmap() does. f_op->mmap runs before the vma is linked
into the address_space, so the vma is tracked at the OA buffer's own
range, and drm_vma_node_unmap() on the OA buffer only zaps mappings of
that buffer. The TTM fault handler already subtracts the fake offset
from vm_pgoff, so faults resolve to the right pages unchanged.

drm_dev_unplug() now also zaps OA buffer mmaps along with all other
mmaps of the drm device.

Fixes: 41255b2f1e03 ("drm/xe/oa: Use drm_gem_mmap_obj for OA buffer mmap")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-11-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 87566a32564ac4f7547039d796ac90c28fbf0dc0)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_oa.c |   41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -917,6 +917,7 @@ static int xe_oa_alloc_oa_buffer(struct
 		XE_BO_FLAG_VRAM_IF_DGFX(xe_device_get_root_tile(stream->oa->xe)) :
 		XE_BO_FLAG_SYSTEM;
 	struct xe_bo *bo;
+	int ret;
 
 	bo = xe_bo_create_pin_map_novm(stream->oa->xe, stream->gt->tile,
 				       size, ttm_bo_type_kernel,
@@ -925,6 +926,17 @@ static int xe_oa_alloc_oa_buffer(struct
 		return PTR_ERR(bo);
 
 	/*
+	 * Reserve a range for the OA buffer in the drm device's address_space, so that its
+	 * userspace mmaps don't overlap with those of GEM BOs or other OA buffers and can be
+	 * unmapped on their own. Not granted to any drm_file, so not mmap'able via drm fds.
+	 */
+	ret = drm_gem_create_mmap_offset(&bo->ttm.base);
+	if (ret) {
+		xe_bo_unpin_map_no_vm(bo);
+		return ret;
+	}
+
+	/*
 	 * ttm_bo_type_kernel BOs are not zeroed on allocation, so the buffer can
 	 * hold stale data from previously freed pages. Since the OA buffer is
 	 * mmap'able by userspace, clear it here to avoid leaking kernel memory.
@@ -1731,6 +1743,15 @@ static int xe_oa_mmap(struct file *file,
 		return ret;
 	}
 
+	/*
+	 * Userspace always maps the OA buffer at offset 0, the mapping is moved to the OA
+	 * buffer's own range in the drm device's address_space below
+	 */
+	if (vma->vm_pgoff) {
+		drm_dbg(&stream->oa->xe->drm, "Wrong mmap offset, must be 0\n");
+		return -EINVAL;
+	}
+
 	/* Can mmap the entire OA buffer or nothing (no partial OA buffer mmaps) */
 	if (vma->vm_end - vma->vm_start != xe_bo_size(bo)) {
 		drm_dbg(&stream->oa->xe->drm, "Wrong mmap size, must be OA buffer size\n");
@@ -1748,6 +1769,8 @@ static int xe_oa_mmap(struct file *file,
 	vm_flags_mod(vma, VM_PFNMAP | VM_DONTEXPAND | VM_DONTDUMP | VM_DONTCOPY,
 		     VM_MAYWRITE | VM_MAYEXEC);
 
+	vma->vm_pgoff = drm_vma_node_start(&bo->ttm.base.vma_node);
+
 	return drm_gem_mmap_obj(&bo->ttm.base, xe_bo_size(bo), vma);
 }
 
@@ -1864,6 +1887,7 @@ static int xe_oa_stream_open_ioctl_locke
 {
 	struct xe_oa_stream *stream;
 	struct drm_syncobj *ufence_syncobj;
+	struct file *file;
 	int stream_fd;
 	int ret;
 
@@ -1905,12 +1929,27 @@ static int xe_oa_stream_open_ioctl_locke
 			goto err_destroy;
 	}
 
-	stream_fd = anon_inode_getfd("[xe_oa]", &xe_oa_fops, stream, 0);
+	stream_fd = get_unused_fd_flags(0);
 	if (stream_fd < 0) {
 		ret = stream_fd;
 		goto err_disable;
 	}
 
+	file = anon_inode_getfile("[xe_oa]", &xe_oa_fops, stream, 0);
+	if (IS_ERR(file)) {
+		ret = PTR_ERR(file);
+		put_unused_fd(stream_fd);
+		goto err_disable;
+	}
+
+	/*
+	 * Don't use the address_space of the anon inode singleton, which is shared with
+	 * unrelated anon files. Use the drm device's address_space instead, same as drm fds.
+	 * OA buffer mmaps live at the OA buffer's own fake offset range there.
+	 */
+	file->f_mapping = oa->xe->drm.anon_inode->i_mapping;
+	fd_install(stream_fd, file);
+
 	if (stream->sample)
 		xe_reg_whitelist_oa_regs(stream->gt);
 


