Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389211;
	b=hRUjPljFjrCY7SW/yPY19rMuuJQ/7VBs0i1FOYx45nz/yBH+bX1lGUdw1n2TzqcFFWLH
	 yPDWOXYdJTR1+T4SD1gDZG7dc4g5QoD1k4PKTTCW2R/5K3YRXzgfT2K1xTkjMkZ2Ko+ci
	 aTqQtgfCYuMkzqkiAGJiiAzHA1YEMxGpWBO+eYhpGxLmZnkizcWU1yqR9YApLKegsvqHh
	 J8w9G5Ful+PaRuCyfEO6HIvZceEHveuSsWgzBsGXQN0vmyZS4/0Tw2uByCBJe68vedKjS
	 iqmX4CMtA/2gGYuoRvyC7dwf4WjyWe9Pu9+KideNzpVivJ7df1mHGtf4cw173vT2jmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nVrCI8ulxSHD0MnbIfVOJIJf+XQJIqQLE7SW6ky3aH8=;
	b=EA6nhGSzS5sDG0z4+Dzzo7wY2j12HI/qQeaveQU1XFuyF2Pf2tRxUZIWOe5Siq+an0jv
	 xJq2cNX6Wey+6naRkjtfO0R3Kk6Lg2CTiiz8exI4N/Na8+bIKBwD/wHHQ9MnKmoiGN/Jf
	 lfpYQO0h2soB2jCwUNpduUaPF8eJUK0lBKTuwT/L7dlT2kHyORD6BXu/x/PMtgeXzcfHX
	 plOCKIvBXC32V/S4FLCKsOyJfkGa9Dp7dwuFKczU+ReEmVt5rLs56aWST+ngPK6AgehBg
	 lzPuvZEoxKbZdioxVYk7o+Zs0BRi1eJ0pexxU5issedfpZkBBVckdFlgBtd9w1Nk+rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kliz3gsh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C116606A32F;
	Fri,  4 Dec 2026 13:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kliz3gsh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4071F00897;
	Fri,  4 Dec 2026 13:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389211;
	bh=nVrCI8ulxSHD0MnbIfVOJIJf+XQJIqQLE7SW6ky3aH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kliz3gshZNcJ30JEdRNtXSIH43qfH5g56+mw2zmSgkDDV9oYaisp+5xbihKsfvRka
	 4fY4qzDtpY9wXYfcYzcX3k/Z280ZSoWfPTTNrdm/Gs/1Z4s0KNoGdXPUbU+rtk+7qV
	 Jt0vey49WLPvm0bkOTnnW40t52ET8/Mwgda8+wyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.1 0906/1059] drm/vc4: Fix off-by-one in the shader record BO handle check
Date: Fri,  4 Dec 2026 19:07:17 +0900
Message-ID: <20261204100707.486526069@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Maíra Canal <mcanal@igalia.com>

commit 1fbbd14add401c70c178f0fa13016a3a53ef0de5 upstream.

validate_gl_shader_rec() accepts a shader BO handle equal to
exec->bo_count, reading one entry past the end of exec->bo[] and
using it as a GEM object.

Reject handles that aren't below exec->bo_count.

Cc: stable@vger.kernel.org
Fixes: d5b1a78a772f ("drm/vc4: Add support for drawing 3D frames.")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261118-vc4-icache-workaround-v1-1-5b8adc2c84fe@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_validate.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -822,7 +822,7 @@ validate_gl_shader_rec(struct drm_device
 	exec->shader_rec_size -= packet_size;
 
 	for (i = 0; i < shader_reloc_count; i++) {
-		if (src_handles[i] > exec->bo_count) {
+		if (src_handles[i] >= exec->bo_count) {
 			DRM_DEBUG("Shader handle %d too big\n", src_handles[i]);
 			return -EINVAL;
 		}


