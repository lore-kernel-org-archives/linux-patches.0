Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436939;
	b=b/ULAJRS3Hn92qVFIMBagr05ppbx+VybUS/3JeYJqj4QPmaHq9dV4sD51WpvEUXBDBMs
	 H6Mt2mzkppNt39SKXNCwS8/9cVUXe2ShwLkRuGydimvp4oR1eVts5IgN07YLa8oVX7dHx
	 LCyc8hlIDsMRs0o0EflexVvz94h6Ipzc5nJWofvbtdr1iImzXCJ0DH5fuwhb2h2yNB2WJ
	 KW2xFvnNrUe891JhT86UGUtCu+kF+Q/PmQ+EibhCtvgGV6ATXZgv+BkZZia3LlIdHIska
	 jIQijznO/nSAS8/j3O1H/bRNSiNpTXbMQhATDvYWr5iUZFA7zkuiKaW9dvibkt8RlTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBVK+u0Ajdr5zT/sre30cR9u0yFQ4dnVjHXiE2jyV2g=;
	b=xhjkE/wA4KpJgTCwr0yM1Kgv+99OhSIEzzKQzLWzuRcV8kJDDzhnZY4K28bT2IJDTCfS
	 sinp1ZHThVqnFZX/3H/sIkxe8d8FJauwXgcCwAvMdL85OCD15xkBvUNEjAZ3kNTBKsI/p
	 ZGOiUqH6PO/ntUtoe63ymw+bKf/gj0VwKU2oIU1L1wNrwpcPWtu9JRdqVqWNoCw1ZmHlC
	 jDhmtfGipJGN6pZ1O5888A5lF12w8QrVo10SI+rtueOlPMGxyX1PdFgIfvwndaaXlIJ4a
	 Np+9hkzZYvF30nSt/UXKz4movieMhwFn8wjf4V44v3b4eo89fhIgLyApI29u/saSl9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C0vHS8ny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61CB606A31D;
	Wed, 16 Dec 2026 16:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C0vHS8ny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0690D1F00936;
	Wed, 16 Dec 2026 16:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436939;
	bh=oBVK+u0Ajdr5zT/sre30cR9u0yFQ4dnVjHXiE2jyV2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C0vHS8nyamPXGNPvfXTb3RMZYToIicRYlmOWEEC7NnRn0eEvlZgnb+uUtICLzB/iq
	 T+TJpn/n9G1KohjyXGZaZbxDdb68sUaW74BBX6xrJVvGZeawXDE/HoRJi1l8oAX5Z8
	 vm4hWa+Vv7ZGOCCdS8UFn+ia2cON+g+OoYlZ2Euk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jingxuan Xie <jingxuanxie@deeproute.ai>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 113/986] af_packet: prepare the virtio header before reserving an RX frame
Date: Wed, 16 Dec 2026 15:39:32 +0100
Message-ID: <20261216145332.325444051@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jingxuan Xie <jingxuanxie@deeproute.ai>

[ Upstream commit 2a9607fbde2d780ea93f6b814fc8c809ca3f3cb0 ]

tpacket_rcv() calls virtio_net_hdr_from_skb() after reserving a ring
frame with packet_current_rx_frame(). On TPACKET_V3,
__packet_lookup_frame_in_block() -> prb_fill_curr_block() has already
incremented BLOCK_NUM_PKTS(pbd), advanced BLOCK_LEN(pbd) and
pkc->nxt_offset, updated pkc->prev, written ppd->tp_next_offset, and
executed prb_run_all_ft_ops() (setting tp_status, VLAN fields, and
tp_rxhash). If virtio_net_hdr_from_skb() then fails (for example, on an
unsupported GSO type such as SKB_GSO_UDP), tpacket_rcv() only calls
prb_clear_blk_fill_status() to release blk_fill_in_prog_lock and jumps
to drop_n_account.

None of that TPACKET_V3 block state is reverted. When the block later
retires, BLOCK_NUM_PKTS(pbd) still includes the dropped frame and exposes
an incomplete record with unpopulated (zero or stale) tp_len,
tp_snaplen, tp_mac, timestamps, and payload to userspace. Worse, if the
failing packet was the last frame in the block, prb_close_block() uses
pkc->prev to zero tp_next_offset and populates h1->ts_last_pkt from that
incomplete header's unpopulated or stale timestamps.

Found by code inspection while working on TPACKET_V3 block retirement.

Move virtio_net_hdr_from_skb() before spin_lock(&sk->sk_receive_queue.lock)
into a stack virtio_net_hdr (after the snaplen < 0 clamps that clear
vnet_hdr_sz), and jump to a new drop_n_account_unlocked label right
after spin_unlock(&sk->sk_receive_queue.lock) on error. This preserves
tp_drops accounting, sk_data_ready(), copy_skb cleanup, drop reason, and
skb_head/skb_len restoration without reserving a frame or dirtying ring
memory. Copy the prepared header into the reserved frame with memcpy()
after packet_current_rx_frame() and rx_owner_map checks succeed, keeping
virtio_net_hdr_from_skb() outside the receive queue lock.

The unpopulated TPACKET_V3 frame and ts_last_pkt corruption were
reproduced on an unmodified kernel (without kernel instrumentation) in
ARM64 QEMU (with KASAN and lockdep) by injecting a VIRTIO_NET_HDR_GSO_UDP
packet via IFF_TAP | IFF_VNET_HDR, and confirmed resolved after applying
this fix across TPACKET_V3 (failing-only and mixed blocks,
PACKET_VNET_HDR and PACKET_VNET_HDR_SZ), TPACKET_V2 (normal and
truncated copy_skb paths, unshared and shared skb), plus psock_tpacket
and psock_fanout selftests.

Fixes: 58d19b19cd99 ("packet: vnet_hdr support for tpacket_rcv")
Signed-off-by: Jingxuan Xie <jingxuanxie@deeproute.ai>
Link: https://patch.msgid.link/20261201080829.51019-1-jingxuanxie@deeproute.ai
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/packet/af_packet.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index e48a435e87408..186f35f9006c1 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2281,6 +2281,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 	unsigned short macoff, hdrlen;
 	unsigned int netoff;
 	struct sk_buff *copy_skb = NULL;
+	struct virtio_net_hdr vnet_hdr;
 	struct timespec64 ts;
 	__u32 ts_status;
 	unsigned int slot_id = 0;
@@ -2387,6 +2388,10 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 			vnet_hdr_sz = 0;
 		}
 	}
+	if (vnet_hdr_sz &&
+	    virtio_net_hdr_from_skb(skb, &vnet_hdr, vio_le(), true, 0))
+		goto drop_n_account_unlocked;
+
 	spin_lock(&sk->sk_receive_queue.lock);
 	h.raw = packet_current_rx_frame(po, skb,
 					TP_STATUS_KERNEL, (macoff+snaplen));
@@ -2400,16 +2405,9 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 		__set_bit(slot_id, po->rx_ring.rx_owner_map);
 	}
 
-	if (vnet_hdr_sz &&
-	    virtio_net_hdr_from_skb(skb, h.raw + macoff -
-				    sizeof(struct virtio_net_hdr),
-				    vio_le(), true, 0)) {
-		if (po->tp_version <= TPACKET_V2)
-			__clear_bit(slot_id, po->rx_ring.rx_owner_map);
-		else
-			prb_clear_blk_fill_status(&po->rx_ring);
-		goto drop_n_account;
-	}
+	if (vnet_hdr_sz)
+		memcpy(h.raw + macoff - sizeof(vnet_hdr), &vnet_hdr,
+		       sizeof(vnet_hdr));
 
 	if (po->tp_version <= TPACKET_V2) {
 		packet_increment_rx_head(po, &po->rx_ring);
@@ -2542,6 +2540,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 
 drop_n_account:
 	spin_unlock(&sk->sk_receive_queue.lock);
+drop_n_account_unlocked:
 	atomic_inc(&po->tp_drops);
 	drop_reason = SKB_DROP_REASON_PACKET_SOCK_ERROR;
 
-- 
2.53.0



