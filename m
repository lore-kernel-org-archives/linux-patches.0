Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911077;
	b=JNxe2hvt4bAvS/nrGsJj5Rf4DRrxP17kC4wuvH2FtSpkpRGB4NzNthkwnEeLIJ3fpZY6
	 W+r1a4OtQXpOuqWJs7CgBnLxuCNqFCOvLPQAsKDzVoOWKh+VqBF0xGwn4F6YyHVTnWxYO
	 oSIjKxV1V1r7OTCpqkouVJJ/0Q8npXdtajAajEblpjNnMTy2X86B72pr0RO1JX6NRCSjE
	 01sSjsnUWvC6PEQn7hc0O7Yyc8XxWcXpyHbmthMiODM+PuCCecLSp/niIQJiihtdLuFu7
	 /ZXjWMx0uL9E7Un19gAHPAZaJtKJfECPDWc9bST+luKZmoOrHmaJwvC1b+O2ND2ywCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFTHzyrCDyep9l4xD3+yFCACeoyk/3uWnnJSiL0F75o=;
	b=g2/RygFDB+qI3S89y6ZT6uL+b22vNsc+GuoTjprKf1uF3RN/JrOysnpaoYovZya9ok1l
	 FSg90esFmn0Qy79wi39kRcAsNIpaqzE95xjZm3igGMi+edSHYE9PPOIG2tqs9yZbFpslz
	 0vsjqbLS0f9EeYOIyFD/s0yJG95zS1fsGxx8jx00aH9KwTCWTFmkhiwfj0dQc56da1PdD
	 tQS+CbtQO1xQrR0nGoLNG+ah3bLyjk9lzpgxQimphBeT0LjEFBI43A/7Xw9iuabI+Wo10
	 ztnZhWDQO06O9QhCSTtdcBqlU+swdkTKEcEXobvqQkfyPMttWmzkz15hRJG16s8lUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zVt/U43x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C95C606A31A;
	Thu, 10 Dec 2026 13:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zVt/U43x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3391F0092B;
	Thu, 10 Dec 2026 13:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911077;
	bh=lFTHzyrCDyep9l4xD3+yFCACeoyk/3uWnnJSiL0F75o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zVt/U43x4eo0bj+4CoWtRtiuojxsRUADBshURkoxFW/e8iUAw1gwvS6eEMEocvHeZ
	 vAt1pHcRbfodhJFXgcEXAga5DgSfprFMU4j5Pz3aLYWYGmYGg4XJDogozpBEVVIZM9
	 Ty2YpmBNQnNZbv6U2i7kjAnEseh7uW7PpMX/G9HY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 340/509] drm/mediatek: dp: Unregister child devices on probe failure
Date: Thu, 10 Dec 2026 14:38:07 +0100
Message-ID: <20261210134032.359425583@linuxfoundation.org>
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
index f656b85b84212..9ffab0b82b2c3 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2805,7 +2805,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 
 	ret = mtk_dp_register_phy(mtk_dp);
 	if (ret)
-		return ret;
+		goto err_unregister_audio;
 
 	mtk_dp->bridge.of_node = dev->of_node;
 	mtk_dp->bridge.type = mtk_dp->data->bridge_type;
@@ -2839,27 +2839,37 @@ static int mtk_dp_probe(struct platform_device *pdev)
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



