Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912003;
	b=SLA6To3tC3a37C/dvQhrmhAv2GVIlN3TEaRXPtowW2Y+nQYAejvEcb9N0WGabQhANopb
	 9KHGQKRPvhw0bWYpIY3eKXyybehL/ejPi5xy68U7rGmXDo78cg7Ukuc/FHc2+4MPMym/9
	 RKb60g4y9KjOhR2gLVsYIvnyDzXRV86o9eBscfdFxEq8mInM5NJd8i1eyTd4ZdwJ9Gqxv
	 L/+s2NkN5B7NsDFuJLWAVHU/0BrmPeuhcUnJspgthu6EJt7qwRgJPy3EKH+E1kNW14igq
	 fhYUtGAtt6H/Jd0dZndBzVlI6Zar9LLn4nokdAX5K/UxJhWkJWWo1iAxo+qPZ7ypJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2rrYlHeZPsOgKZyfiCxVseze7lTPPJ1sU0APa2HO8FQ=;
	b=sx4y/Kkd8kGjCftBFJ805MbtExHy7f5MGfrVvzMFvQmRxlycgMKRq2Ud0iyz0/QOOcot
	 TvPhgAY+JVHEDx6wHKvdBhNCP5dFJdMTD2ufrrPaH34ao5DygnLlXvZAXlJLwcPtoWzY9
	 6YNbQXXlrFrkmtEB4rsyuTAHpXScEV8hvnl30opX6bP2frV0aBDQt437GBgmtcJmt3Xwv
	 luE/UVp+JuCLNQqVuZBKZW2MTmBL2lTiEPKDvvk3Lj/qgUQrjS2WBVtk4fIlxpChoGwBi
	 UzGwIWRDiL9k+hJCVNLXnSs2GUeDAcvlT6TdYV8i8ukmxdzoJq6ShnFie91+J4YmNLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMIGbAGA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FCC606A31D;
	Thu, 10 Dec 2026 14:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMIGbAGA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A78EE1F0092B;
	Thu, 10 Dec 2026 14:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912003;
	bh=2rrYlHeZPsOgKZyfiCxVseze7lTPPJ1sU0APa2HO8FQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SMIGbAGA/U9VOThh5fgldubna1R8nx0/4YovXXvMnNFVXiMkQd+2uSeLTbbK7qZ5f
	 Ze9nePj4+ORre0jOmMuZfNkvMNjKTpgeHAUr1a0p/E6EHtUIXL0TFH/B71mblcJeVG
	 Bo3YewP8E/RdW/jAdJY0E8nnvxRf4DQkEkaEoiFE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 160/588] drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable
Date: Thu, 10 Dec 2026 14:33:52 +0100
Message-ID: <20261210134036.213447255@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: zoan37 <agentzoan@gmail.com>

[ Upstream commit 6f0901b538b0e04c59ed9b762192636e1f80c957 ]

mtk_crtc_update_output() only picks the output component of a CRTC
with connector routes when connectors_changed is set in the commit that
enables the CRTC. But connectors_changed only says that the connectors
changed in that commit, not since the CRTC was last enabled. A connector
can be attached to (or moved to) the CRTC while it is inactive, and the
later commit that only sets ACTIVE then has active_changed but not
connectors_changed:

- If the CRTC had never been enabled, the route slot is still NULL and
  mtk_crtc_ddp_hw_init() dereferences it (mtk_ddp_comp_clk_enable()
  and so on).
- If the CRTC was driven through another route before, e.g. a CRTC
  shared by an HDMI bridge on DSI and a DisplayPort output that is
  switched off (DPMS) while the monitor moves from one to the other,
  the pipeline is set up for the old output.

update_output() only runs from atomic_enable and the lookup is a short
loop over the routes, so do it on every enable.

Fixes: 01389b324c97 ("drm/mediatek: Add connector dynamic selection capability")
Signed-off-by: zoan37 <agentzoan@gmail.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261011004248.1117649-4-agentzoan@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_crtc.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
index 0b0dedb97e332..b723ce2123866 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -694,18 +694,12 @@ static void mtk_crtc_update_output(struct drm_crtc *crtc,
 	struct mtk_drm_private *priv;
 	unsigned int encoder_mask = crtc_state->encoder_mask;
 
-	if (!crtc_state->connectors_changed)
-		return;
-
 	if (!mtk_crtc->num_conn_routes)
 		return;
 
 	priv = mtk_crtc->mmsys_priv;
 	dev = priv->dev;
 
-	dev_dbg(dev, "connector change:%d, encoder mask:0x%x for crtc:%d\n",
-		crtc_state->connectors_changed, encoder_mask, crtc_index);
-
 	for (i = 0; i < mtk_crtc->num_conn_routes; i++) {
 		unsigned int comp_id = mtk_crtc->conn_routes[i].route_ddp;
 		struct mtk_ddp_comp *comp = &priv->ddp_comp[comp_id];
-- 
2.53.0



