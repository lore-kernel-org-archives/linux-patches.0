Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914516;
	b=XPiYxAtnkEDDtosOiI24StY9NO6ORoS+BG7na+XMjTKmsDm4klTiirwTvQUZhzEhKNzU
	 5p2fvkIfn1aglE7lq1C/x1jTlCXhD9WzFfrvwAlO8unZL7OZSeUEHsuS7MDmsSCQUVwb2
	 DWsLLNs3K5tnoP2nM7DB1J+qAMTOmKFDpG46RIcL7R4a9eVvnY/CDG5DJwDwBzTbJ55XT
	 l+T0uO00JdhCTMkVr0QeonVoIZLWiVw8PInu7plz1ofRtypMLecMcXMvYEWv1bdWvAAV0
	 ZZXIzRWWL4WXvF0fCpmcgCCubU4F6HX7yRVOilaHfDPmQbUptX4VcFdq2+I1+48FWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPWp+0ihvrspOrWtOnyYPTtiWw82Qd/xA9CVnP6bQQc=;
	b=XKmB8y8NGrc4Lao2F5uFbwQv4AwPI6m39+aIHdgp0nE+G/avpkWF/EI04PXR2+8yErJ7
	 aQG5FUDX4yHQ1Uu80E0n8RZrisW/YNP3cUtRDv+X77q975zj5dpqKLtw9AsbGmr+aFsfh
	 oUX6cr1vwrArX7c4flLiJS7XlTrRPvuI7P3/k8BKd+JNPe4ByTEcQXnwknpQ3j86qa+s9
	 lWK5yvrFSAGH/YvayYWknPee4xsF/TS/FnlNUwOub8/p+RTiQR4cm4v9KKD4JLjODENqV
	 H5j/b4SXJ4b+Uc6d4vPk7R5fNeSjeoCs8h9uerPEBaiyznbRCvb4LuKnDhSL3xgjXvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Q/HY9/tA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9E8606A325;
	Thu, 10 Dec 2026 14:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q/HY9/tA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B411F00936;
	Thu, 10 Dec 2026 14:55:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914516;
	bh=CPWp+0ihvrspOrWtOnyYPTtiWw82Qd/xA9CVnP6bQQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q/HY9/tAr2k6CQjDLEf5cQtmQY/uGe+70BCzZxQ7nhd/YKZBIShrvFy/akZEEdOtZ
	 iWy6m4mjVdZ/j5V85R1x6IznIHFJjsm/TJFoacjI0/PMVfMxdV/a31/VqKsnsDMe8t
	 rjzkgupzh1znu+jiYA6QLzB2MWriubO4WMmBnZ6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 294/592] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
Date: Thu, 10 Dec 2026 14:36:05 +0100
Message-ID: <20261210134039.898924480@linuxfoundation.org>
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

From: Ilia Snezhkov <iasnezhkov@gmail.com>

[ Upstream commit 9f2c6b69cb73d3317f89b53a62dd0a9d7414be4f ]

Per struct mipi_dsi_host_ops .transfer() documentation in
include/drm/drm_mipi_dsi.h, on success .transfer() must return the
number of bytes transmitted for write packets or the number of bytes
received for read packets.

mtk_dsi_host_transfer() currently sets recv_cnt = 0 for non-read
messages, returning 0 instead of msg->tx_len. Callers checking for short
writes against msg->tx_len observe a spurious 0-byte transfer.

Return msg->tx_len on successful write transfers.

Found and drafted with an AI coding assistant.

Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261126003311.49008-1-iasnezhkov@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
index 3080bfd4fc563..82b11b8e2eee7 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -1132,7 +1132,7 @@ static ssize_t mtk_dsi_host_transfer(struct mipi_dsi_host *host,
 		goto restore_dsi_mode;
 
 	if (!MTK_DSI_HOST_IS_READ(msg->type)) {
-		recv_cnt = 0;
+		recv_cnt = msg->tx_len;
 		goto restore_dsi_mode;
 	}
 
-- 
2.53.0



