Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433802;
	b=TjhsfC1Dl8GnVSa3uZTiQ7plADIfZ/Cjlc1LzqO59bvX+U1GMChZalNPAwadUORjTEEJ
	 q14fwaLwGIGvvrFHasEehY4lkemZ+GcO/cvnOM+4T0laN+G5OD3vBTC/FwX4B7RxdC1yM
	 xMTtLYaOW3AQouMY9K2z/8Dipl3LGwoLmZrq0Zv52kORSrJtiVaRBpnuCs/AmoIpTN997
	 C5UGSyZJJsZpOLCTGDuOwmeAVnFrW00whilZ8e0Jm+K/+h9ECQQrNavn3LKdiPLxc4XJK
	 hihBl7JZqtGKZK1PTyzx4fxQdLTwwTaU/jboh44r9Yfw/gtwC5TgMtQZJB0ypm1nKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Q19ILTrGrf6m3x3t5njC+uBQYtEv3tsiU6Z5T5K5ug=;
	b=5WH1TIqmqijo5SFxs05X4yw9Xv1NAYKIafX3fcqBMav3tCOWzJmQJjIAbisj0n3B+Q/C
	 AllTG4d3zkqj0mbwQQdZG9k0hXtlf4x6U5aajRgfGIoXMe32RRhL4umcX6o2br4IwOFeP
	 fnVj5VNLJF0YL1j/4Of/8HM71TyzkItK70fAPI3ItwMZ95VOJw5B0HC6x1PmTQ2XRQiwj
	 G+YMT21NDqtyQ3kloh0tIaFL6GssTMK67txbmpjXmB7apQ+rRY99E+Gbu17WKgI+1vmee
	 MVWtqLo4pf9El2cEzC0090YO3o5aqj8/PW9MDBJdoHoPp6L335mvu+rgvSU5bE7x3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yES9O37V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC92606A31D;
	Wed, 16 Dec 2026 15:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yES9O37V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A976D1F00936;
	Wed, 16 Dec 2026 15:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433802;
	bh=5Q19ILTrGrf6m3x3t5njC+uBQYtEv3tsiU6Z5T5K5ug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yES9O37Vv2Ps00NFT5t27dvnmhkwkzGq3j14/q6eoNAozwzxNj9G5MuX2ropCjN7o
	 8ui79qdoPh/w6EkZUI5pmQwPayf8hSEjQc9buxjq6mo37xnDVmCu6P0s7PSh4kJMuz
	 PYab/A/JVoJ13aKx8yuynXLIXcgFVGYMl9n6/o+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0327/1124] net: sparx5: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:41:08 +0100
Message-ID: <20261216145350.637798677@linuxfoundation.org>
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
index 15ec9b053824f..8675702bf1504 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -157,9 +157,15 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
 		       sparx5->ports[fi.src_port] :
 		       NULL;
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



