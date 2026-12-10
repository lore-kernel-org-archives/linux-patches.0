Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912379;
	b=o7S6/hpvlY0l9m03gTbezUWfGZBYPGBorP6edTDSgOzkVgVVqlr/uzoYDzgdM69RseYW
	 OCM/sbBQLLVR9KSEF+Kna+IkSxvM5igkrvzXMvjhwxWOc1mcorbNLuZ90KkKIj1Zn3ag9
	 D1NA7SyRjABxhAs+JElCoKathXXCb3PoAibbWDpy7RaBk0cCEF+Bn+Ft+f1begS6Db4Mf
	 2EmLwYt0Or/FGBBBdqMbtkt1CtugziJ+W7BR4qhrJm+wa4civlbhJxTktiEYF5D9Qsv3P
	 UQI76Bj38eFp8+GIYT8mXRiZ4713Qmc0grP+JilduiSMQdrc3s1KG2HAzBLms3/lSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tss0ecgYyO9tMF0a5H7xad6aUX8cfDIz1A8xIJ7hfAs=;
	b=x3ze9HyOxxvHPkHTywOj5v1GBmP3uXvZrceqaH7wrXi8Hfv4XvRmAGHSigaPpthJwL/s
	 7J5lOY4Io3vu5ihaZ2Rtegmr7PF0S2axSPG7KqjIgK5JznDKybn9rQLHDABFwgkrx635s
	 ot84cpThgiYO7QjieVunuDnwoaygpWo5PQLL3ZCuvTACWxCyYBaKyQzjjtyOpabhNIXuM
	 crRmfJJl6HcncQS0lpJPqefCXM1jx5Qa8dxvrJv2o4mHGAZD1Hdi5iker1Us4tAiNVRyC
	 4RWp99ofku4rTXSknUZsjfOSMW3WUvX04ejfIpARdxU/wFLC9FqpF6GpKJMN+nHSdPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ebkYiTSH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA15F606A31A;
	Thu, 10 Dec 2026 14:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ebkYiTSH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DDE1F0092B;
	Thu, 10 Dec 2026 14:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912378;
	bh=tss0ecgYyO9tMF0a5H7xad6aUX8cfDIz1A8xIJ7hfAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ebkYiTSH4q1I9JZ6IbgoAjlD6dHwQD15B/GOJE/dcogGmVj33qVMLQ4YLHka0RkEd
	 5MndlWsUmcPI5flUsyExPzJNiJUbG6RtjbZOKusT8xiqdn0hAX3a2Wb9PPuyQMlRrz
	 FIjRnN7MLAmyTMQnY7LGI1Eo9/WSXHi/pEmWUEQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 293/588] drm/mediatek: dp: Unregister child devices on probe failure
Date: Thu, 10 Dec 2026 14:36:05 +0100
Message-ID: <20261210134039.586478411@linuxfoundation.org>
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
index b0b1e158600f3..0fc9718ded52a 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2786,7 +2786,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 
 	ret = mtk_dp_register_phy(mtk_dp);
 	if (ret)
-		return ret;
+		goto err_unregister_audio;
 
 	mtk_dp->bridge.of_node = dev->of_node;
 	mtk_dp->bridge.type = mtk_dp->data->bridge_type;
@@ -2820,27 +2820,37 @@ static int mtk_dp_probe(struct platform_device *pdev)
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



