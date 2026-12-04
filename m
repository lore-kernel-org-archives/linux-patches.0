Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383718;
	b=Yyoavnwhby3izh7+LP6Mi5D/quzCkk5xQ718RklbVNfF0s2rc9u/VSA1W55wx394Navk
	 5CgqRIYhIJeFBUja7zLVI95uWqN7oGxmTFRtDIHcYPOWVNjH2Q97+Z1kOYF7csiwJDU1n
	 1nTXB+Qr26tXAokbhLhD4WIBzAc6eV2bbexvExYJoZKR4QaUSUWMDOnpaasFjTMAOBCmz
	 e+ccOrmIYOcH6oJHe11MJ3V6sOhVB3ZnVCuVgzmLkAHMCGkmQ6/LTkoIYLmE9eVdfZuhr
	 I4oyyy6gxcmDeOV+VnERxAEEi1CbxKf6ldmUduSdiO8POAUOn6+5hyVfE4LCzSRTJqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=09zQNBUzHTfuWu72rVpi/yiz6kD56c9HynFwWaWVbo4=;
	b=Ws5nLqDXqEdlxLsQiYLkdhmJPSIvL7steYz91JzEAruKsHcF7dnKKHnexFeRkXHbov2b
	 taU+ZuWlcb+OLKcq9SYe4D16I/fxEpN5sPrHq2f4FM3tXet085mdMF1fNoJ4qkl35wHBf
	 zm/vRRbxrtIDn3BX4NQoyXtjsQORYfjbcsp2/Vuw9r+m8qRz9w37OMV8VGfjdAb7ZOnKV
	 04vd7cQZjmFMk+6vCoSCr1PHY8UUJ0NIZY6dFjl9y1LGp9efBqKBr/zBcihnKvK2GAyeN
	 zQh/UmzWe7sZP8TXu8/9gVf/NEZlSarwwpo/9U4cgU98EkO5VIfgOuUJownGfdGWySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9uqkZqu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4D0606A6A1;
	Fri,  4 Dec 2026 11:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9uqkZqu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECD51F00A05;
	Fri,  4 Dec 2026 11:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383717;
	bh=09zQNBUzHTfuWu72rVpi/yiz6kD56c9HynFwWaWVbo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b9uqkZquiGZs+asjlfqcI0/4sDuYcUBHZLBWvlod5CrAAX2ut11/QhyBgR1WslNv5
	 oWxSRRsCRo1RiERwA0Wvc680Hh0pM1fE80yu1D89plbBqT/OY6+hIzwIwgjdUhcODX
	 drR2EhwbG+oHMIiwwXtX3DUX04CP1SkMQXgv1+8I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
Subject: [PATCH 6.12 342/555] drm/vc4: Fix off-by-one in the shader record BO handle check
Date: Fri,  4 Dec 2026 19:06:25 +0900
Message-ID: <20261204100623.052446376@linuxfoundation.org>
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


