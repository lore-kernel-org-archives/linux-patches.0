Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443408;
	b=5DaV59slgOIsot2RMAm7XnNcuDT9UbIfeX+5ATvhiLrN6KnhOkaPi7iZmfcRQCicW0++
	 lk+QZyoh9mj4g2PHyprg+4QqspY29ODV/YN7PHJzWMW9C7V2h2toQg8GZIu9OUutdDUN/
	 ZrIY/hUgia6t/go+3cK7Syw8aV5mbCQwTpCDKd2knv+IflCBnQadsDSyS3IL/Lu1ZRopS
	 QtDD97P+A1NlA75bZFTUFyjfHgJL0qDvpCwMK81UxiAJwe6N0rqsgvCGEoiP5ve0EtJaU
	 3SC0YeWMKqMJtLRT9n2AHVoISHLadnkGkdsm5IxfCLu6A0TmuKP8pKbWL357N92oG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=93YV+/3WgpxIHPCM/Mc3r+0laaRi+UkV8YAiK5D/WFk=;
	b=MaqdFwokgE0E1PTi2HrPC0IRf27cdcGoWRJYbfLZktbGNklXLzlWarr11ksrFdkVH5A/
	 OBv2jxod0fUwBlLrQUUwUsAMasvKgICnEGLBTyWRmJFM15Wi6PhNC5aI+kPahXMH2VsYh
	 l9KkuymDI1GKMij/JGOCK6MJ7OOMxYL/lhpqoMwD1bu/0SB5qj2Y0whcn4ap+hR/KoNSx
	 HV0iFl6GK2YGMkyUXmegiCuvnxKy7YP/x0jNyVV5nDsiPhV3rLrrQHl5+rUd6fGnl4lkG
	 vQ2Iqu7r9+XNkbXTVZkJzF42fmkdcCUHTdtO9504TVLeqXfAu7GO4yivW0KUU0fo7Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zFg0XGdi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2DBA606A31D;
	Wed, 16 Dec 2026 17:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zFg0XGdi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB571F00936;
	Wed, 16 Dec 2026 17:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443408;
	bh=93YV+/3WgpxIHPCM/Mc3r+0laaRi+UkV8YAiK5D/WFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zFg0XGdixlhKBw0ckWAlBTvvVAJhI2jrrecCHWQEldRYiMcoszmDyGhDapRX6ZCqw
	 Xxe38K7Q0sJEsBgFsB7WIpzUWkzIZWEHJkHXgl9YboxXw3RBilj84V5PRydfuTMVuK
	 CGj9AbvN5v+JitHWGN9Nz2E/fAphZr9DrKVc/nXw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fei Shao <fshao@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 376/631] drm/mediatek: Validate gamma_lut size
Date: Wed, 16 Dec 2026 15:49:12 +0100
Message-ID: <20261216145304.043826294@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Changed the callback parameter type from struct drm_atomic_commit * to struct drm_atomic_state *. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_crtc.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/mediatek/mtk_drm_crtc.c b/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
index 1e8052a0425ee..de0ce229b2abe 100644
--- a/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_crtc.c
@@ -768,6 +768,17 @@ static void mtk_drm_crtc_atomic_disable(struct drm_crtc *crtc,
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
@@ -820,6 +831,7 @@ static const struct drm_crtc_funcs mtk_crtc_funcs = {
 static const struct drm_crtc_helper_funcs mtk_crtc_helper_funcs = {
 	.mode_fixup	= mtk_drm_crtc_mode_fixup,
 	.mode_set_nofb	= mtk_drm_crtc_mode_set_nofb,
+	.atomic_check	= mtk_crtc_atomic_check,
 	.atomic_begin	= mtk_drm_crtc_atomic_begin,
 	.atomic_flush	= mtk_drm_crtc_atomic_flush,
 	.atomic_enable	= mtk_drm_crtc_atomic_enable,
-- 
2.53.0



