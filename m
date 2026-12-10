Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917332;
	b=McUa2e21Fs+pXjMIf3hKh0IzT5iwtdTQ1BZ/T0gxWDzOD2UZMC4ZD0G6FU+k4cCrGpUr
	 klCkVubouDR+fh5noXkW3rRhdZN7td8hP+PGpMhaR1RVxcoGZwXC4bfzM6xZNarzc5Hq0
	 8I+FfhBoB6sZWPmCBoQPr+9hQZ3uyEOY2Er1jLYBmIHTRscBMI7IOT/36OnnbFA9BkNzE
	 JTZP+Mkd9pPibe2Gd1bH7eCCwBDH+e9whrms1Wukc28O4sH/wtZ4WB5lplYf8zNFiQGXP
	 UyS3UNrFCIiIsjTsWOBasMoQlUVh4fcHO9P37yuyk9PyRBAjIgCkjaXqFskesxMMSTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DDwfmr0HR2owzBqsARsWodQ0ta0oEQFNQxDaQ+y0y5w=;
	b=dCibLRPiqa90bPUmI+eS1kSi+fssLjvDO9OHvUPxbyo9qXHVOzsBu1exraOt3fXuMago
	 2WOli8H72LiKre8BgYECFDRdy/oYk218k9GpY/CGRm6SzO0KLHjkJ+E3nwQ5MgV8wMLxc
	 vN8JtPUZtNdBJ3Mv8H5weDI2AYkw2uf8G6SSC8W8OG04ma5ygIa49a7OBKiVJpfUC34v4
	 x7LBWSwP80uKmfHxtRSVxps3vGFbblzjY5/jnD1S6+QEdeyuAvx/P8sKj9HxboAs+UAsb
	 ltTN9aDsydCpuEXYorfP66ZPezmA+ra1rDv0faGC+giNbtrvDMmx4wiUYoz/Fb1fxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQYX0imK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB6B606A325;
	Thu, 10 Dec 2026 15:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQYX0imK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F14F1F00A06;
	Thu, 10 Dec 2026 15:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917331;
	bh=DDwfmr0HR2owzBqsARsWodQ0ta0oEQFNQxDaQ+y0y5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wQYX0imK5Gr+Subzv9nrBL0wLIPm7Qe9nUctfzf0f40/1Yr/Xbcil60BMdspaVZaN
	 QT8Bq35AUz5UIY7budDQsODst+o9EReWI9Qr28HIo4FGunxbifGyOxQk02iAsObq01
	 SdR0a/T5bPA9pEL+ihoTSr1vJMbpS4QDGYYe+2+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 185/443] drm/mediatek: dp: Unregister child devices on probe failure
Date: Thu, 10 Dec 2026 14:36:28 +0100
Message-ID: <20261210134025.029085343@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

[ Upstream commit 3b6ff7b91e9aee6eabef6cdec51e3a8060f1fa36 ]

If PHY initialization fails after the audio codec device has been
registered, mtk_dp_probe() returns without unregistering the audio
device. Later failures during eDP AUX bus setup, panel linking or
bridge registration also leave the PHY device registered.

Add error labels to unregister successfully registered child devices
in reverse order before returning the probe error.

Fixes: e71a8ebbe086 ("drm/mediatek: dp: Audio support for MT8195")
Fixes: 214a0944e664 ("drm/mediatek: dp: Use devm variant of drm_bridge_add()")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261119022523.2767735-1-haoxiang_li2024@163.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 263961e988f26..da6bdbba6d6e4 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2640,7 +2640,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 
 	ret = mtk_dp_register_phy(mtk_dp);
 	if (ret)
-		return ret;
+		goto err_unregister_audio;
 
 	mtk_dp->bridge.funcs = &mtk_dp_bridge_funcs;
 	mtk_dp->bridge.of_node = dev->of_node;
@@ -2675,27 +2675,37 @@ static int mtk_dp_probe(struct platform_device *pdev)
 			if (ret == -ENODEV) {
 				ret = mtk_dp_edp_link_panel(&mtk_dp->aux);
 				if (ret)
-					return ret;
+					goto err_unregister_phy;
 			} else {
 				mtk_dp_update_bits(mtk_dp, MTK_DP_TOP_PWR_STATE,
 						   DP_PWR_STATE_BANDGAP_TPLL,
 						   DP_PWR_STATE_MASK);
 				mtk_dp_power_disable(mtk_dp);
-				return ret;
+				goto err_unregister_phy;
 			}
 		}
 	} else {
 		mtk_dp->bridge.ops = DRM_BRIDGE_OP_DETECT |
 				     DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_HPD;
 		ret = devm_drm_bridge_add(dev, &mtk_dp->bridge);
-		if (ret)
-			return dev_err_probe(dev, ret, "Failed to add bridge\n");
+		if (ret) {
+			dev_err_probe(dev, ret, "Failed to add bridge\n");
+			goto err_unregister_phy;
+		}
 	}
 
 	pm_runtime_enable(dev);
 	pm_runtime_get_sync(dev);
 
 	return 0;
+
+err_unregister_phy:
+	platform_device_unregister(mtk_dp->phy_dev);
+
+err_unregister_audio:
+	if (mtk_dp->audio_pdev)
+		platform_device_unregister(mtk_dp->audio_pdev);
+	return ret;
 }
 
 static int mtk_dp_remove(struct platform_device *pdev)
-- 
2.53.0



