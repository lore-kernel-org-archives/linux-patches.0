Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916603;
	b=Ac/n/MuI2VnF+YL53FHmYm8bjcirP+qTV82mheIfa0Y96fdkrAOyzRbV7wTx3EVGElvb
	 3KxoA43cAoDg1BvLJnsBqsXhupy6m4Ra1Ed5KwDt5DmGM6zKNxvf/ZyUcF1GgcnAzAWQp
	 5N7kxHnAEmFvQ3nUIUmgcSZCws9hpbFfX0+aQiLH3nrv764eGLtkbfPBuaUTUtuIxDF/T
	 nAF4w0aMtiipQ9yDMXVUosEW2XJ+ozGDWQuD18stvtSFtDB7DffdAQcir6rOG+1P5aBR0
	 A7p7WqkLAjq3IPuZq7PWLTz31CC86umbphdXMIPaqB2kvpkeAq0b3QHk/lzptShUmfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m7YBnimNUu/qP7kqxa63TnMslgsiuA7OHRaGRFhywOk=;
	b=XWyjA+xU/tS/qDmzD6ClzLEC5EbS2xwDlrWrc/uQEYn5htid/BLZEs9zsWLE+Ht0NuG8
	 9Iz2ZYfXWaLD29Xtq69o/e0pExAHTEGdZ9vCSn0P/CRnhzmWFsPpbFI3EUtAaEXdLTRUW
	 z7inu/ffn9/P5pW5n8xrj4afk0vO5rCM9YAxnetqOcf9CiAVw36xZoCCYoSLbd+5vyJl3
	 GsGYihi4BulfzCdvVOaCcO5FV7Bfm9544HmQaJYeNpJzOpjXpv9ZBr3dXLW60cCY6mSnv
	 jzXm7dlTlOx8/sb3AltO3rmiPDbE0j79js7djeZW51DGiwUMA0G1ZkegR2hyhPefzBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hqwYJ4Kd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EFE606A325;
	Thu, 10 Dec 2026 15:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hqwYJ4Kd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831171F0092B;
	Thu, 10 Dec 2026 15:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916603;
	bh=m7YBnimNUu/qP7kqxa63TnMslgsiuA7OHRaGRFhywOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hqwYJ4KdyNILAVPiPq/4WRbsqzgNxdw2r+e+pPBIAVZ7fA1hw3cCBmtr5oeaEFpMx
	 OroEcJN7OJXX5j8LwZZWV6G2oYmpmtnnBDW3mpMDA2ftrx7UbOpqmp5cjGkoXIaZC6
	 oJRMl0HdJy4++QNtePTx/kABXpBqMCOp+dZSAwgU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 396/502] drm/vc4: Look up the async page flip fence before committing the flip
Date: Thu, 10 Dec 2026 14:39:04 +0100
Message-ID: <20261210134033.653474438@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Limited the DMA fence lookup change to VC5 because VC4 uses a sequence-number callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_crtc.c | 59 ++++++++++++++++------------------
 1 file changed, 28 insertions(+), 31 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_crtc.c b/drivers/gpu/drm/vc4/vc4_crtc.c
index f6e0f16c2ab5b..9dcad4d309e29 100644
--- a/drivers/gpu/drm/vc4/vc4_crtc.c
+++ b/drivers/gpu/drm/vc4/vc4_crtc.c
@@ -903,38 +903,15 @@ static void vc4_async_page_flip_fence_complete(struct dma_fence *fence,
 	dma_fence_put(fence);
 }
 
-static int vc4_async_set_fence_cb(struct drm_device *dev,
-				  struct vc4_async_flip_state *flip_state)
+static void vc4_async_set_fence_cb(struct vc4_async_flip_state *flip_state,
+				   struct dma_fence *fence)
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
-	/* If there's no fence, complete the page flip immediately */
-	if (!fence) {
-		vc4_async_page_flip_fence_complete(fence, &flip_state->cb.fence);
-		return 0;
-	}
-
-	/* If the fence has already been completed, complete the page flip */
-	if (dma_fence_add_callback(fence, &flip_state->cb.fence,
-				   vc4_async_page_flip_fence_complete))
-		vc4_async_page_flip_fence_complete(fence, &flip_state->cb.fence);
+	if (fence && !dma_fence_add_callback(fence, &flip_state->cb.fence,
+					     vc4_async_page_flip_fence_complete))
+		return;
 
-	return 0;
+	/* No fence or the fence has already signaled. Complete the flip immediately. */
+	vc4_async_page_flip_fence_complete(fence, &flip_state->cb.fence);
 }
 
 static int
@@ -944,13 +921,26 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 			   uint32_t flags)
 {
 	struct drm_device *dev = crtc->dev;
+	struct vc4_dev *vc4 = to_vc4_dev(dev);
+	struct drm_gem_dma_object *dma_bo = drm_fb_dma_get_gem_obj(fb, 0);
 	struct drm_plane *plane = crtc->primary;
 	struct vc4_async_flip_state *flip_state;
+	struct dma_fence *fence = NULL;
+	int ret;
 
 	flip_state = kzalloc(sizeof(*flip_state), GFP_KERNEL);
 	if (!flip_state)
 		return -ENOMEM;
 
+	if (vc4->is_vc5) {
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
@@ -976,7 +966,14 @@ vc4_async_page_flip_common(struct drm_crtc *crtc,
 	 */
 	drm_atomic_set_fb_for_plane(plane->state, fb);
 
-	vc4_async_set_fence_cb(dev, flip_state);
+	if (vc4->is_vc5) {
+		vc4_async_set_fence_cb(flip_state, fence);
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



