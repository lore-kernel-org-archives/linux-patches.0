Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384044;
	b=ZPw76EBeNidkM2YwUF3xQLwD23E7sXCNruXZPGie15djMpUEc6+8KodBzEYnkkzUYxAd
	 ild9BSuGx8R2QAW/rtAh34XbpEjUnKBZ6Rk2ZnyL8Q77XpuYjDIP0HkDKum//b1oSZpBw
	 oq+drPmhMnSJ8tj+zDd7swFWsbxCaxnkgK5BfFbdqxwJvfRU3DxZisc9Kqh76NxvXmxqD
	 uEaNHlmljsW2fEhK33lfoWs1AfeJlYMPjR/gd9qAhr7vNk4Gxt0Tmm5KpjscO9XSAeaub
	 RLCJUS5X7+0A7/gTHngTcD4INg2fJ2u4yIRTgxA1tJxa0BNbA8r8MNzOB1vaYuZnDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P2TAGkUQSQsr3R0Zk42tJ1kQw6QO78SH2g/OqMFgjPQ=;
	b=Uq55vN8FyweOkgft3wOfmZRNYyfRg+uxG3anFcrZwx9YJGTSc7irglEIV2Y2ya7QLBDd
	 QKmOPkODBD5xk/Yd1AzowX5lHWI44yTCMekSTOLSTyVgr+8KivwEYLjW6GuvKlMYPx31g
	 Y9ZRVXloKhFYULa3Dxt1bqXKHAIxS0RBp93YwkWDIU8i8cKQMKpI5zfeUkKaviQaeuHx8
	 xSaRJHWfmBmc2MsVLiOyNs9IcCKL/1qYWIA3hWbW8n+20felnm2lqFz+D3MqgwSNsb9mT
	 jUtNe/s9fEIAXMi+9avWM7Nf2hUhLuZ4uLFZXZ6zHNRbZVl+YinJImt+6t46QVDF27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pIoLc4Bw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F728606A32D;
	Fri,  4 Dec 2026 11:34:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pIoLc4Bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4981F000C2;
	Fri,  4 Dec 2026 11:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384044;
	bh=P2TAGkUQSQsr3R0Zk42tJ1kQw6QO78SH2g/OqMFgjPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pIoLc4BwaaatFU2rxeNTppOIKSfqsC6b4LHhj9J1ROH5VQ2qhbCX9KvErrw5G69tS
	 FyOFHDENPvH2Ldzczhv2HDD7x5fe18LGADMiRxOL9+Ec7+maCgcPnAqN23QYf1J8gs
	 QcqpMBl79jRFwjGhdxsz0NA0wyEBqJ1RD+m9SGf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 473/555] net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
Date: Fri,  4 Dec 2026 19:08:36 +0900
Message-ID: <20261204100627.275438755@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
@@ -5176,7 +5176,7 @@ static struct sk_buff *stmmac_construct_
 
 static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 				   struct dma_desc *p, struct dma_desc *np,
-				   struct xdp_buff *xdp)
+				   struct xdp_buff *xdp, int status)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
 	struct stmmac_channel *ch = &priv->channel[queue];
@@ -5201,7 +5201,8 @@ static void stmmac_dispatch_skb_zc(struc
 		stmmac_rx_vlan(priv->dev, skb);
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb))
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5436,7 +5437,8 @@ read_again:
 
 		switch (res) {
 		case STMMAC_XDP_PASS:
-			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp);
+			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp,
+					       status);
 			xsk_buff_free(buf->xdp);
 			break;
 		case STMMAC_XDP_CONSUMED:


