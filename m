Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386972;
	b=AK8h0lX/IkSlFkRwU0PeyhPhHo4EJ9sskaql60YNC45eSMIWEJdyYTkYbPBu+/VfI1Di
	 e0qXPLknXDmMASIHcnJh2KM6+lCl1V+XYyD88cdi/XUqv14857cqUfABhvKCmmkoBPeU5
	 o9ZyUpOrbWYbWDCtfaSYKDFtVGL4f5aE8Q3ewma/2WWo9K7lO/fjhD7chZKVFDADpKVh3
	 auHKZ9XEh9UWsfmY/w00Q2SQc6USxmlnEUdbkcjjCzv70683uo29Z+nMf2W38lo72XWLn
	 yJ6xWNTpgLmjhqV88aq7UYQqVG8+tC1G/1hnoT0Ct9Z0Mu8HvaUN0gqPFVAVrAHFVFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uh7m+fidP9OZYGZ0G2yAIwz12UCwJB/4C+3vAyF10uw=;
	b=phEw94NBgqde3jiiu54GZliwHbK4/8ePza108Ip7GtKteZhPzJsa5Bk12WKfp2wDw7GI
	 xieQxxDXCVti5drX5qELKDk1q++ra9mEhJDveLAYU81BZBKTp2aI5HEoAXbP/yqdTDq0+
	 cLA2bqdkayEmCzfv7fjmS+OxSwvoB/r2JbLG+P7xj6xhlnPpMOp2v7Vc7J7b9JipYi3cJ
	 LMBS6GCGVOUvwZV1lazv9L30N6LFqELt03QtjXOVhb1oekUkQc+xAwYgMGhiCKfQbviWz
	 qvFkSGl1c5k+89B4jaWse5IaECdIgmvxEFaTZKWGMaN1R9Bs31ro27E06j+q9+yf4Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XT2SgYCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B6606A322;
	Fri,  4 Dec 2026 12:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XT2SgYCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF1E1F000CE;
	Fri,  4 Dec 2026 12:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386972;
	bh=uh7m+fidP9OZYGZ0G2yAIwz12UCwJB/4C+3vAyF10uw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XT2SgYCbVcGJC0DXPiLx9IlBR8FG73D5R+d6OLG5VSb89/I/bIH2S7HPsoKxnKc1t
	 GUn/0+Vekh8ctCtdxdEyfNgxTtWe0cG6+D9f/IG6rROYU8hEDtefPnvNHpmFsHEs0C
	 6s1xF6REClDKzseoAkI+WnbmHIdx+xGrSyp34T7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Furong Xu <0x1207@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0062/1059] net: stmmac: Set dma_sync_size to zero for discarded frames
Date: Fri,  4 Dec 2026 18:53:13 +0900
Message-ID: <20261204100645.693962725@linuxfoundation.org>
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
index acb0ec94c70ae..11f9a8b3ab8bf 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5375,7 +5375,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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



