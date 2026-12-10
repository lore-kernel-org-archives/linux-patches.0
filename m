Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911978;
	b=cVKQ6Sy57zjf2Ss+PqDks+QOo6HgZTfyV8JeB3Kr6+8Cx8YX020T9mBw7eB2JYfGbSkb
	 T93qxCnJmo36snznS8eFefPU+wlz4iTq6BuFYOPtSbpJsWD5REEbd81Flm9WakWMWBtAc
	 16lCG0GbSMjSjYVsGDNsi8XBOzkDDodRpQvDVus8nkgbPAFZKUTWNYk6YnJEjVpxv1abE
	 Htkf+ievzxKr5Zd1islhYLvACZTvMrLS6i51d+rQU8m/hr6cw+yibfiLdaMrwfy12rVuR
	 YahX5sWT352aF8wa2EoX9EpukFNnqRwW2y7FisDyGmnbCH8/g1yB4sTSz9YbiOhyrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HnXSqYpOiW2GM76GPQqV4Bnof6OKy1gDJrxZXvysg7M=;
	b=LxN9ez2zAimrqENMFK87VXeN950af5qDY+8i394uIXkbeMUKJOj1vOH+ofAg1SRSyjhE
	 E9OS70s/W77kercRt6ATo+qRKsUxg5UUqABKlVRoZlxHej3AMq4cA7f4bKHZWMaV3WANt
	 OfZqC20uL+EtPGer+V9kKBO13Kf+VuCvcnn+VFxT7pWYhKPGPmWwTZs3v/dJZlrsaWrRd
	 +6dDaZnqnYy+gwmEbY+i8wLdLEWG1E6NbAdYRBJ4hvcC7kv9bS5sijxWit8BZAn6cA98e
	 PPUk5tamcFMnDc6FGVgdeQAGr430MsLroBjimTXREzWOntwpxhZLTS40SkR7N2x+VAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+DhWzXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737AA606A681;
	Thu, 10 Dec 2026 14:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+DhWzXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B981F00936;
	Thu, 10 Dec 2026 14:12:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911978;
	bh=HnXSqYpOiW2GM76GPQqV4Bnof6OKy1gDJrxZXvysg7M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+DhWzXsN3OhyquJvzbDljhe2ZjAI5KvfHVZHTfpdwdPf9qR5L1UXXVVOXrshhknw
	 rsGr3oROpOwh64HPbH5yPVXiU+jOEpng1VGuuFyYBumfTKFPXezCBEyhaY2Q6Srz2k
	 Y/sMfrFfBBknqB5C6kVYtdR4NmGH/obo69v7XrtQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	CK Hu <ck.hu@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 152/588] drm/mediatek: mtk_hdmi: Drop redundant clock retrieval in mtk_hdmi_get_cec_dev
Date: Thu, 10 Dec 2026 14:33:44 +0100
Message-ID: <20261210134036.009842416@linuxfoundation.org>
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

From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

[ Upstream commit 257dfd9e204fd0245d5e309f2b5ddf9dece576da ]

In mtk_hdmi driver, when the CEC device parsing logic was moved from
mtk_hdmi_dt_parse_pdata function to the new mtk_hdmi_get_cec_dev sub
function, the call to mtk_hdmi_get_all_clk was kept in both functions,
whereas it was only called once in the original mtk_hdmi_dt_parse_pdata
code and does not need to be called a second time.
So, remove this call from mtk_hdmi_get_cec_dev to keep the same sequence
as previously.

Fixes: 7485be967f7f ("drm/mediatek: mtk_hdmi: Move CEC device parsing in new function")
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20251023-mediatek-drm-hdmi-v2-v11-1-7873ec4a1edf@collabora.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Stable-dep-of: 1685620b70ec ("drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_hdmi.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_hdmi.c b/drivers/gpu/drm/mediatek/mtk_hdmi.c
index 306e2c9073114..8ee6491eaeed1 100644
--- a/drivers/gpu/drm/mediatek/mtk_hdmi.c
+++ b/drivers/gpu/drm/mediatek/mtk_hdmi.c
@@ -1358,10 +1358,6 @@ static int mtk_hdmi_get_cec_dev(struct mtk_hdmi *hdmi, struct device *dev, struc
 	struct device_node *cec_np;
 	int ret;
 
-	ret = mtk_hdmi_get_all_clk(hdmi, np);
-	if (ret)
-		return dev_err_probe(dev, ret, "Failed to get clocks\n");
-
 	/* The CEC module handles HDMI hotplug detection */
 	cec_np = of_get_compatible_child(np->parent, "mediatek,mt8173-cec");
 	if (!cec_np)
-- 
2.53.0



