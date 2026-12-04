Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382676;
	b=pu16yLnbHh9OvkWtL0xftVlemsMeMTZr5Fi5CCqYVFL7GJCqh7iJzbO2GYueMLJFfigV
	 qElojfVm37assf5i37ecEemSOXt13mwjHP5R8H10L9iqtNPKUs5aIsTfvxZInnxiHOz8S
	 Y3Pe4I8UXby0v3jJdgB2n2X2Qag4c4M40RmMsVaP+r+WmmNQstVOmynlUAmArVdfAbPiG
	 4Ivs74D+nC7kO2CChvY1gQtYgaZs2S7J7cODAyhEcutj9g0/zb3XUI5ZPAYEhpfm5Vg+y
	 M2b/qr0kAjxrC4DZLnkO5W4unaquK6Ao0Zd1UQD6Kykg/SQgfkxwAtJ/ADFFPvQ2EZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YAu+cw8icIxjDXJLfPFR1ylbkvtX8i5v3gl/qXEVNbs=;
	b=0e5UhxINW+YhxeunJbJkEEwRUqEExoP1PKIcGx6Nr1h/PH6mEiPNxVz8w2hJWg1ZUbEK
	 Gjwd/dAX3vHYqIiv6l4HN/17VEYiJmuTJZNjM12yvkYmpdchbwCqajc7dKdYZ7/9QpRFV
	 XGlKH+24aFFICDHtC+cpcmQ4eIFOFXeIr+ERXrkoBzhamtAeYVTgTiPe3mKxOsxh3LjAc
	 VZXkqTbHcw40ESUAXSSBgpztHHeqDn+UKO2tOR1oSmaObx3E63pLdaO9nPjlnVf9+skm9
	 gUFVoJ0HhhM1pjUA1ZrI3aOq2wDJXTNu982E/5XXAuk8vryYVc+CgZihNMiIMR6pcig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZjKN9uTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0FB606A32C;
	Fri,  4 Dec 2026 11:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZjKN9uTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557131F000CE;
	Fri,  4 Dec 2026 11:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382675;
	bh=YAu+cw8icIxjDXJLfPFR1ylbkvtX8i5v3gl/qXEVNbs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZjKN9uTPg9ajV2J2zUGz89SVqPCLVOVD95hzvPUcMxlVkQhIEq+648Z+Tj01yUsot
	 kUVNCw0NkCnjtxe+gHws1FXdOiwGeJ3x32G+VdTyHcsEUwoHxEIHRhOKTTLZvErDfY
	 ez5mzFyH6hcqz0QT4aHSSAE2lsn+aS5xgzLai6J4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 557/703] net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
Date: Fri,  4 Dec 2026 19:07:36 +0900
Message-ID: <20261204100642.596929639@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -5218,7 +5218,7 @@ static struct sk_buff *stmmac_construct_
 
 static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 				   struct dma_desc *p, struct dma_desc *np,
-				   struct xdp_buff *xdp)
+				   struct xdp_buff *xdp, int status)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
 	struct stmmac_channel *ch = &priv->channel[queue];
@@ -5246,7 +5246,8 @@ static void stmmac_dispatch_skb_zc(struc
 
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb))
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5485,7 +5486,8 @@ read_again:
 
 		switch (res) {
 		case STMMAC_XDP_PASS:
-			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp);
+			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp,
+					       status);
 			xsk_buff_free(buf->xdp);
 			break;
 		case STMMAC_XDP_CONSUMED:


