Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917312;
	b=EB3hhGQRUEmc77qGf8nWMu6iOCqtHLD4dGx7zTbaruAFaQziGrYDn6kJGjwxkODjFEbD
	 T5cIMvTAvs2XwKNJl3NzzvLJdsz5vYbmTGS/b5yKAQ8kqaiGEp4YUtDsOAW3mSEfii0A0
	 1vgB543RqoRlauQIFVaCw/4VXH+T8+PGhz4Vu+MNj8GIBbjzu/9lYzifBR9GhVhnNM9kM
	 ChQnd6nfKKk4bqOgf0/+oenBcIpYxADVksreLvZ0KgIhbyXCOzbUKVPrZccSeD0OAsrqm
	 wxBPI36wC/CyZjU5ES7Cy9WcxpHxm/PHXirndSmCiotDgrclbyE444bzaHW16rufmYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DZut+0AUvs8Q7i9vf73I13ooHiZwFPN7oQxWKv9bV0=;
	b=Y0L3UK5UfGn+9FPLki5rDZOEzQgqFVaibvGxkUdZ7gEmF5Vbt9oF62iq9ZWawDOjGew1
	 KmwH/5303AhDNZgl1eYXG7p10uII81OAP3Eb7s0pIdd+/1K/k7j3E+OkqyBTMvtRwqO1M
	 QHtB5HWpDur6suhbdg9smHdy6koCLkvx9uLckPROIt3J5zzsu0cFLVpEqsqjPfsUwg98a
	 5UEPA7unibPa/Q6EnuehmuT8dK/a1ul+0MMqchuYERMFjxiODyxhCDtNP/zjZ+1evIxcn
	 rhzjJFjvu62IV3LWYAWloJZPwa/MJuz0YsCqgzh9RIchxabczYo+6KP7olE6qyeM2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3fJd+ei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B42606A31A;
	Thu, 10 Dec 2026 15:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3fJd+ei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93181F0092B;
	Thu, 10 Dec 2026 15:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917312;
	bh=3DZut+0AUvs8Q7i9vf73I13ooHiZwFPN7oQxWKv9bV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N3fJd+eiXbmANpVx3vDMvvD6monEnXfgFFI8All4fYLl05QWeotZ/YT+k0ogJQUSF
	 Hbq40yldajqg9PVCRQSpAm54O+wkz2YRq/7z1gHWgtEfBKJnYTDmaKbcWHnVWAQZza
	 fjLuH24N+urLClzaM4yc4V9mPSbPePe2uoLW7H/w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	CK Hu <ck.hu@mediatek.com>,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 183/443] drm/mediatek: dp: Use devm variant of drm_bridge_add()
Date: Thu, 10 Dec 2026 14:36:26 +0100
Message-ID: <20261210134024.959709493@linuxfoundation.org>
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

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>

[ Upstream commit 214a0944e6641319dd0df9c9fe61755a908bfd4e ]

In preparation for adding support for aux-bus, which will add a code
path that may fail after the drm_bridge_add() call, change that to
devm_drm_bridge_add() to simplify failure paths later.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
Link: https://patchwork.kernel.org/project/dri-devel/patch/20230725073234.55892-5-angelogioacchino.delregno@collabora.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Stable-dep-of: 3b6ff7b91e9a ("drm/mediatek: dp: Unregister child devices on probe failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dp.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index 15dcc4a0d19ea..73006dbf16309 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -2617,7 +2617,9 @@ static int mtk_dp_probe(struct platform_device *pdev)
 		DRM_BRIDGE_OP_DETECT | DRM_BRIDGE_OP_EDID | DRM_BRIDGE_OP_HPD;
 	mtk_dp->bridge.type = mtk_dp->data->bridge_type;
 
-	drm_bridge_add(&mtk_dp->bridge);
+	ret = devm_drm_bridge_add(dev, &mtk_dp->bridge);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add bridge\n");
 
 	mtk_dp->need_debounce = true;
 	timer_setup(&mtk_dp->debounce_timer, mtk_dp_debounce_timer, 0);
@@ -2672,7 +2674,6 @@ static int mtk_dp_remove(struct platform_device *pdev)
 	pm_runtime_put(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 	del_timer_sync(&mtk_dp->debounce_timer);
-	drm_bridge_remove(&mtk_dp->bridge);
 	platform_device_unregister(mtk_dp->phy_dev);
 	if (mtk_dp->audio_pdev)
 		platform_device_unregister(mtk_dp->audio_pdev);
-- 
2.53.0



