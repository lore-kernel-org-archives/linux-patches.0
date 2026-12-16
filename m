Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445183;
	b=DwHnVBew1fTs3i+6dG+jMMg6nZysL98Pa1BWP+dyd4aUywsV06Ac/+ms/HauN1t9nKQu
	 SJ1ODwAveZExWGxKbpE6FneaNe8IBlsZReQwCGaVCUMoUIy4aBdoDrkYQqOiFRVj9qwK0
	 bqXn/0yYYqInNOzfic231PhHMtaMbNMvO1rf1rA3WQkSuPZOUjGilTcBOphi3iIiroalC
	 +uSNnEZELrJaZcnYjB6KgsERnDw10y8R7tnzGESBOgrOO+xivRuvmk/TY/TtN/7C53XId
	 78Ns5O+rfaWUwlqilBNKhYVZBwkSF7pWT5LNongZD1jzJhrtlqm0P2LpPKT00I2J/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445183;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PfeX/uZ4EDlnnY9jbtioH23Ioq9JAxS1WvmmwYHddAI=;
	b=xwsgikxn2PkUBEJ/cAjKRX+snxOMEtn9+fbVBz78dtX5/tPfVkZjnXVKDeeCNvGxfW64
	 iR88/J0lKIhpr4XrDB2Bd3ztwEu6RG4g+3D8w5I7M8VDNmTe0V76rTtw4XhrOQzf2jBcr
	 ep6sLbg2EZRp0ROXJQ4D6usDZgrVp7My+0W+JE26hGHW6B4/gLmnxyApjdVPWwhyNBewg
	 8pYtHO6Ht6LZerUR0czG7KaklPzaspQmb03m7E9XOPCX7nx/lsaE9Cqy5vStuf6FBn2Rs
	 ljgSiu7rycbDWb2aHHUqoBoKk8XT75VdkpbFHYqp15s3g60GahnzVTzoCItEhKuvycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCom2aMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75454606A322;
	Wed, 16 Dec 2026 18:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCom2aMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCD81F01562;
	Wed, 16 Dec 2026 18:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445183;
	bh=PfeX/uZ4EDlnnY9jbtioH23Ioq9JAxS1WvmmwYHddAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCom2aMzGV1nuKacJ/kJprXz8c7LPzkUkgSz2Y2UgSB4vZeRTxy2LCZU39Yx5ia+s
	 lNqGzj1J2cEE+nud/VH2VRuqOEWdDWavBdurxnSqlkX/ID+5ZW7YG+1TrHoq/5SzPG
	 oYPoCdmROG6Ggq4LwkJgTmconIRAHh2Pzm4RxTVI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 371/540] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
Date: Wed, 16 Dec 2026 15:50:28 +0100
Message-ID: <20261216145256.579499940@linuxfoundation.org>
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
[ sashal: Adapted the change to the driver-local mtk_hdmi_get_all_clk() helper because the shared HDMI helper was absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 7997ce0ba763f..9108031f5def0 100644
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
@@ -1432,7 +1430,7 @@ static int mtk_hdmi_dt_parse_pdata(struct mtk_hdmi *hdmi,
 	struct resource *mem;
 	int ret;
 
-	ret = mtk_hdmi_get_all_clk(hdmi, np);
+	ret = mtk_hdmi_get_all_clk(hdmi);
 	if (ret) {
 		if (ret != -EPROBE_DEFER)
 			dev_err(dev, "Failed to get clocks: %d\n", ret);
-- 
2.53.0



