Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435368;
	b=m5oPNQSgoU1NHk65+4SoeZXY+1oHw0h6uK8YrGFkHL1h2O2QfMgyBiLnjgd7xXoc/LVx
	 8vNLjeqZgtwYFe6jaSgJx6AMYBDWMp+Fmb4sMSIltPG9LkvfQYjtl/6gf9ZSb/4jLxuEA
	 IAv5+YbRbmYyexHcxupbsJSnvuqiBWM48WFS8tuJPE6Vahbati8LP2nCcfFdskMLXXmb2
	 5BFIgmdBYBLv2P6QbWTzAuuK48/cDz/wf0LRZ0Jw1J9AOtUfeoSv6CCaau7KSQMEcqXvB
	 +XyJQIKyh/QM/khKpnwhmETjZ83yk0kbNwhmnp1jImMkj3kZ92GFOTgqlPa/iexcv4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cYKcAgWzTptwTL0Yoh/lQFr80DfIHIgQUjdkHSBgmX8=;
	b=VI0FgXXP7XwraSMOMJPeMaqsgal+0gr1fLZnfGvLHSJzQpfz076J6oEDw8KGsXU9SlbN
	 F++8PUG3YlAS5TY7C+eSBBD4bMACs8Fu1p4DuvGxmvfBEtYLOmY/bqdnxbCuBq8djv0Hy
	 2cJCrQivsBS4z2BHFTd5Jy2lH30zc/KTu49QUaCxGyOFpj0BeOoeqpL/ySelWkNqhTQPZ
	 urMJbK6DufYW83+rZpxw9pyYN/KamTUuvIbBpndTwosqM5LxTgTU+FXr3cN9aoSallVif
	 gQeITW5kmU8z5zSD2mqSFipxJxHt3Vq1aCwztazhQmAdRjHeHVlPrrjFHCb6omxvFZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AywGFLR6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 642E1606A321;
	Wed, 16 Dec 2026 15:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AywGFLR6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B746E1F00936;
	Wed, 16 Dec 2026 15:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435368;
	bh=cYKcAgWzTptwTL0Yoh/lQFr80DfIHIgQUjdkHSBgmX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AywGFLR6588BMoA0/J3n55y9sbt7CAYfKOxInXLC2jLv6FdiojLwi4l5/OAhjbuea
	 e4HIwJkNKyncC20KUrSBD8WA11Skut5NwpZLPWKOHHND+h2QZmQr+f7QwIqe9iaocb
	 bW52L4kbGZvtlljR6LmdO69vYKqkMyYl4eq62boM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 7.3 0675/1124] drm/mediatek: dsi: Fix handling of long packet reads
Date: Wed, 16 Dec 2026 15:46:56 +0100
Message-ID: <20261216145359.630024439@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -165,6 +165,10 @@
 	(type == MIPI_DSI_GENERIC_READ_REQUEST_2_PARAM) || \
 	(type == MIPI_DSI_DCS_READ))
 
+#define MTK_DSI_IS_LONG_RESP(type) \
+	(((type) == MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE) || \
+	((type) == MIPI_DSI_RX_DCS_LONG_READ_RESPONSE))
+
 struct mtk_phy_timing {
 	u32 lpx;
 	u32 da_hs_prepare;
@@ -1166,7 +1170,7 @@ static ssize_t mtk_dsi_host_transfer(str
 
 	recv_cnt = mtk_dsi_recv_cnt(read_data[0], read_data);
 
-	if (recv_cnt > 2)
+	if (MTK_DSI_IS_LONG_RESP(read_data[0]))
 		src_addr = &read_data[4];
 	else
 		src_addr = &read_data[1];


