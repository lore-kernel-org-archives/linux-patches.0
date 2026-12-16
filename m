Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441530;
	b=gllw1LJzdrsITbBqsp+M2oTa+rmVrtj+v0LLHtxeNsLfgZ/fkja05Qjhhp8aaMoZ0Gki
	 /DJSr2JT4VTIcrhYWaJfWphG0VPUH8YP9Mf21cmSndaJ1UU1EjUeGlB4C8GvnLHRhb4DE
	 RBzMxpVQAllE+v6vYn06x7rGBD47xzRSz608IWQ1MwRDu+NcPsry+OkcPJEXfMg5NpPlH
	 uqRXLN7MTsNdvpPi2GtLo9j9/nIpsnawEvBVhF/nqkt8Ou+XgiAA45OGkFaV9Fil+eqmy
	 T+KP6S54Hfmv72eXRCo1o5X/Blt0+K61JrmIIFXEkYXnGv6lTxvelqFFu3RehJwluqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KqOUAvTvY/4ijQqdj081zrz/iISzxPjdzK0smo4QpV4=;
	b=1hd3jTpZHKMKmjU0ybQTbtVwzLUgl0+Qc9bfP5WoLtTUWRVLGkXP12aXoP5/kGs3ccQa
	 OkcrVq+9Qv2pR4/+mfkfwgoCTHHWYkUa6g90hlGDYZe2soAuegrrVFBkopu4cuVtNtnGr
	 hNhr+SEk7bF5ZSpNgCaTkWt7ougLOW3Voqa6s0eA95kZ/l0fVhmR+NI+55gLeFNC12JTd
	 YW13G25Atv15Q0htKn3P08kSuoc4MzSL/ceRA8yye4SuPfBu3Gad9xAy/X+2Rlwc6oPyf
	 OvGlsplVV/Q3r5SY5nzw478GrVeQfsbavYEM7xB6Ga6K7Hq0Mfw88d+/tT5BC3t614A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLS5MAiL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E64606A31D;
	Wed, 16 Dec 2026 17:18:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLS5MAiL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4FDC1F00936;
	Wed, 16 Dec 2026 17:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441530;
	bh=KqOUAvTvY/4ijQqdj081zrz/iISzxPjdzK0smo4QpV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLS5MAiLcuMjciqHpakSHfnSvf5TjJdBywhy1n6MSQWHRWBGGu69ekJ6E+AicbtuQ
	 ZENt1W8PdMbCg9M+vE4Ro+eHlo5/KKCOw++5I7/PZSOhce6SQvv1X3jk7oGIqjuIWR
	 ReMKRYChgs5DGZMDaLdjLoR3sKoD5Hwt8ZTwAhNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Shao <fshao@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 456/747] drm/mediatek: Validate gamma_lut size
Date: Wed, 16 Dec 2026 15:48:46 +0100
Message-ID: <20261216145318.418729934@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Replaced struct drm_atomic_commit with struct drm_atomic_state in mtk_crtc_atomic_check(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index b723ce2123866..10ae945a1475e 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -837,6 +837,17 @@ static void mtk_crtc_atomic_disable(struct drm_crtc *crtc,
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
 static void mtk_crtc_atomic_begin(struct drm_crtc *crtc,
 				  struct drm_atomic_state *state)
 {
@@ -890,6 +901,7 @@ static const struct drm_crtc_helper_funcs mtk_crtc_helper_funcs = {
 	.mode_fixup	= mtk_crtc_mode_fixup,
 	.mode_set_nofb	= mtk_crtc_mode_set_nofb,
 	.mode_valid	= mtk_crtc_mode_valid,
+	.atomic_check	= mtk_crtc_atomic_check,
 	.atomic_begin	= mtk_crtc_atomic_begin,
 	.atomic_flush	= mtk_crtc_atomic_flush,
 	.atomic_enable	= mtk_crtc_atomic_enable,
-- 
2.53.0



