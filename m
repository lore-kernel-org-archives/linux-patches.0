Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439087;
	b=gEb3vqy69y7hJhG0RuzA8/rzz/3lNp+2Ml+diyO6eYqPNpHkG7a9GNqvjUdZ1wxiNllH
	 Znqlf0gJGj/ZEnVee3hH5XcjPCvzGuPHKPi2VVE0kWQ4XcFHrMyM1BieU7CC9aggLvHAK
	 lEIkUKWXydwM5bBYbnN/yF5wsKi4Z3NwE3IBstyuHxUXhir1NpoHstg08oSP2rW2A4LY9
	 YYka0MqOE031u/IF8Slt9vXMqYJYhiaw2SLbwNvj+KQegtHtra+CR+3oTpQZfakPD7BB6
	 Czw0Cu5tvSOE2+Dga3mn8noacvWmyJuqFoI9v1oOBp62w/GJckqoousa0pZC5qSKV6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u0D+I/Ro16jyUYU5qZLQclMwuN26VTpJ0vWRuuADrUU=;
	b=P36vpx1+Csk4oNis6kA5BauYnpQ9ZcCKtkbCLZ/VatI2K4ODdRS4Ma2kj8SJsOXNaHFO
	 +XkR/8r2O7XhbcTk+SpJBB/0LpHPzTAVoxkKieUfiODtLMW8lSQ8+TkcZfEwLcHjMFpmN
	 4952jXfxQSXmv/60OSKl/muGjk0G6MVKzoag2KJoGHBpjQKkxWxQgDJkGEtF/BKauZ56l
	 NRloT/UGessMxK6/zG6dlQ3fSwIqyghYVHzcWULxrOoBg7Z00mHS7OyTS48vzT/ISXc9+
	 d69vCjD2iQdkH3ZLB2LU8L/a+LZibLhyunS864bi0pvpWVWbXYjAJ8MXy8RRNLjIW7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kkULrRyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B415D606A31D;
	Wed, 16 Dec 2026 16:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kkULrRyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A0E01F00936;
	Wed, 16 Dec 2026 16:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439087;
	bh=u0D+I/Ro16jyUYU5qZLQclMwuN26VTpJ0vWRuuADrUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkULrRypmJ4McfaG4/5dl30M4tDxcgaiB9KhWBjSmqExXGBzijCsx5BZFFScXOv6P
	 IwACdJ6PlQbrXE9xHSgt9HzwfyFveTAB8WsDghz+W8/6GZ9nTSxMMZZav3gY5xk1nx
	 8naLC4zqpRc9a3k+MZ9g0PZEgNg5kCIKofxiTbLc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ben Grisdale <bengris32@protonmail.ch>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.18 573/986] drm/mediatek: dsi: Fix handling of long packet reads
Date: Wed, 16 Dec 2026 15:47:12 +0100
Message-ID: <20261216145342.643367880@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1156,7 +1160,7 @@ static ssize_t mtk_dsi_host_transfer(str
 
 	recv_cnt = mtk_dsi_recv_cnt(read_data[0], read_data);
 
-	if (recv_cnt > 2)
+	if (MTK_DSI_IS_LONG_RESP(read_data[0]))
 		src_addr = &read_data[4];
 	else
 		src_addr = &read_data[1];


