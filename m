Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917526;
	b=uHxbA1hMsa246m+mrAKIh0sDDhq9R2BcR9MAJK5gXfRxY8xM2VdP0qG42OSf4b3nbOqx
	 wDlZHoFaY3S9k/lEfCaql+pTWXhhs2beEaGe24tyDd0UE5kwJAlNl7zN3OVzs8DSkJIqk
	 gSfvNdioNMC2Abc+lpWAiPPZN4qKA5At/jaJ+LFo0vBOc3UhggdUH7cKTwBslKxzImP+9
	 TKd3Uevy3qxdQdFsNF8pw1BNVfC/HWn0ma72qPIJpoJdnu9hpaF/fyiimqnUAhIiRHkCE
	 a35Ia1q6a30ZD8sli60YWvbByi8uO3dGdXW54qrvCe4EwPCi2gNWWiIP7TI6BpDdGsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8g0lENQPrXazhRL3cV/9evA0i0b37kqBj428RqSrHDE=;
	b=Mii/M7fjix28vdGIc+BoBzaUW+GLNsnc4IaCuxoA3Z17hUuYoxvq051fidog32UrRz6W
	 XqyqzMaAyFSHNFt9uF1U9AboL8dPRDR7m4fX0WpKn3QYrVyQ8+E1U2rsaIc2mLwk+k2wR
	 M5sVEEvb2R5G8mkbK2m940prKWYpcXU2gv/+dA+3N/huKwMg8BPQ3wcrsn5tBfLBL/wqS
	 nng/mYd5ZbsnTJfMTXKx7wdo+D88oxcxGccxEVUE5lSCZSvbnMO2/vEeCWhz8n3KRkNPK
	 J3HyVV/0EZVGFKn+45xok9vRqzCqsuv0JOVmHZVPu8o6yEByXBlF/Ubcz6y8w7irD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx7Ddqmf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFA5606A31A;
	Thu, 10 Dec 2026 15:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx7Ddqmf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19AB1F0092B;
	Thu, 10 Dec 2026 15:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917526;
	bh=8g0lENQPrXazhRL3cV/9evA0i0b37kqBj428RqSrHDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vx7DdqmfAh/zTc9DeuReAfEq32lg0El2k/W1OOvDotyXir+xUzMUobodWQ9Js0vfo
	 N+yJgFJ+/P7WNhP4i4IyE4ihG5H5Ca4BPew5t5NH7RY4EyLcDJPFxYdtvmqW9EQ3zD
	 Td2SeLL5UeG0IP5lCyIVrNfXLqDgQawTkuE5RoLI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexander Duyck <alexanderduyck@fb.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 260/443] net: Segment CHECKSUM_UNNECESSARY GSO skbs other than fraglist
Date: Thu, 10 Dec 2026 14:37:43 +0100
Message-ID: <20261210134027.027161497@linuxfoundation.org>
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

From: Alexander Duyck <alexanderduyck@fb.com>

[ Upstream commit fdca4b030c78fa2773a94fda3a6dc3ce5558a727 ]

The netif_needs_gso function lets a GSO skb reach the device unsegmented
when it is CHECKSUM_PARTIAL or CHECKSUM_UNNECESSARY. The second case was
added for FCoE, whose transmit path marked CRC offload that way at the
time. Commit 253aab0597d9 ("fcoe: Use CHECKSUM_PARTIAL to indicate CRC
offload") moved FCoE back to CHECKSUM_PARTIAL but left the exemption in
place, with nothing left that needed it. Fraglist GSO, added later, is
its only user today, as its segments already carry valid checksums.

A TCP GSO skb can still arrive as CHECKSUM_UNNECESSARY without being
fraglist. Hardware LRO builds its aggregates that way, for example mlx5
sets SKB_GSO_TCPV4 or SKB_GSO_TCPV6 and CHECKSUM_UNNECESSARY, without
SKB_GSO_DODGY. IP forwarding and bridging turn LRO off, but a tc mirred
redirect does not, so such an skb can be sent out another device. It
has no csum_start and its TCP checksum field is whatever the aggregate
left there. Drivers that only set up TSO for CHECKSUM_PARTIAL, such as
fbnic, i40e and ice, then send the whole skb as one oversized frame
with a bad checksum.

Have the validate_xmit_skb function mark any CHECKSUM_UNNECESSARY GSO
skb other than fraglist as CHECKSUM_NONE, which means the same on
transmit but is not exempt in the netif_needs_gso function. The
__skb_gso_segment function then unshares the header and the TCP GSO
code sets the skb up as CHECKSUM_PARTIAL, so a device with TSO segments
it in hardware. Without TSO, and for UDP, it is segmented in software.
The callers of the netif_needs_gso function that decide on segmentation
for themselves, such as tap, are left as they are.

Found by code inspection. In QEMU with an emulated fbnic, TCPv4 and
TCPv6 GSO skbs built this way each went out as a single 11 KB frame
with a bad TCP checksum. With this change they are segmented into
MSS-sized frames with valid checksums.

Fixes: 253aab0597d9 ("fcoe: Use CHECKSUM_PARTIAL to indicate CRC offload")
Signed-off-by: Alexander Duyck <alexanderduyck@fb.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/179372577673.49909.11253315483074546903.stgit@ahduyck-xeon-server.home.arpa
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Dropped the validate_xmit_unreadable_skb() context lines that this tree lacks and inserted the same 12-line check at the top of validate_xmit_skb(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 5210ea9676050..dc0d2bf3c3a76 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3803,6 +3803,18 @@ static struct sk_buff *validate_xmit_skb(struct sk_buff *skb, struct net_device
 {
 	netdev_features_t features;
 
+	/* Only fraglist GSO, whose segments already carry valid checksums,
+	 * can be handed to a device as CHECKSUM_UNNECESSARY. Any other GSO
+	 * skb has no csum_start for the device to segment from. NONE means
+	 * the same on transmit, but makes netif_needs_gso() send it to the
+	 * GSO code, which turns TCP into CHECKSUM_PARTIAL for TSO and
+	 * segments anything the device cannot offload in software.
+	 */
+	if (unlikely(skb->ip_summed == CHECKSUM_UNNECESSARY &&
+		     skb_is_gso(skb) &&
+		     !(skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST)))
+		skb->ip_summed = CHECKSUM_NONE;
+
 	features = netif_skb_features(skb);
 	skb = validate_xmit_vlan(skb, features);
 	if (unlikely(!skb))
-- 
2.53.0



