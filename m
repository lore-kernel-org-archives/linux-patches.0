Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383734;
	b=lsVhKYtnqxKV+RT8TMzFTJfHVYtNzWxwpWkCPOupKoRn2QyY0HcOVSTj4XXKfdZyiMvY
	 96lsgOttGjiVHoz4/hx4RB2BzaW77Zvn9VenUwg0TuTajE5Hte4tawx8ltrTHAZoig//H
	 +l+Tfo2XQUkEa6kDEZmrFn2NRgnAKfsyaz1SISaz/5vtpCo6DHs3uVfIjJukOV/cW0FO6
	 HYj9VTmuHTOr5eh8DXuvFtMDWu2IRwTiMmFe0whexKIQPsoL8JyEkGnThAdUYdHi/+AEs
	 x9bxeFmyNJovw+l7AHqOx2rAEwSDdfK2ioxgrH/yXrQbk1qciK7xYkEJvYZ9Bj85MRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2/XDH5KcBN7M9AtjL9cS8f4p5snYM6sJ9treOsN41rE=;
	b=qn4atBR/HGCiPp16c7SSSsoYwDM5aTe8o8rMMCEJTKP8J2/9feb9/IXO3LvHNiZRkGGb
	 SwE21kq8BuU05EOQQn0X4qNEX/hh2o1YFUQpb6m2aiGRC7l1xaeonCPE7/ZLvaoo3ONGL
	 NOO0tD8b1UxXUCsS66OotaoXzKiN6pKcawSa40VwaPecAD1RHzYtDj91xYNNb3COEXvv0
	 yQwH7UePzoKczVZc8pcgshJ2ayJGKUglRQm6asFSkb88ykGD+u+56lvvbVMaVH0e8cwIS
	 jEzCIB+IdNCDnxb8Q0jPdJH9052Aj3c9ro59haV1B3xdW3RmVQjlw6CV/iY481IMQrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a9ydHIJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BF8606A33F;
	Fri,  4 Dec 2026 11:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a9ydHIJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93F241F000CE;
	Fri,  4 Dec 2026 11:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383734;
	bh=2/XDH5KcBN7M9AtjL9cS8f4p5snYM6sJ9treOsN41rE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9ydHIJyLxUg6m0sY/fpQAffr7psj7UW1fjrzQUDPN1w3sQeEn1q6z7QnLGHsMvxT
	 9dBk6pypvgXnk3dR1pJkXwitDKbZi6FOZC9Ggc5oe68AiCbVGqMWsbWXx/mM1ofyZl
	 Tu18mGUeJFZjdJXP6ip0dATcUyF3elF+KCXxXvr0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <finpiler@protonmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 6.12 347/555] drm/vmwgfx: Erase the detached resource entry on resource release
Date: Fri,  4 Dec 2026 19:06:30 +0900
Message-ID: <20261204100623.216307014@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jaeyeong Lee <finpiler@protonmail.com>

commit c4b134969ce350cdd4e726b5102b85b8a2d6fad5 upstream.

vmw_bo_add_detached_resource() stores a raw struct vmw_resource pointer in
bo->detached_resources without taking a reference on the resource, and the
only place that erases the entry again is vmw_resource_mob_attach(). A
resource that is never validated, and therefore never attached to its
backing mob, keeps its entry until the buffer object itself is destroyed.

vmw_resource_release() detaches the resource from the mob RB tree and drops
its reference on the backing buffer object, but leaves the
detached_resources entry in place. Userspace can hold an independent GEM
handle on that buffer object, either because DRM_VMW_GB_SURFACE_CREATE
returned one in rep.buffer_handle, or because DRM_VMW_GB_SURFACE_REF minted
one with drm_gem_handle_create(). The buffer object then outlives the
surface while still holding a pointer to freed memory.

Any later surface lookup for that buffer object dereferences it:

  vmw_prime_handle_to_fd()
    vmw_lookup_surface_handle_for_buffer()
      vmw_lookup_user_surface_for_buffer()
        vmw_bo_surface()
          res->func->res_type		<-- use-after-free read

vmw_bo_surface() walks detached_resources before the mob RB tree, so the
stale entry is matched first. The kref_get_unless_zero() in
vmw_lookup_user_surface_for_buffer() does not help here: it runs after
the dereference, and struct vmw_user_surface is freed with kfree_rcu()
on a slab that is not SLAB_TYPESAFE_BY_RCU, so the memory is handed out
to unrelated allocations once the grace period elapses.

A sequence that reaches this from userspace is to create a guest-backed
surface with drm_vmw_surface_flag_create_buffer, never validate it,
release it with DRM_VMW_UNREF_SURFACE, and then call
DRM_IOCTL_PRIME_HANDLE_TO_FD on the buffer handle returned by the create
ioctl. All of the ioctls involved are DRM_RENDER_ALLOW.

Erase the entry next to the existing vmw_resource_mob_detach() call, so
that a released resource is removed from both containers, mirroring what
vmw_resource_mob_attach() does. The dumb buffer teardown path in
vmw_bo_free() clears res->guest_memory_bo before dropping its surface
reference, so it does not reach this code and is unaffected.

Fixes: d6667f0ddf46 ("drm/vmwgfx: Fix handling of dumb buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Jaeyeong Lee <finpiler@protonmail.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
[zack: rebased; dropped the v7.2-rc4 analysis note from the commit message]
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20260725143859.797134-1-finpiler@protonmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_resource.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_resource.c
@@ -138,6 +138,7 @@ static void vmw_resource_release(struct
 		}
 		res->guest_memory_dirty = false;
 		vmw_resource_mob_detach(res);
+		vmw_bo_del_detached_resource(res->guest_memory_bo, res);
 		if (res->dirty)
 			res->func->dirty_free(res);
 		if (res->coherent)


