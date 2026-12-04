Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382334;
	b=Dr5BhM0zWpPw6A8w3LwvpGJJc9IqQyt+0K2KLPPLpc+JY7NIxuoGg4jUr1ep5al8d7s1
	 nCtujbwE/oUxAIia9DElQUgkWeRhPOCXufqBV6KAi7hN88QFR6Sv5blKLRnD1RXYznomx
	 wkxEoTHPEmqaUVH7W2ey+aXVeloZK00LsePm2Eb8R7Sauaim8EFKvstnikhNEVdQv3Iqx
	 jBEvqZM058hhHcdl5pQXE3pwF08n+reK5CFCnms5NnofVj8QemVaHIwt4qitNlINJGqxF
	 /boQRBWcKn/FFFauvT3ZWfBbdeCBaGdv8vspYNPxui30SBhbfNVUEt2M/QhFT9qNEaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6yx/Y8FVfS4tOPHL2qicczC/aMMH9+HQlrbo+EJYrWQ=;
	b=mK4tMjgWqt/ym+GzxXihpdUyW6NXl9YMKvnbrYHkwbJHBDuszCBZSX+NtjUlIC90irz6
	 w552MpoYgvB0UufOAvC9XBv77W58Nf5o/EqaVR9lVOuOW2/lYPeXVI4zAQaavxKLmb7Ny
	 D24Z9Zk7AhxyBd/uHBZQF3gCE7HyTcGf+IXWFdIITzdSdmm7G0fbwnjZmfTCekii3cy4g
	 yvXMAA3gA8O6OxnRi8rzXCnac1HjR7MuDktlzGN5RrZWhFVm3QCH/RW8sA3aP/YzHU/3R
	 57MfvwALhrCd4q+EfvtHIolR3AYqRowkM8rQV96fA/4UgKJU59Eg8NwAnTIX5Z65wkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xB3BWJez;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63370606A68D;
	Fri,  4 Dec 2026 11:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xB3BWJez
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5101F00A07;
	Fri,  4 Dec 2026 11:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382334;
	bh=6yx/Y8FVfS4tOPHL2qicczC/aMMH9+HQlrbo+EJYrWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xB3BWJezBcPbo71ErKhnIXQu5fjcnP5rAdaZTKM4gwNMfUCSxkPzpv7yaqjMGVY/I
	 NbKbl6Y6y+STv3LRbByyRs9oTWHP3CGaORoqj+4Hs035sStv/g1wKey34iIj8B+Ov+
	 go3IJjGj9UYkBdi5fDWFfXFsx19n6YQSa0BE6TV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.18 368/703] drm/vc4: Check for a validated shader before reading its thread mode
Date: Fri,  4 Dec 2026 19:04:27 +0900
Message-ID: <20261204100637.600129532@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

commit 15da41dff1f66a389d238db60a1c19fa83582d07 upstream.

validate_gl_shader_rec() reads the thread mode from the validated_shader
of the FS, VS and CS BOs before checking it for NULL. A shader record
pointing at a BO not created by DRM_IOCTL_VC4_CREATE_SHADER_BO has no
validated_shader, so userspace can trigger a NULL pointer dereference.

Check that every shader BO has a validated shader before using it.

Cc: stable@vger.kernel.org
Fixes: c778cc5df944 ("drm/vc4: Add fragment shader threading support")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261118-vc4-icache-workaround-v1-2-5b8adc2c84fe@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_validate.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -822,6 +822,9 @@ validate_gl_shader_rec(struct drm_device
 		bo[i] = to_drm_gem_dma_obj(exec->bo[src_handles[i]]);
 		if (!bo[i])
 			return -EINVAL;
+
+		if (!to_vc4_bo(&bo[i]->base)->validated_shader)
+			return -EINVAL;
 	}
 	for (i = shader_reloc_count; i < nr_relocs; i++) {
 		bo[i] = vc4_use_bo(exec, src_handles[i]);
@@ -842,7 +845,8 @@ validate_gl_shader_rec(struct drm_device
 	}
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		struct vc4_validated_shader_info *validated_shader;
+		struct vc4_validated_shader_info *validated_shader =
+			to_vc4_bo(&bo[i]->base)->validated_shader;
 		uint32_t o = shader_reloc_offsets[i];
 		uint32_t src_offset = *(uint32_t *)(pkt_u + o);
 		uint32_t *texture_handles_u;
@@ -857,10 +861,6 @@ validate_gl_shader_rec(struct drm_device
 			return -EINVAL;
 		}
 
-		validated_shader = to_vc4_bo(&bo[i]->base)->validated_shader;
-		if (!validated_shader)
-			return -EINVAL;
-
 		if (validated_shader->uniforms_src_size >
 		    exec->uniforms_size) {
 			DRM_DEBUG("Uniforms src buffer overflow\n");


