Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382258;
	b=uTcixKfW3tKe/mDyG2HygDpmt0CSR485eobbjt33P8UwQuYvVr7qqgQ0z8O3Tl/mfGIv
	 kb3Cf+bfd+Tw1135V/9AS+aIwlQQc3w+nJM3W05WGBQqcRHuUYzKPunXddTMVVx63XjH8
	 UPhnkyBo2kGnZHpTEokamxj1jQoiPbWeiF9+GI9cmTUkQAXG9h2VIQbs9zb7um57UAD78
	 CaBMHqKCrLkES+QP2JUqm0dt0D14/K/iCOHd0XyN+1BaWf2baYboM0qyZlCpRjv9Q5WFO
	 oQ1O/RJ3IJLdVpoj3D1RWckgcVEoqP8Xpx3WGnT+rRsV84/EMM8qN1cvHNYAmLx0hYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tNqbZJIoJFsm64UsmTJghJCegoHDNLvRzXVrlG421K4=;
	b=KQzagI10GRoPal92P2YPdB+XXHN88x4Mj7IjQYkpy0IRa3alA246b523N83io0bwHgnr
	 SKCzekNErXvIGhEcApSYKNWgaC1B6skiNXswWPZRUwkCfBf7FU0zVxCybRTjqSfZrn6F1
	 pd+WPJ1kutLsrXPKU1RBEhTXJgk7Y0dkKq8YfJYU34ViPk8HIkRFZM7h2Fz6LrRuMoRAp
	 O5hwL+IvQcyCMvgtQCfnZHEmkpFUyGQXpsTk7LGdkAVtIYrnV+XOdCStrNc4QMmyfhCc7
	 uKEg1Wvjxn3vf+vBqN6xGBZSaqOnYw4vDw4sLT0w1+l5lrlkF3LHPYKYn5vccnQ2Ixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Cp/LaU7F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2071E606A322;
	Fri,  4 Dec 2026 11:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cp/LaU7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C60A1F000CE;
	Fri,  4 Dec 2026 11:04:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382258;
	bh=tNqbZJIoJFsm64UsmTJghJCegoHDNLvRzXVrlG421K4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cp/LaU7FOe3kzESTio0SHQvd9Qfn8H8YLQPWeBw4riNSDlzADri0xQ22n6Eyeb0KG
	 CNr0S9tLXKHk3OSMezXor9+VbvCMOGKIogbYdLGIQAZ2zI4vmx++2jHZDJxCX53icY
	 Ndcnwdja/MOQQQI/oZtYbe7+YR4r1y5iJBTXZYXc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <finpiler@protonmail.com>,
	Zack Rusin <zack.rusin@broadcom.com>
Subject: [PATCH 6.18 377/703] drm/vmwgfx: Erase the detached resource entry on resource release
Date: Fri,  4 Dec 2026 19:04:36 +0900
Message-ID: <20261204100637.870364895@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


