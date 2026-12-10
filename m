Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914513;
	b=5PnqI7hpPsKjOOvb0b+9bIoBLzHNo5hDoIfGQBTwP2gj9k6ilxhssD8/UYNr+o9MQ9aS
	 Ppou3N3CCjcvG1DM1bP+aDS0mGa8yOKn4ajz14QsHBQJjWCrWGJi1io0Kf+fYPVlpRpWL
	 xsP4TuMhz61Dcb+b3b6QunNAc2Ni6CAkt1RO8XTrVNZsLLgvErFqer6Yl856XSjARvsgn
	 ImVT9XCbzm5PZKv65zEdp85sOj4auRt7v1pyTjpXmJec8Qvl/11LkNOV+6MP/ya2b9oOr
	 Agoar4uy0eO0BY7v/4OqB49Y+xjkjFpeUsrYrtB6Yb3bDtVnRvUzYPuHUX1QsvWeL4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8zCaO2Kq6qF9VRUc/wQdMH3Zg7a48RwFOi0hkgJOJyk=;
	b=aDrIn2GRzCl7nm3MCyuwAsFzqgIgTRcY2P8aB/IUdX7+I2lGNHZZSNUECej5d6TjYDEM
	 +X4Gf7bJX0zt1/TJmNOBecHIdmDklClbMJzAZDQQKDyQCw0hnKgYtuBPPVh/S8wF2zfwx
	 dOBCR8YhQEf/KAIpnOnFPu06UZyDQoAqOTjIroi2FTJdn6msRLvRZYrx9mzzz9oRrXFHi
	 pY5phfemechFfmQpXErwd9DVhWS3teFH2R2aUR1BAJPaFimuEPUyCuQQfr/j9tx0ZrAP0
	 Q2iRuPYVIkQ9f2IVc6Po99gDfoKzIRtriOm8c2Ut/n3yjf5UxGRgU88Ju9N9A0EidWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jAPpN7fX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29405606A31A;
	Thu, 10 Dec 2026 14:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jAPpN7fX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC0E1F00936;
	Thu, 10 Dec 2026 14:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914513;
	bh=8zCaO2Kq6qF9VRUc/wQdMH3Zg7a48RwFOi0hkgJOJyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jAPpN7fXow6fzZP626WTyIIzXTSYaGUk8z76ouXjnpahobuDPK4ZhhFVVQiM9lrQh
	 +lG3RQbR/GbVXwVCfu+mXmYI75Lgb9ZIwJntCWcW4u5i0zw7qp/n3mcdBHs1uu2RW1
	 xY/RT3fpWaFbhkb40P3iQSyYt76+9+alOJZt4NRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 293/592] drm/mediatek: dp: Unregister child devices on probe failure
Date: Thu, 10 Dec 2026 14:36:04 +0100
Message-ID: <20261210134039.871925793@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index c39b8f19c5b64..3568d56879851 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2760,7 +2760,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 
 	ret = mtk_dp_register_phy(mtk_dp);
 	if (ret)
-		return ret;
+		goto err_unregister_audio;
 
 	mtk_dp->bridge.funcs = &mtk_dp_bridge_funcs;
 	mtk_dp->bridge.of_node = dev->of_node;
@@ -2795,27 +2795,37 @@ static int mtk_dp_probe(struct platform_device *pdev)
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
 
 static void mtk_dp_remove(struct platform_device *pdev)
-- 
2.53.0



