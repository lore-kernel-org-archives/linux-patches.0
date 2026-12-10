Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916050;
	b=i4CwZ94p3wXrA4MDa40h+/EOxTIj75VJH171AEeqp3rnxwjzkc94etUJL2/7oPFGphO1
	 /eMSIo1KzrI28mOAvylLIqgII3u0ME6Kl42RjDyGTpwlFsqzE2DyY2Jch4TTSXJPm5JjD
	 G0IZXNRSo+7/99SWNn5B2imo8DnUdhbRGdviyNqcZTGUYgrkp12DfnC6amgD9b6MzSxLb
	 FCfgt1rq/4oTP8qM4iMF04DgZE8grRTw6+s3RQ+i3L2h5BzVvMLo9bwU4JuCKlN39sbBb
	 +4JRlxEqrX8xbL3HbfOGsR4a7OxQ/s7j0H5n0+GPp011DaE6Esd7IjyLJxHFWeGG0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jaEyV5/cBsCjfO/ZkOp0b2IMDPWS1YbIgI4Ttdl3Nqs=;
	b=2uY8VbkOQ29LvUJLToXGcJB9B3W2ut3sFI194TK7c+BHXFUEexgx2nYY9NwI0xewi0x0
	 WZ5Tp9XevCXiAleo85AwMIyv4sEZzRPnnGQv275fwXlamDDqfXApOV68j4mcvAm4vSGT7
	 R1bFy8MpcpSU2Zvg0EWcDhKDQsQXVEIVJAF9LwU4bXOjG651pMiBSlnwePmKu7oJ6dEIh
	 VpdOytSg9jCJr0mDU20KZTpJj8hIesLkSeSelLxtAd1RXt6gMqW0GpcL0sReXvSF7Gtu1
	 I2F8w8Q9PGenJ70yEXORme+GY0CKas21vnNfWxJJUdQsvCJm5bsxDgy0/6KxHT2U5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PDIRSEVf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48F4606A327;
	Thu, 10 Dec 2026 15:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PDIRSEVf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445261F00936;
	Thu, 10 Dec 2026 15:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916049;
	bh=jaEyV5/cBsCjfO/ZkOp0b2IMDPWS1YbIgI4Ttdl3Nqs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PDIRSEVfhoYA7WW2Kw9HyeN8qXrkHJd6nyypr+F4Ka08VmUBn4q0cnJeuvoOxDHdA
	 3xiOWjr6txdIVurBY0vvyRwPnAoJ9IMcZ9lRLJ8fgufq7uXGERqRUONjNz7Lc0wzOM
	 M5lM3kmC3xYlRu8WdopFouJEefK4n+ngipR7fxKY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoxiang Li <haoxiang_li2024@163.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 226/502] drm/mediatek: dp: Unregister child devices on probe failure
Date: Thu, 10 Dec 2026 14:36:14 +0100
Message-ID: <20261210134029.207726340@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 0cc3e2318754d..717b2010d2ac8 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2664,7 +2664,7 @@ static int mtk_dp_probe(struct platform_device *pdev)
 
 	ret = mtk_dp_register_phy(mtk_dp);
 	if (ret)
-		return ret;
+		goto err_unregister_audio;
 
 	mtk_dp->bridge.funcs = &mtk_dp_bridge_funcs;
 	mtk_dp->bridge.of_node = dev->of_node;
@@ -2699,27 +2699,37 @@ static int mtk_dp_probe(struct platform_device *pdev)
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



