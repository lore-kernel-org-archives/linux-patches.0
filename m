Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443488;
	b=J8L75JbFGIGjAH2KXOQ8pTP7nZP9+2At4at6QuEeb+A1ZRbqdfYe/7fOjJ56HKkly1Gj
	 UbWXCNRi2l3DQo6tw61STELK2NX86jZE7smJ3a8GAyGZh+mvo/0avBtBdMXr6PGorpxd+
	 AR6+r0fHALECZdfo+7SMgjPEiKrq6XqhXTYfaWSdyjit2lRmCkd3WocgFkxdWks4d0su4
	 3MzFqLniZ96nPjeO71IhxDJdz+NJoKRVbmfd1ZU+CvjtYx9grUqdPRRXVdF18rD7qUpaE
	 fV2XldbNsBzV/a4802dwGxc/TQdwrE5W/MM0m3/d+eQBq1NzA4DuqaFcp9st6fl1/CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Al1hExgdW65IWmtJlIFwlU34pZXeojEwzrVI+9kb2XE=;
	b=3zUev2TO+fpRwbIeQVJnlgkvtUDqHNxoQmb8rzmlfQCx2eKoWSO9G+dYGP1iR1TV+cPb
	 Zh84UXULNesoXKPnSSTuoh3Fq/qIsgNWb5wAc8XCEgjqBz31rYC6e90OU3+AieTuS+dvD
	 DU+j+jz9zvex68tNdYehkKBrnCW6QNi2Ja2fWt+9koBZtJCtA4aUTePKsTcRSzEfdJk9q
	 5oWOHKDu66z+Sztvnt+KWKP31bYAFKJvAZISEMmL8Bsq3BdPD5f1evMuwEXcXUi1ofO2A
	 C+jv6JlmU8YQJFUtP3+co4iVUZ5gXU3yjIuj+QiK6AmiabwbV9pXv1RvxBiEbQdtjiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgOuJ+4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECE7606A31D;
	Wed, 16 Dec 2026 17:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgOuJ+4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D87B1F00936;
	Wed, 16 Dec 2026 17:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443487;
	bh=Al1hExgdW65IWmtJlIFwlU34pZXeojEwzrVI+9kb2XE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jgOuJ+4osArydgR/DP1zDpTSBTJi4xhszdgM0B9/LJ3JEzGEafTvemtNjWCqKWGVI
	 nzgG13nZWCxq1sutVuz8DPcF93NBA2AzI8GZxVEY3T7JBVW+AVEJE5jRvE1TLvVbAb
	 85Z8mHTIJIazy7KgArCznfotUegUNpg3QYDkOOVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 401/631] drm/mediatek: mtk_hdmi_common: Fix clock reference leaks
Date: Wed, 16 Dec 2026 15:49:37 +0100
Message-ID: <20261216145304.682982348@linuxfoundation.org>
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
[ sashal: Applied the changes to the original MediaTek HDMI driver because the common code had not yet been split out. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index fefa96cc34a9e..2460d7d6cd3d7 100644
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



