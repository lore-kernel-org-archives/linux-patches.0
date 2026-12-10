Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912384;
	b=swE1lAPnuvjvd7fJlI7HbW8UExYLGYuxgkrAyaBBcmLyX9/QjsImEgkBq+fOamXS3/1l
	 ohekSyWTkPq6zLCWLQ7DOOmMuUnu162GYURmMTHLO9pE7+Ujz+O3BdK4ABOBH+PxROUzR
	 tIo0bTpyww1kLoXQhyDv3Boa9nkbjKFflGjG/IgxNVfT6IlhxVcK3qzCDovRpvYggjJs6
	 DKt1ZKJgK9x0VziD5K3mA7nZHDxdiZnYU64wJK626sjI9YcousQsbc54n0YHgOfmGlFFw
	 1NYAIk9pjdjr6JQsW/MiJT9c+A2FhNtQ2Rx24jAzZQZw3lTjAjm8BJFPstrvcvnQ2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JX+whJ8Iy+obt38/up8oFUEHcp2MQQlnbLtA46AqaXw=;
	b=GXW8dNo56K01tV+NeZ0CEPee3HhUJnEReoeB5Ndv31N5CAfbrzOxcbXxpTcdxqaUH08m
	 N4Rln2/ahimSC+MlEgdjIIhOUHBXEE3fNhvw2hScaXmZ6nQSKCz35KYV8pnUohqguCll5
	 xnXehxbgEpyrzxwWp0LDseIgGiHeEgKJ+5dc87GUjrMe0Y4ug4wyIH1o4aks73zyxxcMi
	 gyueIqpCy8qWZHwmEGvOsv7i4hscXCUdjXOcyH7COjZHlUK8Y3oupdpj16x8X6JaxIO2/
	 z6AnPi+wFGa4l5DzRBdrH4EMc5t047QKlvoXp2I3vRCln8QLshHYEBaUZTNeZQDTkeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WUwyUDxX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3229606A325;
	Thu, 10 Dec 2026 14:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WUwyUDxX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24D781F0092B;
	Thu, 10 Dec 2026 14:19:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912384;
	bh=JX+whJ8Iy+obt38/up8oFUEHcp2MQQlnbLtA46AqaXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WUwyUDxXNPNba4kkXfQv1bBZaNq0i8qRU/KrY6R3ewfnIB5HgfQwZiVJ9y4l7EZPS
	 E0XpSv7dkO3hSiv9ZVrQLU9GYSQUPNQahI3fxTw24+XmLM0NLQ2DE8ZuuEAP3hUclw
	 H3yDmz4PzeiR/RYtHedkYsXoJT0pFbYVQ3+DTAeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 295/588] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
Date: Thu, 10 Dec 2026 14:36:07 +0100
Message-ID: <20261210134039.634139235@linuxfoundation.org>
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

From: Haoxiang Li <haoxiang_li2024@163.com>

[ Upstream commit 0743a8f035c5c4a043712d1e0e34776e7e41bc71 ]

mtk_hdmi_get_all_clk() acquires clock references using
of_clk_get_by_name(), but these references are never released.
They leak when a later clock lookup or subsequent probe step
fails, as well as on driver unbind.

Use devm_clk_get() to automatically release each successfully acquired
clock reference on probe failure or driver unbind. Remove the now
unused device-node parameter from mtk_hdmi_get_all_clk() and update
its caller.

Fixes: 8f83f26891e1 ("drm/mediatek: Add HDMI support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261119031734.2797802-1-haoxiang_li2024@163.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c b/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
index 8529de953ec7b..c41b347def5f9 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi_common.c
@@ -199,13 +199,13 @@ void mtk_hdmi_audio_set_plugged_cb(struct mtk_hdmi *hdmi, hdmi_codec_plugged_cb
 }
 EXPORT_SYMBOL_NS_GPL(mtk_hdmi_audio_set_plugged_cb, "DRM_MTK_HDMI");
 
-static int mtk_hdmi_get_all_clk(struct mtk_hdmi *hdmi, struct device_node *np,
+static int mtk_hdmi_get_all_clk(struct mtk_hdmi *hdmi,
 				const char * const *clock_names, size_t num_clocks)
 {
 	int i;
 
 	for (i = 0; i < num_clocks; i++) {
-		hdmi->clk[i] = of_clk_get_by_name(np, clock_names[i]);
+		hdmi->clk[i] = devm_clk_get(hdmi->dev, clock_names[i]);
 
 		if (IS_ERR(hdmi->clk[i]))
 			return PTR_ERR(hdmi->clk[i]);
@@ -299,7 +299,7 @@ static int mtk_hdmi_dt_parse_pdata(struct mtk_hdmi *hdmi, struct platform_device
 	struct device_node *remote, *i2c_np;
 	int ret;
 
-	ret = mtk_hdmi_get_all_clk(hdmi, np, clk_names, num_clocks);
+	ret = mtk_hdmi_get_all_clk(hdmi, clk_names, num_clocks);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get clocks\n");
 
-- 
2.53.0



