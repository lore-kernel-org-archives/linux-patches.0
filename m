Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383712;
	b=Slrk30jejjGpiqD8OVSKSQxxKVHsBkGml7kXSO1+QqCqh7D2MRaO07vyquegXVza6zhh
	 ijBKCr/+sg516q2qQYr8+mqRfbFGJZSx+DyVJcY2B44OaHU9wT6ZFivHgcp1A8NLOD6PJ
	 KKK7oKjGFqG4sriT0hYdrhubA2Jl43inDHmjx5sd/727dmQPGHvW8xbGer/C3oAHajhZI
	 xeHV6B+IwOswet1MNhZBqdaqmMbzt6zlUnHBlo5Nk4x21Z7nJOpoxVwjHjJ3QHYoP2VOL
	 PWgPqfdrOZo0l9t8fA3wetKW9nNeRZ4fUbkBD6sD9Lgkd/4N0yOlJ3dA5Gn0rwBUaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+kZ7FS9l94ANRmrqVsFECpLvGzNc4eJ4kuG//cslByA=;
	b=cGGCPy+rYuLkSSipQzmTfIgr8gwyLMNpx1QQU3xUmij5aSTQpt/A8FNDHjIgC/rkT7lT
	 qAWgwk84l/68nIn6ROD54EvZ0IYGPN/TvIVC89DI01DyQNx83hiqJx0BmxXV+JSWkYLhI
	 +RRWzd8kUPI1BbHyBOo7gfv9//e9i9YFLiQJLXHZ6FdKpFfTsBC86Ny9d7jG3BNJay7D5
	 OKdHp7Elt0Rh3iSunlema9B9GGt/5ZvUfnz5NcSB+st+wWZHQ9PP2ipE6PPhqcrR8pzXg
	 2Zs14Ew2NAXcW/R6PhM7J6xmn5yVsciX+lQ9h58JBg1WuqLoebElLUCidbY1Umg/7eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BvfrQHXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1786606A685;
	Fri,  4 Dec 2026 11:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BvfrQHXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C455B1F000CE;
	Fri,  4 Dec 2026 11:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383712;
	bh=+kZ7FS9l94ANRmrqVsFECpLvGzNc4eJ4kuG//cslByA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BvfrQHXX4cPdep2N6qmAnmoj8l+XrxkCQRwd31Y7GisoCrgn3dCz8e//xA02wJa64
	 82BeEvtM7dpYBliktfeaD/XRnuEpEFls7EuwjEcWg4ockrGOCC9DomlstcGOR+yq1o
	 FxtYYIqoWtkRE2X2vCSzh/atPRtTSd1Ps6n+NmjI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.12 340/555] drm/vc4: Check for a validated shader before reading its thread mode
Date: Fri,  4 Dec 2026 19:06:23 +0900
Message-ID: <20261204100622.942132108@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -830,6 +830,9 @@ validate_gl_shader_rec(struct drm_device
 		bo[i] = to_drm_gem_dma_obj(exec->bo[src_handles[i]]);
 		if (!bo[i])
 			return -EINVAL;
+
+		if (!to_vc4_bo(&bo[i]->base)->validated_shader)
+			return -EINVAL;
 	}
 	for (i = shader_reloc_count; i < nr_relocs; i++) {
 		bo[i] = vc4_use_bo(exec, src_handles[i]);
@@ -850,7 +853,8 @@ validate_gl_shader_rec(struct drm_device
 	}
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		struct vc4_validated_shader_info *validated_shader;
+		struct vc4_validated_shader_info *validated_shader =
+			to_vc4_bo(&bo[i]->base)->validated_shader;
 		uint32_t o = shader_reloc_offsets[i];
 		uint32_t src_offset = *(uint32_t *)(pkt_u + o);
 		uint32_t *texture_handles_u;
@@ -865,10 +869,6 @@ validate_gl_shader_rec(struct drm_device
 			return -EINVAL;
 		}
 
-		validated_shader = to_vc4_bo(&bo[i]->base)->validated_shader;
-		if (!validated_shader)
-			return -EINVAL;
-
 		if (validated_shader->uniforms_src_size >
 		    exec->uniforms_size) {
 			DRM_DEBUG("Uniforms src buffer overflow\n");


