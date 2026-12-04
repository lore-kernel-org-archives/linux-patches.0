Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389474;
	b=sjg7CQ0k36ZcVNqFFUNfdCsrxb8fmSzgtLja8OGfS9VxOcmM3NsPxVXsDZzyO3YVyTs/
	 NnR0akife3tgZ+szh1E/ir7XA4v7C8VBjGsFft8SwWF65h80w8HUHl6+9yw276civPV4U
	 JscP3Qv7Ml2T+3KwirKX7U94jqItses4XG+fGgsbnUjG6pd6Mlh4r9mlPT8vN6064gxbU
	 OaiyvlGO6GeeBbz+iTaLIcACvIDJlu9fw3g2GpPVOfxkiEf9c/EKfONAoNB1PNsp7u7EM
	 LxhGqPnMlv627U4JxfLjeZO4A2wFqOr+r/fld1jYdeFTgiuAB1OTIYq68BirRUgutOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vqxmj7u2KqYZFeK5VDeuLLcP8t45VJyWyHaw0jReULA=;
	b=Y9/k5RynRUduwSousWydapgZrMkMuy3yhgFmer8amH5dIoAeevRpZXpmyJyUJobTIBUp
	 aPzg1rXokbblffQzpM4AI51c/Y7bpmok/Jy8ROT25r5k8rA/e+QysceuiPwvrG981Qo1r
	 dpIh+/Qys7vwNk3A5I23MufRxIUGCR1J4P1GjywFZeOg1V1ACV8goT2IjoobCWiVKRrUp
	 eMJ1Plr2QBBDu2osjA+7AobMIGxINyD1C5l2GW+0ouJ9YDGTU+nSehI04/Vh+ePyOaUgV
	 x+5HuToWPzbJVX4qK4f52MvKWiQ2hFRYRZm33U4f0vAli2THxnZNlwCztcwt1yjzoow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y91K30JU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BBD606A322;
	Fri,  4 Dec 2026 13:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y91K30JU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2D51F00931;
	Fri,  4 Dec 2026 13:04:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389474;
	bh=Vqxmj7u2KqYZFeK5VDeuLLcP8t45VJyWyHaw0jReULA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y91K30JUwX2jxvL8U+afSjV18vp4RzSMDsDnL995ZOV9/UhEt6oxqKHyA5csXOiI+
	 LrzWdn+nzHVfuDt8Sr4hTPgMYgNIwV7NTn3sT9l1xUCdLgLLdDsUa1AR2URuMbwjAd
	 GTw9dtTUnli8B9G8tYpTdkcsWjgZTFMjmavXKk6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 1004/1059] net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
Date: Fri,  4 Dec 2026 19:08:55 +0900
Message-ID: <20261204100709.994539483@linuxfoundation.org>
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

From: Christian Schmidbauer <opensource@grische.xyz>

commit fcfc52fcf89a3076c3a9afbbc70c0fecd2b5fc8d upstream.

Commit ee0aace5f844 ("net: stmmac: Correctly handle Rx checksum offload
errors") taught stmmac_rx() to honour the csum_none status, but
stmmac_dispatch_skb_zc() still ignores it and sets CHECKSUM_UNNECESSARY
for every IP frame whenever the checksum offload engine (CoE) is
enabled.

Since commit fe4042797651 ("net: stmmac: dwmac4: stop hardware from
dropping checksum-error packets") dwmac4 delivers such frames instead of
dropping them, so this path receives them.

Mark the skb CHECKSUM_NONE when csum_none is set, as stmmac_rx() does.

Fixes: bba2556efad6 ("net: stmmac: Enable RX via AF_XDP zero-copy")
Cc: <stable@vger.kernel.org>
Signed-off-by: Christian Schmidbauer <opensource@grische.xyz>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261114133640.3285413-2-opensource@grische.xyz
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -4990,7 +4990,7 @@ static struct sk_buff *stmmac_construct_
 
 static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 				   struct dma_desc *p, struct dma_desc *np,
-				   struct xdp_buff *xdp)
+				   struct xdp_buff *xdp, int status)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
 	struct stmmac_channel *ch = &priv->channel[queue];
@@ -5010,7 +5010,8 @@ static void stmmac_dispatch_skb_zc(struc
 	stmmac_rx_vlan(priv->dev, skb);
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb))
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5229,7 +5230,8 @@ read_again:
 
 		switch (res) {
 		case STMMAC_XDP_PASS:
-			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp);
+			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp,
+					       status);
 			xsk_buff_free(buf->xdp);
 			break;
 		case STMMAC_XDP_CONSUMED:


