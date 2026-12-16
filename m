Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445239;
	b=Qlc8MmVTzfNQgQv87B2Z7PFsIaBjDN2J11VPHj5HomT+VOcZgVBiFaQowmOirfTSsNVw
	 w8Ssqu3lZ5WB056t0xoAn0UqZuZBL9GVGMxSNjebQ3cUEia0HNzICmLs0zJp/Lbv2PMXU
	 Ee9SszH8PBEPKtp2Y9jsa87DUqBRK2QoL5GmPKH4yVX20ch3htdP5J0kUDA2nKwR/HgZY
	 RTBvFFd5jqtW/4mOruA+0yIg43mPNehBqomcP2FyYZiyGQPidd1BZe3tW8azkWK3rDqZh
	 5Ld0uxHIFDippUkuITR+Y/l8XZvjw30+KfBW4OqdDOZFvqxrHQQ9WKVouKVlfaoidNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445239;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljjdpUHPgIQjLpmPE28lrBnwCflw9gWTw/zcRWaUnUA=;
	b=cAz6WTRSXZddMnzsBhnoqwDp+eZV8dNECjCrhEjA3D5SI3ezczamxBw2Gdd7xs5Uq2bh
	 X0ieqnByCsNhaXPhw1IwAb6bjmfGvE6k98uepTr0SMYchiHOYqwddKV6Vr/k+ei3bpiKq
	 cwjiLyOkWg1CHN30PR81SUxr/+0RxvFg9J18vlxSYDGF9hGR8c8Ck88qWcmQPikSNl/Rl
	 uMU1VU9cDF1EnTglQEBOhUc6il0IxPMeONGbw/3GA1aiV9TQb2A+eaUwMg+1cWfM2LQby
	 JKkTyovFq52BV51IxOxqLadw9wZ2NZJAdSBZYf8dKvWnLpZRnh+SS36NX/T/XK3MquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLJZkyaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F3D606A326;
	Wed, 16 Dec 2026 18:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mLJZkyaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555F31F01565;
	Wed, 16 Dec 2026 18:20:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445238;
	bh=ljjdpUHPgIQjLpmPE28lrBnwCflw9gWTw/zcRWaUnUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mLJZkyaJvkLBxq14oAO/rKF/qacLiqbvYiDZ+Wd4HuML6DRiXMo/NCfZ9CwPmRPMd
	 tP+nvKv4A2gqXCoAjxXb3xNzhVOI9DRet6DL8F9/QWWlE61Xx06xFjguJwq32hMhBi
	 1jYH2tisAbWRZuA8Sx1iizgZz1HbdNOPjJdH9Pqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.1 389/540] drm/mediatek: dsi: Fix handling of long packet reads
Date: Wed, 16 Dec 2026 15:50:46 +0100
Message-ID: <20261216145257.047170086@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Ben Grisdale <bengris32@protonmail.ch>

commit cabef82ea8fe03327c35590c2e55625e2874720f upstream.

mtk_dsi_host_transfer() decides where the payload starts in the
received data based on the byte count returned by mtk_dsi_recv_cnt(),
treating anything longer than 2 bytes as a long packet.

This breaks long read responses with a 1 or 2 byte payload: they are
treated as short packets, so the word count from the packet header is
copied into rx_buf instead of the payload.

Fix this by checking the packet's data type instead of inferring it
from the length.

Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/20261105-mtk-dsi-long-read-v1-1-0b6d9b67c011@protonmail.ch/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_dsi.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/mediatek/mtk_dsi.c
+++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
@@ -152,6 +152,10 @@
 	(type == MIPI_DSI_GENERIC_READ_REQUEST_2_PARAM) || \
 	(type == MIPI_DSI_DCS_READ))
 
+#define MTK_DSI_IS_LONG_RESP(type) \
+	(((type) == MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE) || \
+	((type) == MIPI_DSI_RX_DCS_LONG_READ_RESPONSE))
+
 struct mtk_phy_timing {
 	u32 lpx;
 	u32 da_hs_prepare;
@@ -1054,7 +1058,7 @@ static ssize_t mtk_dsi_host_transfer(str
 
 	recv_cnt = mtk_dsi_recv_cnt(read_data[0], read_data);
 
-	if (recv_cnt > 2)
+	if (MTK_DSI_IS_LONG_RESP(read_data[0]))
 		src_addr = &read_data[4];
 	else
 		src_addr = &read_data[1];


