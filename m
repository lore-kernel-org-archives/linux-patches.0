Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441079;
	b=stwvISIosLlprwUDU4+Wr0sWkwYfUxJZE0iixBhWefnKomrFCHFtb68x7d5RQ3nl1TLI
	 4z15dMfRnYjHQydSUqHgu7D4juz5UlqdaMzQqwGarYEM0PgLEO8GikmeCWuX0vpRv6H/F
	 MHW+nVkLIDBYBU+oDgd5p2NqDpbVEJNEAd7h5KJJ+d7rHmoZF55fIfapX29jY5AhTjKpl
	 gLOsh/dIH13vY4nYG+ecSsx8fr882uN+cUhj8VCzDvILI714UopVBcUViIL8hH/VLYqDW
	 TvhhmM1yLtgwiNSP8cVDYzVdtcV4BfodIYe+VTjFx95/9ztpUk9tn+vxkSg+FAl8DeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70Ks/PE25S/KF2zXpbzmomoveKTSVV6JxkyY9+nvi7U=;
	b=lyiefhHyYadMeH/OH52ELS52q1ZCW4Vv4dngCYQ/tb4nHkr8r4dWaxL19XtRPnwuKHwR
	 L/xRrTWxLlUp5500D07FcnsiZxxp3TjH+J/8lajGWg8WMUlrabKQoWR5Dg4JUUnGlWIzP
	 cMSUQRA8AqxM0ybOlVPwmbfLO3bOmNn5NHiWTaRbEXHwea64XZ7mUJkIjL8aUyYlZRMO9
	 /64QC7Nr1irCQVOj+eMlilcnTlU6+aFl4VydDr2CFutaEeDIbDIT0dI6Z3e8GFJerJBh3
	 lRt9M+JKHEtWtX5xz6v6XI0RaMgqucSS771zGuYhkzdRt6MYnJ2nwy/JO9YAnhUA//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qMHXZk2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4F6606A31D;
	Wed, 16 Dec 2026 17:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qMHXZk2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C8CD1F00936;
	Wed, 16 Dec 2026 17:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441079;
	bh=70Ks/PE25S/KF2zXpbzmomoveKTSVV6JxkyY9+nvi7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qMHXZk2nDB7CgoeCLg3sbRaptaaLtSIcFvawhb6GAqmv+RwBvAM1OsvLnoTvI2VHq
	 i5KtvWts75578JeXTF4sxpaA+dpXxdRQpJeIZiQWrwYjSKN0GetYccD7PfxYUH8v9q
	 WmsCA3IaKGXJJ6AjXup/0a5VZwscQXlxu3SPnGHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 295/747] net: sparx5: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:46:05 +0100
Message-ID: <20261216145313.894593279@linuxfoundation.org>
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
index 95f8116b34633..b991da72446ff 100644
--- a/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/sparx5_fdma.c
@@ -158,9 +158,15 @@ static bool sparx5_fdma_rx_get_frame(struct sparx5 *sparx5, struct sparx5_rx *rx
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



