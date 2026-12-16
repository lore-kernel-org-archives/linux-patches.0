Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433805;
	b=Vk5ct6Abpza5sFHYEnEnNTrzPY8PMFo5XHJTaI05Rax84Vwckto5sZvgJ3vn5iHx5weZ
	 169k78+JSZs1vIhOJYQ1xrvHzFzY70MG7JR4qvYCv17oUKB+VkHEY9poNaDPcEYhRx2zs
	 SF4JnDPh32Uh17+nUxtsUwDdpLHORpkEyKsmK4fgmHu4K82doChLJzcAi+G/bjQVni9ZR
	 WV393dPPwOfXIXLWSLPUuiT5DYIQKYwE5rPb/yRMXZa7CP51f17PpojLDJl5JwTmjv5Av
	 gFJncAOAH9HFl6MLq6NoL8sGkPr37OT8hMs5pX0G+1Ajj17zd0l0s7Bs4TjdE3RGx3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xxF1WauZ9TfzXNlmSRTetVDTiwB4mbZRXQMIVKIcNxo=;
	b=Kms1DQx2P9mPHfFHdeKWVX5gC5Aj/004MkBuX9dhLR6ulwtOOrj8fn2RicX4ss02zT8/
	 jV5BpweN+yFX6sf8dBWEeIX5fkHGVNI703UEqP8pdfLedLmL8mdg50sAaGGDPbBUY+AlS
	 e20lFDeMq6G/Gxt92Gi7qvE0cUqNRCQno7G27WE1zlcuxCrLkMs2H+wzv3ajyGbRAs4xm
	 SjzySxGzhcex3eUlE8tNT2LHc+Lria0SCvXZBD8nIKjxDCOE1CMoz8uxrBw+4z9iDjK1j
	 mRaXxyqAgodusB5woBpCqbeIDoW+fjgCn9VokGzlO4xdKmzWOALvVZsUH9DdD91aD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XLdy5eY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49590606A31D;
	Wed, 16 Dec 2026 15:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1XLdy5eY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950E81F00936;
	Wed, 16 Dec 2026 15:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433805;
	bh=xxF1WauZ9TfzXNlmSRTetVDTiwB4mbZRXQMIVKIcNxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1XLdy5eYa9jQp3EHSxfDBfdoUf87HYi1wHulYnMa/fq5wi4Dl77aI6K30c7GWz6EC
	 wAkoNgo3cbZFsQghQmXcsys2xwmFRsItS2/ijbNSe60Ni2Il03xjYDX0kgEgj+xX9z
	 Vxu0bQZ6fKYbkZYw+AOXUOGgZMFguQVXgzobef1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0328/1124] net: lan969x: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:41:09 +0100
Message-ID: <20261216145350.661185918@linuxfoundation.org>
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

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit 1a47bc214d00fbfaeb9a963a8aac2e4e58d36e71 ]

If the source port of a received frame does not map to an active port,
or build_skb() fails, lan969x_fdma_rx_get_frame() returns the page to
the page_pool and returns NULL, and the NAPI poll loop breaks without
advancing past the DB. The DB keeps its DONE bit, so every following
poll returns the same page to the page_pool again, and RX stops on all
ports.

Drop the frame and advance past the DB like for any other frame, and
replace the WARN_ON() with a ratelimited error, as the source port comes
from the hardware.

Confirmed on lan969x (EV23X71A) with a kernel modified to give received
frames an out-of-range source port, which stopped RX on all ports. The
fix was tested the same way: only the bad frames are dropped.

Fixes: d84ad2c0d80c ("net: lan969x: add FDMA implementation")
Reported-by: Zhang Hewei <memoriaru@foxmail.com>
Closes: https://lore.kernel.org/netdev/tencent_ACC296C1F221C304053BD0F1F4B0D2C2BA06@qq.com/
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261116-sparx5-rx-inactive-port-v1-2-343d8bab58bb@microchip.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../ethernet/microchip/sparx5/lan969x/lan969x_fdma.c  | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
index 053d125eda658..fd532c89f9110 100644
--- a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
@@ -113,8 +113,11 @@ static struct sk_buff *lan969x_fdma_rx_get_frame(struct sparx5 *sparx5,
 	sparx5_ifh_parse(sparx5, page_address(page), &fi);
 	port = fi.src_port < consts->n_ports ? sparx5->ports[fi.src_port] :
 					       NULL;
-	if (WARN_ON(!port))
+	if (!port) {
+		dev_err_ratelimited(sparx5->dev, "Data on inactive port %d\n",
+				    fi.src_port);
 		goto free_page;
+	}
 
 	skb = build_skb(page_address(page), fdma->db_size);
 	if (unlikely(!skb))
@@ -258,10 +261,8 @@ int lan969x_fdma_napi_poll(struct napi_struct *napi, int weight)
 			break;
 
 		skb = lan969x_fdma_rx_get_frame(sparx5, rx);
-		if (!skb)
-			break;
-
-		napi_gro_receive(&rx->napi, skb);
+		if (skb)
+			napi_gro_receive(&rx->napi, skb);
 
 		fdma_db_advance(fdma);
 		counter++;
-- 
2.53.0



