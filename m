Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439037;
	b=r11bKGh0nmHxL20+5y2F5f43PtWSV1ac0J8YR2Y79qPt9NMAzWQh5SUxYVAeaoFc6NvR
	 yZCV3Vu/R3+sBnZTUWKp31GI79wI8bUIXEgIVicCbMLk58tMzXWbXIUrHHw1jkvbOqnRr
	 5UaINiTPD2LlgNI5r8JA/OeaxPMdKIR4/YJhK63ohypzZ6ccBD4qhsAPGE1Y9xoTWkTz6
	 nOe4JdTGyC5rgj2MzeLMqHX1EBuzHd97hTASFCRpL7eIy12CP4+UAyXGD/wCOXKpeHBQz
	 zCSTep+UmpyhInyA3rsHsHSf8ifHLkOROWr/eaNlm6oFCIbobSTQH7v09Vo4e3gWlOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1pN9CHLwyEq1sPeGr/KZaiJm+HQvAw/GuQogZX6++WA=;
	b=lrwL6gxTjlT/1F/9qsIWpLfvbGubtVyruTtIXTppNMBQm/Ws1tLrDtt7Wv27hMKJSqPR
	 +fDXRdA1cINEdr9ttDWmOz89BYIeKgkmUONe2NtHoaDJLOqpbQyjoY3Zl2cy5cH/DsY03
	 NQyVMUZwx8WiMQVAQQ5igvE9jiJ1+fmwJa3AFsxU4hsl+BOhtlC54wmbem+rI4KcCWWH0
	 XNPXSNufXnKMkvvsGcbPrRhmMRa8WaeTTSdnMIvk2ELkdmOMm2vuFV+0H6Aq8gEp/G6eh
	 6X3LH+CrR2KUzDeHTmqUbbfJT54FgJSrvacCcYrEJRZjKybo52sdYSlW1O5Jd7R+IAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lRO7/2ig";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E426606A31D;
	Wed, 16 Dec 2026 16:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRO7/2ig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6677D1F01562;
	Wed, 16 Dec 2026 16:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439037;
	bh=1pN9CHLwyEq1sPeGr/KZaiJm+HQvAw/GuQogZX6++WA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRO7/2igsYRHUm9qJyyweO2U/NuVHlA7ynN7eP16LIpGK1a5kf0NKStwah+5Pg3am
	 ACN9wH1FB983VfSLVhWesUg9qKeCed5AxubasxREwNr87IH37LAtwob2mHWaEzuH2q
	 2y292YKcsc7sgJsd7KdMs0tJ3SGgtWzaBRK7QdPg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Shao <fshao@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 517/986] drm/mediatek: Validate gamma_lut size
Date: Wed, 16 Dec 2026 15:46:16 +0100
Message-ID: <20261216145341.380114351@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: changed the mtk_crtc_atomic_check() parameter type from struct drm_atomic_commit * to struct drm_atomic_state * ]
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



