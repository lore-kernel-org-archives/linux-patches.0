Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916999;
	b=CbZWSRsEASxQ+gSzfSTGtvPZ/JE4Ha8f5cn6rDmJcrPMXoreta/4Y+W+qx7WCoCRj3zW
	 byc42Yn0uiQOhVSYlYNDsoBixRj7AUlEfuInA5HU3veIJBOppc7LIaLoPqEe/C+MaJk6o
	 GLh3a5Y25wrA9Ua51tyBseplR0NT06vjmImITTqylkY5uvanfSClHg/WHj5p+C5DUkXMH
	 JCmPCxCGJGi9Euad3B+gKZX8AXFf54wCyrljnxXbk4N0D2gSpsneGYr0mW+tmiWQ3loKf
	 xgOj5p+6qDqd8k0VvblBwYrbs2pLbrYZwZ5lDCky54ygXqIcUK8h5NR8usrbF449qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r2XqG6wXM5x479caeFDSrjh9RIbQIBSizgmsUC6qE28=;
	b=hNWqsDR1JPrJYIHKjrv2/uMTGE4RwX8M8x83U3lTr1z2FrOqaDDJNmyx0xNfpD7KDpTv
	 KQFqG+2MX+1vFCTb1kZmBfVYfenW5NQgoH6/2c5lMrRYNy5htfzbwPPuaCzu5NsHr1ZYt
	 a92sbbQNFJJhTr/rDmXxGqEHcZGOobcIIQs/RHVS7JJTUVTW9+lXIUaBEAmvJ5fBfAhCJ
	 OEJUZEt03RNnL8BYAGBcvwHNDAYZJcC8/zo0v0nlF6QRFhteERnsH09kbFV8Xm5Gc+9Xb
	 Z6giAAjV8VI9duzmNn4sl5fGwP1MmB5UVI7ri2waZdPA02HB+pxllb7/kvRtmgZ816Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mZktNCDv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF4E606A31A;
	Thu, 10 Dec 2026 15:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mZktNCDv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C412D1F00A04;
	Thu, 10 Dec 2026 15:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916999;
	bh=r2XqG6wXM5x479caeFDSrjh9RIbQIBSizgmsUC6qE28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mZktNCDv+Se2+cpn7RoAzXeF+BnmJiOU95k677gxwSduBy273WhuFSEP8yzSgNwjB
	 uLi+cb8hkuDbopmwIogxYravxa9P1O5iaFVVeRjRwQkBNd7DZVMhmk6J2x4073p/O8
	 hN0owsu3wWF90ojKW3TuV/KMxe9J8S7DtByS7ZqY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 075/443] net: stmmac: drop the rest of the frame when napi_build_skb() fails
Date: Thu, 10 Dec 2026 14:34:38 +0100
Message-ID: <20261210134021.957759845@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Arun Iyengar <aiyengar1990@gmail.com>

[ Upstream commit ece404eac250fc4be7aa4cec82e8c248cca83c28 ]

If napi_build_skb() fails on the first buffer of a frame that spans
several descriptors, stmmac_rx() drops that buffer but goes on with the
next descriptor of the same frame as if a new frame started there. The
rest of the frame is then passed up the stack as a frame of its own. A
frame spans several descriptors when it does not fit in the RX buffers
of one descriptor.

Mark the frame as errored instead, so that its remaining descriptors are
discarded like those of a frame with a receive error. The frame is
counted once in rx_dropped and once against the NAPI budget.

Found while working on the sun8i EMAC jumbo frame series, where frames
over 2032 bytes span several descriptors. Tested on an Orange Pi Zero2
(dwmac-sun8i, MTU 4070), w/ jumbo series and error injection.

Fixes: ec222003bd94 ("net: stmmac: Prepare to add Split Header support")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261113-stmmac-rx-skb-fail-v1-1-fcaae89f2d2c@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced the upstream goto next with count++; continue since this tree has no next: label, and adjusted context for the older napi_alloc_skb() allocation path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 6d704f86a8729..48fb226aee3ab 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5479,7 +5479,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			skb = napi_alloc_skb(&ch->rx_napi, buf1_len);
 			if (!skb) {
 				rx_dropped++;
-				count++;
+				error = 1;
 				goto drain_data;
 			}
 
@@ -5517,8 +5517,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 drain_data:
 		if (likely(status & rx_not_ls))
 			goto read_again;
-		if (!skb)
+		if (!skb) {
+			count++;
 			continue;
+		}
 
 		/* Got entire packet into SKB. Finish it. */
 
-- 
2.53.0



