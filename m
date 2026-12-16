Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441591;
	b=aAo/bHJzeQJgcQMGoFQsrUQz9+oxFQS6+NBFts8ehaV9Y0FWdvFIENAAAf2dxLfT7xG0
	 Df7Lr+n9MRX0gXb3H+1OyU/KU+TMFdBG2/HLzHvemtWmpD7m2lzJFqjWl1eeW6fzmf+or
	 7mlDVOH0sjyEQOLf0zw75bIQ60GaZgD0Vb53CEZ8OdWssnUWcyFXMzEFnQAIW6U5+wx39
	 eGpaKWQ0ZAhSmOym8bYPumRcpvVMC2IYfp4w6DOp3P+ou4NYiH8CqfWbs5wdoWaGtPoRv
	 kT1Kl8cERxeVDxJiL18LX5hq2aujqR48Gb2Am8fE+1LcWtfQ5UWBSOiU6Ecb610Wnbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kws22X/38msXv+XEccPjKHMJ3a0V4ThhIv7n3bG1KWg=;
	b=cCHezbwrmSmkjB4NuSfWr+jag3oMLPk3EIf5mXfCNbw1dv8lOQKTne5dcMIykngkxAoX
	 Wn0KfgjUcBENAbwCMO1/2GIu3s322fpEJ5tT4S4HAMkXz8ly4qBA1FHWkjByomsElh9FG
	 ZbUcvnprKQuKTUU7jJjjwrr1D2I1eXs+VpzOj4ypemBmzfJ0Tjpc3JM+QMVlBG+pmow4l
	 u4rseqqfOw74kJEoxkn4S9nKaNRx1dGkbcQsBdfrawEaBaM0OZiC6zdzCKH1I5Q935nDB
	 tS6ndLrRULbcndlj7NJW5NDKk2hODM8s/S6ZV4WUtkMLVc+UD4aYKLiqKImK1wvHnzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mm/mXovO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954F9606A31D;
	Wed, 16 Dec 2026 17:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mm/mXovO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF6DB1F00936;
	Wed, 16 Dec 2026 17:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441591;
	bh=Kws22X/38msXv+XEccPjKHMJ3a0V4ThhIv7n3bG1KWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mm/mXovOKnPBzji5UQYyjXzDLaGUYSCFR5EfbCuT2SY49y2ja+dQWZsxHFEOKt45o
	 ZTc9w4Zv5anZfhqdC9RccF/wQtu5TSdYPFo2QxyIAsMp+mpY0xeNMd0zGAlvcveR3W
	 52qC4LD3P5hkm1wEFzjAQh8CTb/t3lTUaJQey9D8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 480/747] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
Date: Wed, 16 Dec 2026 15:49:10 +0100
Message-ID: <20261216145318.975482491@linuxfoundation.org>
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
[ sashal: Adapted the change to the original mtk_hdmi_get_all_clk() implementation because the shared HDMI code was absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 93ec81d088a75..1dc3517ce1152 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1145,14 +1145,12 @@ static const char * const mtk_hdmi_clk_names[MTK_HDMI_CLK_COUNT] = {
 	[MTK_HDMI_CLK_AUD_SPDIF] = "spdif",
 };
 
-static int mtk_hdmi_get_all_clk(struct mtk_hdmi *hdmi,
-				struct device_node *np)
+static int mtk_hdmi_get_all_clk(struct mtk_hdmi *hdmi)
 {
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(mtk_hdmi_clk_names); i++) {
-		hdmi->clk[i] = of_clk_get_by_name(np,
-						  mtk_hdmi_clk_names[i]);
+		hdmi->clk[i] = devm_clk_get(hdmi->dev, mtk_hdmi_clk_names[i]);
 		if (IS_ERR(hdmi->clk[i]))
 			return PTR_ERR(hdmi->clk[i]);
 	}
@@ -1429,7 +1427,7 @@ static int mtk_hdmi_dt_parse_pdata(struct mtk_hdmi *hdmi,
 	struct resource *mem;
 	int ret;
 
-	ret = mtk_hdmi_get_all_clk(hdmi, np);
+	ret = mtk_hdmi_get_all_clk(hdmi);
 	if (ret) {
 		if (ret != -EPROBE_DEFER)
 			dev_err(dev, "Failed to get clocks: %d\n", ret);
-- 
2.53.0



