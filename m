Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443593;
	b=hczaO3oPDcFcNemmskEF/y/y1w3orjpc+55pv45rqPLMYKkabctl9e3GHExnVGuF0FIf
	 2x3THd/O01qbQYxP3Cny97nMgRpsFM+KybPzdtIHFtCF9il6bVyXx5CQBD4ulU62urJu5
	 uua/Qhce8Y+AiEyTsSwjjSKXo8fEFy08ZoqGgME/u8b3OAXY6/ZSiDlc+CDTz1IjDYGIU
	 1XU9XG2Kq27iYWUrT20ZG/lFFyEEzdABgy/WiRMyNzuLIpBI5CPTQQ+fnHFb7tulQc7lK
	 Z7c4M9fYkQqNHm2jmOHeSZwXfJP7GkKbgW73oKcoNuyJixNTzh5LnSffKBhv4z61JRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443593;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bDDEI60vBoyKo9syfTa3mnlI5S6yX91FVOEkvpZ4Alw=;
	b=oUSlcqiYYMEH7aqrU9SqTYoevN2JoEpAuLChBk9dvydZ0iZAccN/Lsc/Ng/gMnSN/7Xk
	 4CnWNZ620jP3j+SoYjxu42fFUM4jmnElLHoUMGj09HVGehIeeDoabNtmEqgXd0+g3UsIM
	 QRWa35k8Zc+4lWelbx4+clHk6Dd1P7kqSjs4uwm4bDGJmTXHsN8l23NoS6K6EiiSWWvWN
	 cCkVlM6PDns8nyQU2lRnaU++DVSB2VJ9suvYyEbHZvWzEJweEN5KBe7O/tdbSF/uEfm9Q
	 u9EhaOySsFT3JdH7MEFUxB6gCq2ie/G1CSB0Z7I7+yTRqK7MQ6GSg2gvoBSVl1SRdZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHFWZboz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A338D606A321;
	Wed, 16 Dec 2026 17:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LHFWZboz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF1001F00936;
	Wed, 16 Dec 2026 17:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443593;
	bh=bDDEI60vBoyKo9syfTa3mnlI5S6yX91FVOEkvpZ4Alw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LHFWZbozLhI81TzWFRuKa0pU2ymSI+0zfM/AjzBHQM+m2GFzXsjPpU7Ihp/0bXmwJ
	 XbU9gHBbUxNEo5TKEdKT/QfwaV/kTSzUiBdZkjy6JJRT0pLuQqxjEIeJwmjflVrXFQ
	 ht+a4BSfENauJZdngiU9XfIfK1XRAJA0uD+7QbrQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.6 440/631] drm/mediatek: dsi: Fix handling of long packet reads
Date: Wed, 16 Dec 2026 15:50:16 +0100
Message-ID: <20261216145305.685949590@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -153,6 +153,10 @@
 	(type == MIPI_DSI_GENERIC_READ_REQUEST_2_PARAM) || \
 	(type == MIPI_DSI_DCS_READ))
 
+#define MTK_DSI_IS_LONG_RESP(type) \
+	(((type) == MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE) || \
+	((type) == MIPI_DSI_RX_DCS_LONG_READ_RESPONSE))
+
 struct mtk_phy_timing {
 	u32 lpx;
 	u32 da_hs_prepare;
@@ -1055,7 +1059,7 @@ static ssize_t mtk_dsi_host_transfer(str
 
 	recv_cnt = mtk_dsi_recv_cnt(read_data[0], read_data);
 
-	if (recv_cnt > 2)
+	if (MTK_DSI_IS_LONG_RESP(read_data[0]))
 		src_addr = &read_data[4];
 	else
 		src_addr = &read_data[1];


