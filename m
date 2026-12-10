Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914021;
	b=e7AdCd403KdUYaRjHxMvOcTrfHFPv4tVuoo/TLQh7PsT0ztaF+Yh7+fs3HwOiQvhQlcS
	 4aQlHLV8DVMuzYEGklKs5Cf291Gy4DaJyrjAbzChan/7biw7M0wC4bcJVpZpzdvEZg+91
	 hZrKRA09FR3Rnz43lKOdkeE8MrXfGVJBRZnzlJ9v5jA74ZHX+/Q6YoqJhmQLOHCdH/0Bo
	 G69JiKOt73hQGlqZh696eNIEsLZDu00L1LMMLkK2q3UcFBXXRQi0JNW72TuwR3seuobHq
	 Oy+yrzZuF+aJnCi2t6GirX9iT47JYhQXRlj0zXbUxkYLm0v5Y8/qfi3OSwIW9SJaeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rODIk7B4PSFQ+N5C88Rm1tdmAyPoh6EIZzjFOAeI5O4=;
	b=A+8ZfqLzdXbFKjOMvRonIis5w1aUr6psZ2qQsqJSVfW90v7AYRuxiX5ptS8fcI7SyC8o
	 flKx1VmGckYs7r/t6zNqSeIzZ5HlyLA1svNwsAKwmgxFAB23vL27WhYiKHBztwTW237Bk
	 /ILEPLDZVHCYLnqdNNEC8oq9QmflU7Jn8Ymm7Qx7hV28zdcQMtYKUgRtyBW+WsM8+0AFu
	 S4DGZSEjxtkaVNdP5QxckTMjDDFyCnVHsSy8qR5C8oUzMwTEw+aXdOH7uRTdvlN8ZaaSO
	 7nuZWuyUp5JE9BCySRW8UIiEQ5Yix3ORgpfSzbrMzpH7D9wKn9xXhLHUfzLPKSGcarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WcfCtDFQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23723606A327;
	Thu, 10 Dec 2026 14:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WcfCtDFQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C421F0092B;
	Thu, 10 Dec 2026 14:47:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914021;
	bh=rODIk7B4PSFQ+N5C88Rm1tdmAyPoh6EIZzjFOAeI5O4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WcfCtDFQX90wuSR+zeJ6f7dsK7eQn+hdnI2Uae3hxawLynXx8ghD5xmDAsj6cDpcK
	 NebYqubNx1eCVS4WcZYf4ZtVgbeEqlqu+n3bHBSNt8+VBhjHPMjUynjnk4RYHZFxPj
	 lDh6tuXUaD96++gwoqsYyKmKpMbG6beitmf4TTfc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arun Iyengar <aiyengar1990@gmail.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 119/592] net: stmmac: drop the rest of the frame when napi_build_skb() fails
Date: Thu, 10 Dec 2026 14:33:10 +0100
Message-ID: <20261210134035.445556896@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Adapted the allocation-failure path to this tree's napi_alloc_skb() code, and replaced upstream's goto next with an inline count++ and continue because there is no next: label. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 378824a166ecb..c3274f755e8e5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5691,7 +5691,7 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			skb = napi_alloc_skb(&ch->rx_napi, buf1_len);
 			if (!skb) {
 				rx_dropped++;
-				count++;
+				error = 1;
 				goto drain_data;
 			}
 
@@ -5729,8 +5729,10 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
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



