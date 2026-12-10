Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910614;
	b=gegCIASuwHhgTf4TXxVo6KtQWeCuconeYJeB7rMZ0x8e87vquyRENsSa/YZC6mUiCe6J
	 yZPGKr0KmsbgiLGftPbeXo7vAH72lNl34y4MJSyuSXNsrAvcNCCAB+dCZ8NZP2+hSUHtD
	 lBaJ8UQhTZVkqKYj3F4ztGJG4gxIeGeauDECs5OY7liYJVFulNK5HzChnvjBW19sn9Bzc
	 oGIKZ8Mfgc5YOjxf7X3zyt85xiVgf9k9iz2zY88zdFFLnQttmluKzFcZQHeh3NFWj4nV5
	 MW+VVqiXKtoG3pA08RYOqbk5ynBiANbPSHwAC8PApXcsI12+XH0GGaIgWnyGm5DEgsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yASr4ZEuQ8UTmoZBLl38dhTZyQLqf70xUqCPe1dyiiA=;
	b=P9OVav71CtNWDTLJyDXTfm/smGupUsy00ex0wBSqB+8Q+L4Dfhj9n4kwZymgHgklJ01n
	 7Hesub5Bq3brLb00pap4IMeWglxbsi2dp59ImQgcPGS9HQWhBxlQ2DjTFPqfeqSk+ESMn
	 EYx78AIs7Ot6CZJLNLwaHW23lc58de0ktu3YTJnKyyyL6lOcdyiQEw6N6JzcIAmkJUqKH
	 /VPyq8D4C+jcLOrBm9nVg3EV/XtzjlfA/zITLLzjbUC/Fr+rqNA6HEbopqMYOgGWeLC/5
	 OaJ35kFGKUks+Pj5cD7Kp8LcWPI9tjzGL5JepAYMmnuUgkF1I/G1ctMjOdSsmpZKlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oQvwf9OB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC1B606A31A;
	Thu, 10 Dec 2026 13:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oQvwf9OB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC801F00936;
	Thu, 10 Dec 2026 13:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910614;
	bh=yASr4ZEuQ8UTmoZBLl38dhTZyQLqf70xUqCPe1dyiiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oQvwf9OBVShLYiaTUTqY2h3goNjsTjoUW3i443nenyzeLdZcIbotMKpGiWMcA9vbG
	 YdSCv+o4NGFcEyaqQfXTH3NS1yfXtCt4afz4AkbhNquksKktHzju8WE3CFbmXdBq01
	 jk/ljLUGqYeDSA2RDc36KP13VVW08UlTN/wW2pQA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Shao <fshao@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 175/509] drm/mediatek: Validate gamma_lut size
Date: Thu, 10 Dec 2026 14:35:22 +0100
Message-ID: <20261210134028.003260908@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index 7ce0dc77a73a6..229589a4a121d 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -842,6 +842,17 @@ static void mtk_crtc_atomic_disable(struct drm_crtc *crtc,
 	mtk_crtc->enabled = false;
 }
 
+static int mtk_crtc_atomic_check(struct drm_crtc *crtc, struct drm_atomic_commit *state)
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
 				  struct drm_atomic_commit *state)
 {
@@ -896,6 +907,7 @@ static const struct drm_crtc_helper_funcs mtk_crtc_helper_funcs = {
 	.mode_fixup	= mtk_crtc_mode_fixup,
 	.mode_set_nofb	= mtk_crtc_mode_set_nofb,
 	.mode_valid	= mtk_crtc_mode_valid,
+	.atomic_check	= mtk_crtc_atomic_check,
 	.atomic_begin	= mtk_crtc_atomic_begin,
 	.atomic_flush	= mtk_crtc_atomic_flush,
 	.atomic_enable	= mtk_crtc_atomic_enable,
-- 
2.53.0



