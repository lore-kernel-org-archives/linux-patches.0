Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445129;
	b=AsOmV3dr+AMfe6ImLkjNhlkpDA/VBOK0xo2JeoZGhrNULyp/Fpi1sHCrOK+QsSA/POaR
	 +2rpMXd8h1ApTrRTttdnrWApO2f1kscti1VyCk9lPxVy6hW6t2mi5Vbx2S1nCG+LFYrxg
	 nLq+wo46Lg4IyVIY+uw03zn0uYRSbF1Zw1cIVHefm33elSXx/8ldPB2K3Ko7v6+erf8ss
	 f9gdVfPB2vF0oY+AgOEV2HXL15h4fEIIAak5iVP57PW6N8Q9Cx21qJTD9dkHw059q4S9Q
	 PNrQ/9JqtovqeEStcOoDdzcfKDNPMh/HP1HTAey8iUICX0vO4IS84DiFWVJu/OPLpSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uCmu+XxPmToC2sE5X0c0+GgGdenjpIbZ+ytG0nZizzE=;
	b=aTe0zU3kEoJTAM/XIndPjvVFU0O5HWfeQiXOfXplMLaH3YmEYokb35GhItHhGnvUvRvJ
	 FOT5FlbniS6pEQbz/lVwa8g9j7Mqg8GfgkFsbdr2q2OioinITx9A3JFTCQL18pBvqDd7w
	 wxh1JyrcX3OOpx3YSmkfXGW2vzb1tFxxzYjF4uKvZlneZEiTtnXYLCq7FFDF9WKtyB/YJ
	 2zFxJrsY+Ii+rDzs2B2q5S3rmYpl+714alcjYCyQUWu9I0kcGYD2wmpOyb5xUoG75SKCO
	 zeaE0BYJ5qV4KtxZSp9jdWKVuiID5wKrzn4LsqNiR7OETWqu+lzPqyA474ePDG/UOfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JdwQ6L7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5757606A31D;
	Wed, 16 Dec 2026 18:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JdwQ6L7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5011F00936;
	Wed, 16 Dec 2026 18:18:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445129;
	bh=uCmu+XxPmToC2sE5X0c0+GgGdenjpIbZ+ytG0nZizzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JdwQ6L7Xdt4ZD+C4C4QW+I8x9SfR5aGNCYDBfuDulYuL6FuZemiQVZkzjibqSZxl4
	 fIuBoKBfEMZu8aXu/TaRW7i44Al6sO4akrlHgvmGQ8ZIx3KCPY5JSkERg/PbTcGzZG
	 yjKRlXmhOR7aMsFddGVxEO8Dh2B+1lde8YlLdpto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Shao <fshao@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 349/540] drm/mediatek: Validate gamma_lut size
Date: Wed, 16 Dec 2026 15:50:06 +0100
Message-ID: <20261216145255.966981717@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Fei Shao <fshao@chromium.org>

[ Upstream commit 55852b30d5f76746cca7a183d237f2219d91e1a3 ]

The DRM core checks that a gamma_lut blob is aligned to
sizeof(struct drm_color_lut) and at most GAMMA_LUT_SIZE entries, so
shorter blobs still reach the driver. mtk_aal_gamma_set() and
mtk_gamma_set() read up to the fixed hardware LUT size, which is an OOB
read when the blob is shorter.

Add mtk_crtc_atomic_check() and reject gamma_lut if its entry count does
not match crtc->gamma_size.

Fixes: 2f3f4dda747c ("drm/mediatek: Add gamma correction.")
Signed-off-by: Fei Shao <fshao@chromium.org>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261106103932.1219696-1-fshao@chromium.org/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
[ sashal: Changed the callback parameter from struct drm_atomic_commit * to struct drm_atomic_state *. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_crtc.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_drm_crtc.c b/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
index 8e72b3bb51eb9..91e2583a9b70a 100644
--- a/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
@@ -757,6 +757,17 @@ static void mtk_drm_crtc_atomic_disable(struct drm_crtc *crtc,
 	mtk_crtc->enabled = false;
 }
 
+static int mtk_crtc_atomic_check(struct drm_crtc *crtc, struct drm_atomic_state *state)
+{
+	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	struct drm_property_blob *gamma_lut = crtc_state->gamma_lut;
+
+	if (gamma_lut && drm_color_lut_size(gamma_lut) != crtc->gamma_size)
+		return -EINVAL;
+
+	return 0;
+}
+
 static void mtk_drm_crtc_atomic_begin(struct drm_crtc *crtc,
 				      struct drm_atomic_state *state)
 {
@@ -809,6 +820,7 @@ static const struct drm_crtc_funcs mtk_crtc_funcs = {
 static const struct drm_crtc_helper_funcs mtk_crtc_helper_funcs = {
 	.mode_fixup	= mtk_drm_crtc_mode_fixup,
 	.mode_set_nofb	= mtk_drm_crtc_mode_set_nofb,
+	.atomic_check	= mtk_crtc_atomic_check,
 	.atomic_begin	= mtk_drm_crtc_atomic_begin,
 	.atomic_flush	= mtk_drm_crtc_atomic_flush,
 	.atomic_enable	= mtk_drm_crtc_atomic_enable,
-- 
2.53.0



