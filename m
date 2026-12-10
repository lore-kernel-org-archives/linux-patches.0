Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910608;
	b=rsQDLgKCdsejucBTILv4I8N9KSG6hcZecbEZQ3PuSjd0MuzY01LpZgXKM2E05IQA21lW
	 TsUt/sNPFoNQWGUvGbAtMQpN4F79l1/Bh6bIEHayLFMV7gQr9lpZznQnhMVOObqQSSGCN
	 jXppUhZQmHoCMLggTcAtHrFVdMkpELnUpSZ785Gr2k69YCZD//ol2Yk5ZJoDbY5ekiz0u
	 A4GuVM5ltOW7GXLrnpTYNdBD6L91+eeNoHd9/FEtC9TUxq7oY9/gfErSRNgXy0z/6kyAr
	 4ttLLGF1b2BJ0UcFF/WtLTwQZtLTb03PbIv06KkmJ8J/UAEufzyGAT3hx1Tn6q2Uw9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d3sDxBksklh53WYovKGRxx8sSFGnnl9qlqatDJs1Ivc=;
	b=eg2b9dH70xnWSdig04Z190Ck9Ch1R2CV8cHAj6KGYNp+0YAMgoGB4pF1E8khWE8bJ5Mp
	 K6aJnvqCfVmmV5EbF0vu5Q8xRhXBdLfBT9MhzRFKg+wdgj1NlR4p1f54ldUJRuqdHgvqB
	 WFuEC1eXiMknesEU8ApR3kdewZ6Gv/FXYgQnMQiFK+YPrhhw4mVzDlRi6+BPmzdk8kAcB
	 9nzr9qo5R97VXnhgn+Vx5XKcGfCjKEVkgrYlR3dMzY7iT87UqIO5fvd3rFowjbuZO5Y43
	 2axdMo7T9Tb/FAUY5hvwozMu58YG0ljfHT9VbDCD1+rZaBBaAbqHRcA8h9iL/QSmMng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ayO2OJfi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF27606A31A;
	Thu, 10 Dec 2026 13:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ayO2OJfi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0CCD1F0092B;
	Thu, 10 Dec 2026 13:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910608;
	bh=d3sDxBksklh53WYovKGRxx8sSFGnnl9qlqatDJs1Ivc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ayO2OJfinGH1vyVDh+9TuP6K5Ffk7FoZ/i8nwrnBK/F9Ob5H1LABV+D6lBYKJeYad
	 3OW1nHRxWFCXSMsYawSjRv7BCuM3atnmszz//7Xjk2t1Uo1HXkVxJTWQnCDz6XyMFa
	 fS3SsMKCItzickG0QtJNe7SFLo83kezGnIfKQAko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zoan37 <agentzoan@gmail.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 174/509] drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable
Date: Thu, 10 Dec 2026 14:35:21 +0100
Message-ID: <20261210134027.976673093@linuxfoundation.org>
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
index e4714ccc0fced..7ce0dc77a73a6 100644
--- a/drivers/gpu/drm/mediatek/mtk_crtc.c
+++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
@@ -697,18 +697,12 @@ static void mtk_crtc_update_output(struct drm_crtc *crtc,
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



