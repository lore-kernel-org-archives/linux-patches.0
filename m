Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911088;
	b=fI4tuikwP5O13nGqGCaZJmAOfX/LIVygZIOluaYSzQRqDYXpASpKcECQtlD0qtO59goj
	 lmnaw9/lO1tWW96KyxhIzdnvGLecgBJxkAHzVTwSCiIJBmhRKqP5dyHGhotHLtluK3uyI
	 V7FXFi8FLYG+gVs6X8jnjMRu/1GICnXdTAgeV5DAE2GPar2jnYOQxBvQ7z920N+CQfwH+
	 YzQXUypdNwHI0mZoUx1fBT7LVPjeCJJ97caMxnZp5Wp9uhovyHhx7qCRbYWubRCv9GwDA
	 evOslGKCqeFebIS9ZJNwLNqPcBHkqB6MpN/wTHZ+t6NITW8RbPf9oa/ie2hAoiuNVdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CvwkuVZCBD+hU+olUXjqQfz3ey9wED1SHmqn9VcGAcA=;
	b=sYK2bTFcXUKgMk/VGEhFpRHwtADQPTqj8uur6obXqQCbUXzRWuPH4Yf6RIF0dD6sAfh5
	 V90HaUpJfNbH73OinRYLsmUXXGBHNKzQxcbb1YNgeKAC1o5kO6xa1TgfIgjrkeh7drxbD
	 9PQD/1WzrsVkIxhdq22Swkr2cQ6+FauCDVqQlTIQM0zKGLg7ZfrVsxOR/SYbwu6Ax5iBH
	 XXmMNHhGpNTBIEqK/BArPfgbYae4rT+yeGNHqN0LuJuktoWqfP/XZfOfY40kCPbgoafxh
	 6Y3Mq06vWCX28IBaUF44oYvZSgCcNHJKOXwY0EV6J2HpvBEKTHS4gGaJMLQW/D9C+Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqLcZGyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61043606A31A;
	Thu, 10 Dec 2026 13:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqLcZGyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B58F91F0092B;
	Thu, 10 Dec 2026 13:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911088;
	bh=CvwkuVZCBD+hU+olUXjqQfz3ey9wED1SHmqn9VcGAcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqLcZGyIJ+RSRw/myuZZOeNyMJ+hjSo9kSubk2jdpr6hh/JbimuMkA7Ag3St+RmVu
	 mnGsL/BKNsg7ffnnLPNdJdvpLgEPQfAfaPkzzNiZOTtmXiMeeUyZKSHBPEg45iyBz1
	 Lt/ypiZY4Vps8BtBBjvcPOYJ2rN0oYU2f66lWk9w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 343/509] drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
Date: Thu, 10 Dec 2026 14:38:10 +0100
Message-ID: <20261210134032.442904071@linuxfoundation.org>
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
index 34c9d8c53ec2d..41ba13c0a1e00 100644
--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -1151,7 +1151,7 @@ static ssize_t mtk_dsi_host_transfer(struct mipi_dsi_host *host,
 		goto restore_dsi_mode;
 
 	if (!MTK_DSI_HOST_IS_READ(msg->type)) {
-		recv_cnt = 0;
+		recv_cnt = msg->tx_len;
 		goto restore_dsi_mode;
 	}
 
-- 
2.53.0



