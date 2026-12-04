Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386774;
	b=x9rfFJS30sgq2VqqQHGqoZg5X1zYQJhIX5UewPoSE+se+rX/8LQYGxM6NV+kY2biTfD9
	 lWE8/UJDqKXk4NjT+smPIKtbS/bmOl3lQ8wQm9zALhK8G5dBuLFR4+9LX06edwJT0rdfd
	 Nnk0F39Y3c1L4wRImtnTYuiDZhJNFsSbJSPtbNA6TFH1KhxaIu1FWEeEFqJtqBLpZFSBt
	 cQ0wFRmhCfcztCG6zS8PtHn9Kq/0m3bO6/HzZD1yfad4B6DAD5zwYtkkqIC5330lyiMSJ
	 2ia74phP8qJIkt+rrWpfZSRy55lIq9ZOZN3Dw/yQj9P5kUhEyDP/xr8p2VeyRVOoFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ap5gTmXVw1vkWjAJBkKKpSx993tu1iKVsGZcbt0Iiss=;
	b=pM+DWl4WSrBksraM21d2Ij1vACi5YVkcqozrpce9h5zx44h2x0GpdAUA0SApHRGhoSzS
	 AUkQXG+LCcjlEo9Tm5NH8NMb/5MnMH8fyxp54mrdeBq3GwoN7pS+2ta92EDr+rAH2vp1e
	 Gy9JngTOuZ1hKglSLhMds8zLFTythNQhtI6bsDyl0vlcOcaEf91dgEoW52n2Kglh8uA5v
	 OzpVbvr/O5c0r1AtMg40N4VMo1xfhMerl28DVOyQ2ZaFl4C7mu727WHnI9scqk7bafSAP
	 G4+atgSMhFVpln+ChV/kEvGIo/PkVMxMioaOYopNXCNNxw1Iiafge2TCMHaOYFah4hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R44QMys6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED65B606A322;
	Fri,  4 Dec 2026 12:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R44QMys6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6547A1F000C2;
	Fri,  4 Dec 2026 12:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386773;
	bh=ap5gTmXVw1vkWjAJBkKKpSx993tu1iKVsGZcbt0Iiss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R44QMys6I0Hjh1cgdTcux8glyyQP43sR+iSopU1I+mcCeNXjhrQGEZZ1PJVJwNRWX
	 RZ6ZIQo/pd2lLaGJ1Cd0GhwMz+e6volVrTika1OjTqvwtWRP1Pghz9+Zfhv3UecEIs
	 AuvYownwMBepR/vuZcEx3KFiM/wQUDkK8Ox7THhM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 1107/1167] net: stmmac: honour Rx checksum errors in the AF_XDP zero-copy path
Date: Fri,  4 Dec 2026 19:08:54 +0900
Message-ID: <20261204100731.023867572@linuxfoundation.org>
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
@@ -4999,7 +4999,7 @@ static struct sk_buff *stmmac_construct_
 
 static void stmmac_dispatch_skb_zc(struct stmmac_priv *priv, u32 queue,
 				   struct dma_desc *p, struct dma_desc *np,
-				   struct xdp_buff *xdp)
+				   struct xdp_buff *xdp, int status)
 {
 	struct stmmac_rxq_stats *rxq_stats = &priv->xstats.rxq_stats[queue];
 	struct stmmac_channel *ch = &priv->channel[queue];
@@ -5019,7 +5019,8 @@ static void stmmac_dispatch_skb_zc(struc
 	stmmac_rx_vlan(priv->dev, skb);
 	skb->protocol = eth_type_trans(skb, priv->dev);
 
-	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb))
+	if (unlikely(!coe) || !stmmac_has_ip_ethertype(skb) ||
+	    (status & csum_none))
 		skb_checksum_none_assert(skb);
 	else
 		skb->ip_summed = CHECKSUM_UNNECESSARY;
@@ -5254,7 +5255,8 @@ read_again:
 
 		switch (res) {
 		case STMMAC_XDP_PASS:
-			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp);
+			stmmac_dispatch_skb_zc(priv, queue, p, np, buf->xdp,
+					       status);
 			xsk_buff_free(buf->xdp);
 			break;
 		case STMMAC_XDP_CONSUMED:


