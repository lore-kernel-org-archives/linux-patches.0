Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441751;
	b=2/1G6IVHG/EOMYLytKwjtH+w5FHrDcNged2yCWnKIOolQ8/iPEa/2YS5v4EEOnhcap5i
	 knurhCaMMvuSlP52hxbTBJYdraMOqh1WkpZnjNaUoYsi4oUk8MOOtnmqV4xKSk2YKPslU
	 R5avVrlVSCW4qbsF8ZTpefgEvVIYP9xixs8gNMKn8FJF5KpE2gYDibQqtMc0l/XnIhUGb
	 hxWvLowiMNm4J7jSkn8d1ZnG0VAgaIZCvPCAityF7LDxZ21b5YTZ81RTtvW0mbthrsJ9y
	 RykwnY5UwB6NzsHXa2aK+H6OSW+eNoBl0q+36mFGHkpZFSVfdbuZmbonoVeqmcFd/JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Km8JNbV5EmME0+yHnXHG583MMNC7tOJasqh/me82uIM=;
	b=TMeI5nk86mus0quE190LeMTr9ymuEAK/8zuvLJ+JS/lFhKv7U+YeywwkjGf4S6c04hH8
	 b1cubHF9UU2j+Tdm6uopgdZp5KaZRnpVEzqgc6Bsr6g+GtlPfhKhrYIAOzNlvbEX/+K19
	 iyLMKiRl6lhPHnm/nswWHWCBLx+okxdLwsyUchCH8h4CKqEHUPkyM8a4jG32eFSj1dr5K
	 +fvPU4zLYFisJe0KUdyNB6ZBpa51aY5TqnPZJrfCTyydcVRRaMyvVnOCuFquOOX5YMUAz
	 AiiiVZZP5N8HqRXE3Yj6WjdF1RhQ+DujbsfqaFDxz+TMvMGSkZw+nqrmmRbGWiUyctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vN0HkXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E3AA606A31D;
	Wed, 16 Dec 2026 17:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vN0HkXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F265F1F00936;
	Wed, 16 Dec 2026 17:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441751;
	bh=Km8JNbV5EmME0+yHnXHG583MMNC7tOJasqh/me82uIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0vN0HkXIxnpoqNzoHzb8rwknWJ732RNO+IJuiXxgNEb7tQK026B7JaDKkKI5R12PM
	 kyrFihqKuzijAdQ/dEEPj/NwX8dgC15Wj+xMuaC0kfMiy90FXMeaUPhAGwIBFIq9PT
	 wV7bMKqgQe6OSOEwle1Y2WBMKSdbX+hJ63AV0yRo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.12 509/747] drm/mediatek: dsi: Fix handling of long packet reads
Date: Wed, 16 Dec 2026 15:49:39 +0100
Message-ID: <20261216145319.648465336@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -164,6 +164,10 @@
 	(type == MIPI_DSI_GENERIC_READ_REQUEST_2_PARAM) || \
 	(type == MIPI_DSI_DCS_READ))
 
+#define MTK_DSI_IS_LONG_RESP(type) \
+	(((type) == MIPI_DSI_RX_GENERIC_LONG_READ_RESPONSE) || \
+	((type) == MIPI_DSI_RX_DCS_LONG_READ_RESPONSE))
+
 struct mtk_phy_timing {
 	u32 lpx;
 	u32 da_hs_prepare;
@@ -1147,7 +1151,7 @@ static ssize_t mtk_dsi_host_transfer(str
 
 	recv_cnt = mtk_dsi_recv_cnt(read_data[0], read_data);
 
-	if (recv_cnt > 2)
+	if (MTK_DSI_IS_LONG_RESP(read_data[0]))
 		src_addr = &read_data[4];
 	else
 		src_addr = &read_data[1];


