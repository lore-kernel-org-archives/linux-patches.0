Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384285;
	b=OEZzIpvIGaJ1gf11gDl2ygdP9odEoPLMKCVxneqpA4swpJnBbJtorHmoNYGmxmYMWkx0
	 Zg7xHZr/LfUZdfzyOnzOojrPOoSIKrDal3Tpzlsiw9i+ccvnyX25os+USJcRTrQAY6373
	 hdd8XNvblUu9r5LwNMV+JR9BYCaa1Jwwrmsa/qx5vDgUSrIW9FzN05rmFlU2lwRTiAc61
	 lFUWkj/k2sW0Akh/AO+JBTCVOuSAtHzUyTxcqo3tJ3lVgLfdr1/2IynxfqD4blqPNjBa2
	 QDDTyT8OKiCwvxGxh3jUef92KUGLP1azRrO3JYfFH5wTBEr0a1aQAl51R7HIt2VE4dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EuWEpxoj279zSCvJg6Whm90/gTJxiZqmOlW0GYohUgM=;
	b=eQFdM0O00HTziufg2PqPkjsaUwIyCaRC3BbnskgDpqdKdEEI0YlB7bf8DcUI9cn/nCzP
	 sZSxzncQsvvR0/o/2a1gaASwPST3MtlaoEGHN+cWY1Fi58sFASPUYQ5rPY0DAi9yQ6PUg
	 gxYEGM+FPpi5YAwG7gR9H2dlPGFrcsaG3Nni9qN85hYKDQO1Nro5Da+kjuZiM5bMztmjX
	 HMLt0JRpmMhAPQFSfWyweh7or2TZ8xxKF13iNwLklLFPB8P6eiLhjFS0bYeJrHKQV5L1j
	 FvrTEpudhzcLUkyIafiFOdnqaM9+VCKqS+Mm8Knt1h/Ya9gI3xiYrNmw1DUvE053KYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vpUgB3a1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5730606A32D;
	Fri,  4 Dec 2026 11:38:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vpUgB3a1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AC21F000CE;
	Fri,  4 Dec 2026 11:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384285;
	bh=EuWEpxoj279zSCvJg6Whm90/gTJxiZqmOlW0GYohUgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vpUgB3a1gbQQDgzDK7gm+rrZpYV1JuRWt7Y5x53OKLHG+wW/4mSkd+eN/pL0XuwTo
	 7V4PXl2h0PE8IuEZaeOpMIizhWXciQAwY7xOaJeZu/czFaQbT8e7zCsX2QM4b4ex3f
	 jAR1NPla1zqzM3NLFEQgZJxcMkVVYUpmUclzeqic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Furong Xu <0x1207@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0086/1167] net: stmmac: Set dma_sync_size to zero for discarded frames
Date: Fri,  4 Dec 2026 18:51:53 +0900
Message-ID: <20261204100704.331931943@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Furong Xu <0x1207@gmail.com>

[ Upstream commit 51cfbed198ca4aa140babde816387db0e71f09e7 ]

If a frame is going to be discarded by driver, this frame is never touched
by driver and the cache lines never become dirty obviously,
page_pool_recycle_direct() wastes CPU cycles on unnecessary calling of
page_pool_dma_sync_for_device() to sync entire frame.
page_pool_put_page() with sync_size setting to 0 is the proper method.

Signed-off-by: Furong Xu <0x1207@gmail.com>
Link: https://patch.msgid.link/20250103093733.3872939-1-0x1207@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 834ec9530832 ("net: stmmac: drop split frames on AF_XDP zero-copy RX")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 2e6623fa585af..8131cae372ed5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5399,7 +5399,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 							   status);
 		}
 		if (unlikely(status == discard_frame)) {
-			page_pool_recycle_direct(rx_q->page_pool, buf->page);
+			page_pool_put_page(rx_q->page_pool, buf->page, 0, true);
 			buf->page = NULL;
 			error = 1;
 			if (!priv->hwts_rx_en)
-- 
2.53.0



