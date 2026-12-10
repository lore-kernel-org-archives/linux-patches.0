Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915678;
	b=NW5nzkXe54yKcCDcude1SJwPBpKdptTO6MYUTYcHLJaSZBCYIJQm3L0CCxGNbDgGBYa1
	 qYt3mcvLFDEqChgsoy/mcWJa1qc0F7QIGwk8GbI1Sk7WBkXp736A1ODMb1E/2JHpzQ1qG
	 fge4bIBPK59Shm+ZgJK0NqtPRA6ugQvPHEN9BbdW4ZcEQ4ZOc/Bg41hV3oAixVT8iD4ho
	 hzjo2JJOpGmRs+WNwfTge71v0zjGiN2Invzpt5rXs9UlE3Gf9ZzUxn+cYIGMWcSoRHvke
	 E0RtC3FARxWN+qZLeBXeXBWjkGn2+7/fGrOLCBTRYpRB335f6dLT9WvaHQUlsIEtyKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=imjE/PQBuqpwYBk39YyffRea/2VY7znhvLni/rqKSzc=;
	b=ldd3bq1+kKCyaoAhdDYpfAFZ1uw34drQYVZxmxoMqk7EL5J5EPTNpTnx/cXNowhOjFrJ
	 Kb+tdpPhLlfp/Kevje5KAaVYzAeBN3f51J+qjvZqe5PYhJYx7Vo8qkVqQ+5yEZlP7lF6a
	 nNN2510JDjuOu/2u9N5nFEQz37DQH+1jCVY43oiiPjghEJjqOZ8KKn82SJI14oX98oSF3
	 C4CuGnSX56tZ4MOTxJN9m5BDo+XAabEDpFyLzw6X6VEcFrDDpe9+DiWbpF8c9rY+0JgBT
	 O/T/FQGIrRWw8HqI4zMl4OxhKhqAVoMINoC4AzaJg2QNdrzJQKu7FMxKiiRDs+Tjvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D9ywh7Eu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE93606A31D;
	Thu, 10 Dec 2026 15:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D9ywh7Eu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42C61F0092B;
	Thu, 10 Dec 2026 15:14:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915678;
	bh=imjE/PQBuqpwYBk39YyffRea/2VY7znhvLni/rqKSzc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D9ywh7Euk9pc+wk3hbqvLQwMk/mspkDXqjwKEEdgJ48/Bzvq8aR6vcilXQv0RsyXk
	 oBo9wsRrQp0hJAoxVi5MF1D5QLfdNtGh8djdKQjwsP18dI4y7r0G5sSVzh4AKDVn/P
	 jbJnqYtO5e4OBcfv7CVSN32KBCL1hCRwDbbYTqYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 101/502] net: stmmac: drop the rest of the frame when napi_build_skb() fails
Date: Thu, 10 Dec 2026 14:34:09 +0100
Message-ID: <20261210134025.885941322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Context differs because this tree uses napi_alloc_skb() rather than napi_build_skb(), and with no next: label, goto next became count++; continue; in the !skb branch after drain_data. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 052de50863bff..b7e1a4123d7b0 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5509,7 +5509,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			skb = napi_alloc_skb(&ch->rx_napi, buf1_len);
 			if (!skb) {
 				rx_dropped++;
-				count++;
+				error = 1;
 				goto drain_data;
 			}
 
@@ -5547,8 +5547,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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



