Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911080;
	b=StF6EnScVF9u8IHKtCpp99yrzNKzpwuYomk7Qx1nHZyyy7isCUu2mgAhgBuMsEznlCDA
	 Q6qTAQgRedBd1bJ34OZS1on8DMJPsAAI+SgEfrk/6JcM10v+MjPvPr21UoDSAbhJNnbRu
	 0MOZPoKgjZPGriFcO/JZvaQTeNs8ULcOD8s6Zy7Y/vyES2QS9peN47OTSRtatHZGrTquI
	 svx2zVFVDWBa6HW/nmV4YsYBL+u5toGkdpr5ynVPez9wg54MQUh3YrmkZI9d1ZoT8rSxv
	 ppaW6sl6mpZ1FKugMOLNcnsB7F5xFT09OhEg3AmHFpKPZVpL2dSvWeSKY0/eCpSs9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zt62FA7gg06tcgwiaiUmkTOvR2SWwZCJyEKGkcKYQXE=;
	b=YdCpk8UQPu2vE8p3UBnXBAMFrHXdQ+QleQpBejkSgdfzqpPerSmClGxHtjLTYqmUPbXf
	 ybAW37b6pEIgnS+u/W1R7zqIFZ4dlWZXA+q6sLXpIiCcaMCOwy1x7Rra5yaVwrbkbgJat
	 TTgm0rZ8YKoPKwA2ZR4IP3R3toNeusVt6BVuGTfhHmzo4tSLS3Ns6WamBvu7Tj2lqiRnl
	 DT5ZyU24Hzla0VptqFhugk6MrP43d2hFP2TmOENQOheLL63w8oDENRUm8qD3Uy/RQiu7M
	 o542sm22G8A+rnRHM4eLbthdubl6xDKttG/uvuquRVx4oh5pQwq688ytQ6TGla9LdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=poxXQ701;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F02A7606A31A;
	Thu, 10 Dec 2026 13:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=poxXQ701
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF921F0092B;
	Thu, 10 Dec 2026 13:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911079;
	bh=zt62FA7gg06tcgwiaiUmkTOvR2SWwZCJyEKGkcKYQXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=poxXQ701vWxgfTR40TU+wMPl3ciONg1yGnw4HxOdiKNzcA1KQ4CGiFzk+t6eDfM9F
	 QXUxiLuL4GUz19fRH4E5WGZTBwdDpKE5OU5mIRJ/vQjMEPAgcKTMh05dn7aVhQdbZL
	 3wrRYuac54PnmqH3CnX3SfLqr7vZmaTpBT0fFW00=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 341/509] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
Date: Thu, 10 Dec 2026 14:38:08 +0100
Message-ID: <20261210134032.385720888@linuxfoundation.org>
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
index 042b98e5a5199..3fda1d4d97f40 100644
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
@@ -305,7 +305,7 @@ static int mtk_hdmi_dt_parse_pdata(struct mtk_hdmi *hdmi, struct platform_device
 	struct device_node *remote, *i2c_np;
 	int ret;
 
-	ret = mtk_hdmi_get_all_clk(hdmi, np, clk_names, num_clocks);
+	ret = mtk_hdmi_get_all_clk(hdmi, clk_names, num_clocks);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to get clocks\n");
 
-- 
2.53.0



