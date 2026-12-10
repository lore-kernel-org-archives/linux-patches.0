Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914235;
	b=RaEfl86YCjSmUz6GFRarRopFn53wanCJ+pEe+kI15a6TpDDlvzFT9o/Hk8h4uTwfTYEa
	 hEzV4Xh82QIIAsUjNNNKT8qBZxE1K8n36jRtAXw7tRYrof4gjGIk0Jaw6AKIFq71m1yw2
	 FYSyr5BGwVG/c0PRUwB0nN5zO3u8TnadVgQi03DUQGsd1b6T0+N1QtxdqEZpVqHnnqpYA
	 MKUSKErpOyhuZEGfsWGh3Yu1d/EP4y1fWJZxCOmj0LU/AE4zjqM7JUa7IY2wc0hZpes5B
	 RilfmMRYLLlaPeLC3q7PwtBVbPHmYZuFCgqYFfEkWYnRi75xpvNGwZkSwTTCtbosl7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OaOvdxqemavwtm56CJ0ms4n8nGyS//4XTbDJjwqI8kE=;
	b=ejALAEdWrCqTgd+KsPgme99I8LL2dE+tFena0W2ePnhg7SbrSl4IlVlZUqXNYqhf5Nke
	 KFY9Ku7f2NQ1GrUXxS2u2ChO3pBjmkTEEw/mzBtbshvaQf4bXEU7W6X0n7ca9QJN2t5FD
	 C/8MLWQr3qJ117tE2kP/WFZR+MrvPbzGN1KFZXxvrZMETYkOD20BDP0THicyDSZJOlOr+
	 LpTDagvpKnPkD31OuGhtDsbqK3jfiERTKSQp0kY892E3PbaFMevo70H1TuCPBmnVCXZsK
	 hW7g6ybBLntLcdiyMM5dr3PlCbP+rzkb8QEvKKFnhvLOYiH+ACHRikJQA32xY+uSPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXB9vth2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B00606A31A;
	Thu, 10 Dec 2026 14:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NXB9vth2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 475B31F0092B;
	Thu, 10 Dec 2026 14:50:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914234;
	bh=OaOvdxqemavwtm56CJ0ms4n8nGyS//4XTbDJjwqI8kE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NXB9vth2Z6DMtByDanZVwXTUr2FBrRU6LHOJHZRvJm1OKjQ/sspzIDNhyECeYOxDx
	 d9IvivjAtK77PpOo2aMg7fbI/LCze9zsmDbJwVNyclc4HfngPc3kq64xzeB/3Zd1rb
	 fRjhrC4LJvkyPeMM90Kyyc5YVQTJGTq30tZyrxbQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 196/592] drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
Date: Thu, 10 Dec 2026 14:34:27 +0100
Message-ID: <20261210134037.474293282@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: zoan37 <agentzoan@gmail.com>

[ Upstream commit 14356cb3829523f317c05c3929c562b31a4c6cc6 ]

A CRTC created with connector routes gets one extra ddp_comp[] slot for
its output component, and ddp_comp_nr counts it, but the slot stays
NULL until mtk_crtc_update_output() fills it in the first atomic
enable.

mtk_crtc_destroy() walks all ddp_comp_nr slots and passes each one to
mtk_ddp_comp_unregister_vblank_cb(), which dereferences it. Tearing
down a CRTC that was never enabled therefore dereferences NULL: unbinding
or removing mediatek-drm while that display path was never used, or
an error in mtk_drm_kms_init() after the CRTC was created.

Skip the empty slot. Nothing was registered for it anyway: the routed
components (DSI, DPI, DP_INTF, ...) have no vblank callback.

Fixes: 01389b324c97 ("drm/mediatek: Add connector dynamic selection capability")
Signed-off-by: zoan37 <agentzoan@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261011004248.1117649-3-agentzoan@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index e55954914c701..0b0dedb97e332 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -145,6 +145,10 @@ static void mtk_crtc_destroy(struct drm_crtc *crtc)
 		struct mtk_ddp_comp *comp;
 
 		comp = mtk_crtc->ddp_comp[i];
+		/* The connector route slot is empty until the first enable */
+		if (!comp)
+			continue;
+
 		mtk_ddp_comp_unregister_vblank_cb(comp);
 	}
 
-- 
2.53.0



