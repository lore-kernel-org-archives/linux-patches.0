Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389130;
	b=KzYx9y8Bo5HPgIY9ALrXohRrvu9eDzr8yFuj+JPJ++tXO7+IToI2VrgAgSjo9oZEd54v
	 DyrrGIyR8gttHhEsDMIHtlqo00z/As4HmSNh3npU/ppg49u+zGvSm7B/iUdVG/+LV9EBP
	 ssmxkHh8qHMRPzZQ3ccxEOWKWC7mlFYgTUIqyCoCCZwkY2z295e6vXDqkPkGuEtd1hbcw
	 rIzAd96OcQtUoC4hsAt6THMvCGQSRe+2YpZC3TQxpuM1Ib3QHiu0eui3SNHbFsUcubgzJ
	 uJkzRESKm7gu7FwYLWCSYOqAic6TaJ6FHch83i4PVkVqX1Tn3UXjk/etkMDCx7lzy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bgwjYRgZ+vs8iZC9Ov5LtvpLjUPtFKUTihxJxdqJISQ=;
	b=tO4jv+stCuBZpNlXDE1UsnsTNDMU+PJh4dTz+fv5iBk0cj6kfTv9OZ+7Y/X19G5KMs6v
	 Clyo/xvaS8OZle5LWy1BVxR5QtSaTBLOdrUy79LI6c24Vz5rEsfksymQk3pfzFq0byN7j
	 FiZgiMjVQqnmfR/hsGJm+pApgkG1EdFwuuYtpdXIl2fXdQ2DiNbPuCZREJATEjgcOsc7f
	 6dOmH7G2tMOsjEijd0/6nThhvKXBPV9ilQxdONuc5G8bw3F90z4iOS+MMJ+kn0YRXID95
	 CebWxbg1slB5fIJpU0HJSlVQAs0lOSOa1XIz0G+UMMqHY67zG68wDIMX9toqBWsI3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKgZs5np;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B55606A33B;
	Fri,  4 Dec 2026 12:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qKgZs5np
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144251F00A0B;
	Fri,  4 Dec 2026 12:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389130;
	bh=bgwjYRgZ+vs8iZC9Ov5LtvpLjUPtFKUTihxJxdqJISQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qKgZs5nptPsnNQAl1sgdZuO0VNF2iaG26OxIj7Qhdlifhf88Xwftw4M5Whssj0ZcI
	 cCHAvwtnvg/0NYogjcSDOP222a2ATs2P3wYmCWKjde3PHUCt0pJfVlQ+Qfhl82NrWN
	 z6K/2fV4v3ENjfUSx5nVBdeBOsluPssjrJ76LUBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0875/1059] net: bcmgenet: accumulate the DIM packet and byte counters
Date: Fri,  4 Dec 2026 19:06:46 +0900
Message-ID: <20261204100706.679786797@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit a15079369636f4324d2985cede7ce7fbefddf4b3 ]

net_dim() computes rates from the difference between two samples and
needs running totals, but bcmgenet_desc_rx() passes the counts of the
last poll. Adaptive coalescing then picks profiles from wrong rates.

On a CM4 at a steady 300 Mbit/s UDP, DIM changed profile about 1000
times in 20 s. With the fix it settles, and Rx interrupts drop from about
4500/s to 2240/s.

Accumulate the counters instead.

Fixes: 9f4ca05827a2 ("net: bcmgenet: Add support for adaptive RX coalescing")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index d3a363de4ded7..34ec41d900577 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2415,8 +2415,8 @@ static unsigned int bcmgenet_desc_rx(struct bcmgenet_rx_ring *ring,
 		bcmgenet_rdma_ring_writel(priv, ring->index, ring->c_index, RDMA_CONS_INDEX);
 	}
 
-	ring->dim.bytes = bytes_processed;
-	ring->dim.packets = rxpktprocessed;
+	ring->dim.bytes += bytes_processed;
+	ring->dim.packets += rxpktprocessed;
 
 	return rxpktprocessed;
 }
-- 
2.53.0



