Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917908;
	b=YpyVm/puDi7aqUBR5qGhEfjfDH3vYtCq9TJqoelvKb+KpIXE8L8x9XZYQwAW2FGYHNBl
	 PvDTsIsaCxzUAhpmYlpapUHpycyBUM+o7NnK+0ePBO+dhPOSZYCk3yYX+dTbu9Wfxxh4Y
	 oiTLmrHPX16xDAhzIs26fi7snykxrCcewjGQlohaIwuwSw4HYKyB1aNRxvNZWLuAGgYHl
	 hoVP6vTyT0aVPXG1tjsnsWfQ+bpgz5uE/VyX8nlUfoLL10OH+i/7EKNp3ZOx0H6ydKV2W
	 E5szIaiqgCpdxvmuJvgJdoIiy8wbRTz0TMow6T+PCgcLTbn9HN7joH0bqEiPqfI0qzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qSX83Sn8hJ/txugL8Jb9pdR67WCI+vK1aFHCoWlui+Y=;
	b=NWya5wgXvLA2qtgk8qmKHLIeq/46wfNTYZZF06U3IylG00Zj9LUvhij4dahuiZjAo57w
	 cOgfUaWrdeM3tdQAtOATmPV3h6gdZwpsdlwnEj/z27ZcD4fYAt1vBTQnEuSjhrXUlnpHP
	 S/Ps8HWX1nKyicJmge3/ZFSm3aLNXrTZTwSPR9n50+GYmCXzUr9usKlb1jKeUTC7Oggfv
	 mkH5g3nJiciPLO67FoInILA/3K+TkwkDSS7TKw+U8X12jufIWTOtWqAEcpimJoNE0j+ug
	 /SRTjdMqYOe6bU/EV7mVsYJB33mNlAXMBottqEzE+EIdZNRmyqc8+c2DheuZyIzMjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Uf9EV5/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949A3606A31D;
	Thu, 10 Dec 2026 15:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Uf9EV5/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92ECF1F00936;
	Thu, 10 Dec 2026 15:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917908;
	bh=qSX83Sn8hJ/txugL8Jb9pdR67WCI+vK1aFHCoWlui+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uf9EV5/TxAKiFs9qFIwS5l03aXg2AKmfiAL6B90Kccs2YGT4vrdeISoPDFGucsEYg
	 2NInRAdlRDJQBNXE093zVd6kk+TTuK3iTm+FIZYb4UKb7JX1ykoVQrdqoreyMPvxme
	 ZG3L+unlxqqZljmCwMp3MAJNxLpPzLAbQ9tCuj2E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 357/443] drm/vc4: Look up the async page flip fence before committing the flip
Date: Thu, 10 Dec 2026 14:39:20 +0100
Message-ID: <20261210134029.586076913@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

[ Upstream commit f9fc6da01a290609428d308033143f1d96ab658f ]

vc4_async_page_flip_common() ignores dma_resv_get_singleton() failures.
By then the plane state already points at the new framebuffer, so the
flip is never completed. So, its state leaks, the vblank reference is
never dropped and the event is never sent.

Look up the fence before changing any state, so the error can be properly
returned to userspace.

Cc: stable@vger.kernel.org
Fixes: d19e00ee06a9 ("drm/vc4: crtc: Fix out of order frames during asynchronous page flips")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261114-vc4-async-flip-fixes-v2-3-d33cbe99ed5d@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Adapted the ordered workqueue change to the existing VC4 sequence-number and VC5 DMA-fence callbacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 48 ++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index 736c0697e57c6..9b0ebe2f80afa 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -891,38 +891,19 @@ static void vc4_async_page_flip_fence_complete(struct dma_fence *fence,
 	dma_fence_put(fence);
 }
 
-static int vc4_async_set_fence_cb(struct drm_device *dev,
-				  struct vc4_async_flip_state *flip_state)
+static void vc4_async_set_fence_cb(struct dma_fence *fence,
+				   struct vc4_async_flip_state *flip_state)
 {
-	struct drm_framebuffer *fb = flip_state->fb;
-	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
-	struct vc4_dev *vc4 = to_vc4_dev(dev);
-	struct dma_fence *fence;
-	int ret;
-
-	if (!vc4->is_vc5) {
-		struct vc4_bo *bo = to_vc4_bo(&dma_bo->base);
-
-		return vc4_queue_seqno_cb(dev, &flip_state->cb.seqno, bo->seqno,
-					  vc4_async_page_flip_seqno_complete);
-	}
-
-	ret = dma_resv_get_singleton(dma_bo->base.resv, DMA_RESV_USAGE_READ, &fence);
-	if (ret)
-		return ret;
-
 	/* If there's no fence, complete the page flip immediately */
 	if (!fence) {
 		vc4_async_page_flip_fence_complete(fence, &flip_state->cb.fence);
-		return 0;
+		return;
 	}
 
 	/* If the fence has already been completed, complete the page flip */
 	if (dma_fence_add_callback(fence, &flip_state->cb.fence,
 				   vc4_async_page_flip_fence_complete))
 		vc4_async_page_flip_fence_complete(fence, &flip_state->cb.fence);
-
-	return 0;
 }
 
 static int
@@ -932,13 +913,27 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 			   uint32_t flags)
 {
 	struct drm_device *dev = crtc->dev;
+	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct drm_plane *plane = crtc->primary;
 	struct vc4_async_flip_state *flip_state;
+	struct dma_fence *fence = NULL;
 
 	flip_state = kzalloc(sizeof(*flip_state), GFP_KERNEL);
 	if (!flip_state)
 		return -ENOMEM;
 
+	if (vc4->is_vc5) {
+		int ret;
+
+		ret = dma_resv_get_singleton(dma_bo->base.resv, DMA_RESV_USAGE_READ,
+					     &fence);
+		if (ret) {
+			kfree(flip_state);
+			return ret;
+		}
+	}
+
 	drm_framebuffer_get(fb);
 	flip_state->fb = fb;
 	flip_state->crtc = crtc;
@@ -964,7 +959,14 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	 */
 	drm_atomic_set_fb_for_plane(plane->state, fb);
 
-	vc4_async_set_fence_cb(dev, flip_state);
+	if (vc4->is_vc5) {
+		vc4_async_set_fence_cb(fence, flip_state);
+	} else {
+		struct vc4_bo *bo = to_vc4_bo(&dma_bo->base);
+
+		vc4_queue_seqno_cb(dev, &flip_state->cb.seqno, bo->seqno,
+				   vc4_async_page_flip_seqno_complete);
+	}
 
 	/* Driver takes ownership of state on successful async commit. */
 	return 0;
-- 
2.53.0



