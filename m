Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444737;
	b=v9fPEGtNggtg5RU4xWNHxjYxaDVv5Gk6QBegy/xz71NyXkjnv33haJ8CjMQtEAf+kzNx
	 1ApA+BcSwcm4izfZHWZbVxspfMwv6vegvwOKBeBHnliu7w90PRQoxdaqdBBx7L+AX3VLc
	 IpyWJVxRfWb7KYftb74LtdG3xkmh1JyWbUarm0AKJNjIoS8DyrBlxliylHM1+/iQCtoCy
	 XPUqJTYfQdyH81wSayyEuxa+hiDcYsW+DCIUCzkRMoWL1H5z3fgx5XniM3j69S5qcv+GI
	 2tLwGdGz2eXZdcOdQWX9MQ3+0KSRhwJ5AKFZkb8VHUBDLLM136Ia99RpfMu8DdRsjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444737;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBq4a9YT716AwBOyQAcE2BsRIrU1tTsYfcYP/zotugc=;
	b=I1S8nrBHlajdawPHZuQoER7rPOADZyiPMDwd5/4VJ9w2QhejsUcAxxQTngG6rASoc7qF
	 A1U2I1pWlKBmgAnyTgOFOy8ekm/t2cRC0EzwJSzEaNS1NxBYvf5iDe7MlRGJFU8DzL680
	 EcBuGP83AHJ9durVzqt6/cUUivqQCVEYUVgiWUJbUiKT+nZcflPMYdm22zzdZpoYiz9EK
	 CJYvBBoKpMOxMHN+euLw4wWOHIqondhHGB/bFWMDjJDO3yk1X73nC8KW/D67CGQjVWuhd
	 2DEihzKOexc8TYoazn60Yn2V+Q/7MeGUTxtFJZSHiFRFBf4o61Mn48FtEJdcPVRCOew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SPNuS3/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0320B606A690;
	Wed, 16 Dec 2026 18:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SPNuS3/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB8E1F00936;
	Wed, 16 Dec 2026 18:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444736;
	bh=sBq4a9YT716AwBOyQAcE2BsRIrU1tTsYfcYP/zotugc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SPNuS3/ydVd7WVYZT4r7Q7OWZNY8fqex29shhCtCJBR8U2G8sIlxOfm8xHYtKoTw2
	 yQ+fqWLnZVn22a5vD/WA8CKeIQEVgRUbM0BL6cdCNtmQBnn8jbEYo5RCuZGtOG63Ht
	 bxQXrB9Sf7TEUF0J5v+aNVk/jer0Pn9YoFgj1ZUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 214/540] net: sparx5: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:47:51 +0100
Message-ID: <20261216145252.100671654@linuxfoundation.org>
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

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit 81d2cf1c6d567260e3195d2ef049f44446a462a7 ]

If the source port of a received frame does not map to a port with a
netdev, sparx5_fdma_rx_get_frame() returns false without consuming the
DB. The DB keeps its DONE bit, so every following poll picks the same
DB and grows its skb with skb_put() again. This ends in
skb_over_panic(), or in an RX stall if no more frames arrive.

Drop the frame and return true, so that the DB is consumed like any
other. Remove the extraction queue flush, as the FDMA has already
extracted the frame, and ratelimit the error, as the source port comes
from the hardware.

Confirmed on Sparx5 (PCB135) with a kernel modified to give received
frames an out-of-range source port, which made the board reset. The fix
was tested the same way: only the bad frames are dropped.

Fixes: 10615907e9b5 ("net: sparx5: switchdev: adding frame DMA functionality")
Reported-by: Zhang Hewei <memoriaru@foxmail.com>
Closes: https://lore.kernel.org/netdev/tencent_ACC296C1F221C304053BD0F1F4B0D2C2BA06@qq.com/
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261116-sparx5-rx-inactive-port-v1-1-343d8bab58bb@microchip.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
index 141897dfe3881..776b97bd812da 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -232,9 +232,15 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
 	/* Map to port netdev */
 	port = fi.src_port < SPX5_PORTS ?  sparx5->ports[fi.src_port] : NULL;
 	if (!port || !port->ndev) {
-		dev_err(sparx5->dev, "Data on inactive port %d\n", fi.src_port);
-		sparx5_xtr_flush(sparx5, XTR_QUEUE);
-		return false;
+		dev_err_ratelimited(sparx5->dev, "Data on inactive port %d\n",
+				    fi.src_port);
+
+		/* Drop the frame, but report the DB as consumed so the
+		 * caller advances past it and recycles the DCB.
+		 */
+		kfree_skb(skb);
+
+		return true;
 	}
 	skb->dev = port->ndev;
 	skb_pull(skb, IFH_LEN * sizeof(u32));
-- 
2.53.0



