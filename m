Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436204;
	b=Qo0tPwYC/zLEVA1cmfLb2XdKLl1p1oNElCrwniCtNhUyNHmmO2xUp0n35LzHX/tL2y+E
	 NmoA7tKF0McfyPAMfQEqdLQ57r6KvEDXawxbt+PJAjsSiCTm/H+9WenOkU2mQd4Q2oVsL
	 g4/V/n7OXRrwzxQYshPlB0NRXJdFIdP+wVoaDuUtqvH9GwoO/ICZss3QtLIzIs6tAl8dX
	 EDBoq8hFbGZMXrq3VbC9lYuAm6vKhTfsc8htx+WfrWQgQt7+1Wx/fi+3iGYPWBYCDIujt
	 JxVLMx8Y9t+EjiIljhX2ESWT103WrJ2H+D7FJ1SMWJYh9l1+seV7KvuS4JN/E15reVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436204;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e98O1BG1G/2i0Uxp8vbFujb0i9AZ32F6WQrrkk3HC5k=;
	b=2sBTIy2bYfWzAxk0fuRzliEBjUnUMtdTrAf3kPqG+MDTAA86T2xuLyPLBowepp4z9hZA
	 L8YhjE3yOaAvPxgBzsUg6tmMIFtIuJ9JmYh1Hz3vUVdRCTwN43ooUx5ef1Qv7jzLzoQLm
	 JQaHd8WLZ02oSUUABn6RvbRtcGnmeyLBF+TuSI6CfGpTz0UYY/nuS+J+921xSzPO+/BRQ
	 hv9/gatzx31IyehQzu2Ohzc9hYeLZ+51+j5W33hqI5aHYjgW+6NVnIqoXizCOIArovf/v
	 /sTwJHTJcU+IYX8umN3MnmfWwnH9o2Ze462pdoRrdrQ33fjRw1AAwgbzNgBUXay7nMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ChulW1FI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8EE606A334;
	Wed, 16 Dec 2026 15:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ChulW1FI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B191C1F00936;
	Wed, 16 Dec 2026 15:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436204;
	bh=e98O1BG1G/2i0Uxp8vbFujb0i9AZ32F6WQrrkk3HC5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ChulW1FI4pm4jTjVpIOJ076aHLFtREvChKEjoHyCdbPK9GsEsHT/V5FKmVi2n+AFM
	 oCgS+XfPJFMWPupEotHyqbZ96mS/PKlI863juAvUtZJlLyMLyl8Y2u6Dj94k9LbrX9
	 ggDAySSnqO+fAzQyuIakMmL04Eglko5kCbkbDk/Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elkin Cruz <elkin@google.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0971/1124] wifi: nxpwifi: fix UAF after skb_realloc_headroom() in bridged RX
Date: Wed, 16 Dec 2026 15:51:52 +0100
Message-ID: <20261216145407.122394171@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Elkin Cruz <elkin@google.com>

commit df1b6426e3867efbbcfd2e656b7f5d75f0370d53 upstream.

In nxpwifi_uap_queue_bridged_pkt(), uap_rx_pd and rx_pkt_hdr point into
the original skb->data buffer. If skb_headroom(skb) is less than
NXPWIFI_MIN_DATA_HEADER_LEN, skb_realloc_headroom() allocates a new skb
and kfree_skb() frees the old skb, leaving uap_rx_pd and rx_pkt_hdr
dangling when updating station and bridge statistics (in addition to
rx_pkt_hdr->eth803_hdr.h_source having been partially overwritten in the
SNAP-to-Ethernet-II header move).

Cache rx_rate and ht_info from uap_rx_pd once packet bounds are verified
and read h_source and h_dest via p_ethhdr = (void *)skb->data after the
headroom reallocation block.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/uap_txrx.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/uap_txrx.c b/drivers/net/wireless/nxp/nxpwifi/uap_txrx.c
index 840dddfc4f5a..c3191575db17 100644
--- a/drivers/net/wireless/nxp/nxpwifi/uap_txrx.c
+++ b/drivers/net/wireless/nxp/nxpwifi/uap_txrx.c
@@ -84,6 +84,7 @@ nxpwifi_uap_queue_bridged_pkt(struct nxpwifi_private *priv,
 	int hdr_chop;
 	struct ethhdr *p_ethhdr;
 	struct nxpwifi_sta_node *src_node;
+	u8 rx_rate, ht_info;
 	int index;
 
 	uap_rx_pd = (struct uap_rxpd *)(skb->data);
@@ -105,6 +106,9 @@ nxpwifi_uap_queue_bridged_pkt(struct nxpwifi_private *priv,
 		return;
 	}
 
+	rx_rate = uap_rx_pd->rx_rate;
+	ht_info = uap_rx_pd->ht_info;
+
 	if ((!memcmp(&rx_pkt_hdr->rfc1042_hdr, bridge_tunnel_header,
 		     sizeof(bridge_tunnel_header))) ||
 	    (!memcmp(&rx_pkt_hdr->rfc1042_hdr, rfc1042_header,
@@ -178,18 +182,19 @@ nxpwifi_uap_queue_bridged_pkt(struct nxpwifi_private *priv,
 	tx_info->bss_type = priv->bss_type;
 	tx_info->flags |= NXPWIFI_BUF_FLAG_BRIDGED_PKT;
 
+	p_ethhdr = (void *)skb->data;
 	rcu_read_lock();
-	src_node = nxpwifi_get_sta_entry(priv, rx_pkt_hdr->eth803_hdr.h_source);
+	src_node = nxpwifi_get_sta_entry(priv, p_ethhdr->h_source);
 	if (src_node) {
 		src_node->stats.last_rx = jiffies;
 		src_node->stats.rx_bytes += skb->len;
 		src_node->stats.rx_packets++;
-		src_node->stats.last_tx_rate = uap_rx_pd->rx_rate;
-		src_node->stats.last_tx_htinfo = uap_rx_pd->ht_info;
+		src_node->stats.last_tx_rate = rx_rate;
+		src_node->stats.last_tx_htinfo = ht_info;
 	}
 	rcu_read_unlock();
 
-	if (is_unicast_ether_addr(rx_pkt_hdr->eth803_hdr.h_dest)) {
+	if (is_unicast_ether_addr(p_ethhdr->h_dest)) {
 		/*
 		 * Update bridge packet statistics as the
 		 * packet is not going to kernel/upper layer.
-- 
2.56.1



