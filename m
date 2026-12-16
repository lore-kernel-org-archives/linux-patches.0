Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438358;
	b=4GN+qQy3VW99oNlXN/MsCTH0HaJXieGze779s+6C+M6RsBHM9goKH9DyFujzJPh8IqGW
	 Fcud8Eif2s5Q9U13fBoKRK3G4XKow0xJyBMJ4gMYjmPoOf+Y08+Zn6/HfgF13l7rNayDv
	 PDrEN1WTLDsirnLIKAgn2xWU09D8j993jTR/vtjV1bL4Ka+kiHF2jD4UkeppFQL8dkkcD
	 HaVpYTNa3YaVOEoxNHFgszgDh792VOCYp4rjTO2Ci2qp8RmzdssqRwGLyVBUDIgv3S9PN
	 JiYlJBtyOhSJ1VhbuVlr0C63zmFW/fzCIv4K+roZEFVDvV1FNtwtfeHoudhXwOF2HlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9inW1TF/Bxpk91OrulN0+/h9PNxOx+JIPsIlzMgn5Yc=;
	b=x8kIjqwZpB6UE9luGHrxWuRImWL1sJkhcNJ/2eQMUJCCcgOe97a3FVIJKG924PAP5g30
	 rKL7M8uXCgPcZ7XEjF8S1s8uPCWFm56hnLLWRxVRhdupSX0nky8cPck//m5m8YcOQ23Ob
	 me7W/3rWII1+6NhXt3v3V+Wtbuv2R3IrkSWgdy3uX+zXMB0oOXqbELTpKUy720ldCLZg7
	 aBLuEONJoPxB9BFG5eiymzm8+IO6b63IwfuYk0IdFBVuKJzbpxA4Engkwxy/ZbHbAOBxz
	 efrdliKYn1+S9uFuGHM0I2ABP7AhqlmEn9fUaxxvfgRzW1WNAeqTKyCuXqbB1VLkt0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyxxl7tG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A67F606A320;
	Wed, 16 Dec 2026 16:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyxxl7tG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FB6C1F01562;
	Wed, 16 Dec 2026 16:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438357;
	bh=9inW1TF/Bxpk91OrulN0+/h9PNxOx+JIPsIlzMgn5Yc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyxxl7tGnM5L/PNNK3x75OZdM4n/PNp+cYKe6QYhYsQoddycls5+IBc0Pfogv8EnU
	 j58jKlctGnH6SRQ3E9De40L8cYqwzrGp0kzgQAcCq5gJoB1lJp99/pTu3aDH+qdBoT
	 EtMyNsIHPZz7/frk5W0dtHxVt5hbG1A3bgRwdLwU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 307/986] net: sparx5: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:42:46 +0100
Message-ID: <20261216145336.713601762@linuxfoundation.org>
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



