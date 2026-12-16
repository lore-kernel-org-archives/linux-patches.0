Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442729;
	b=A/R+Mq9MxPdQhTNMSna2bbeh5OlZWH7mwFlXWtPx70yFez8SrmJSaqZlWx4/hd3kJ3d4
	 js5RMJhu5Mbrd582WTKGJFM53ElB2N7VJMjiCLnj+toQWyEzlXP2O8vvGE7ppPrQ92x8R
	 n53THeMwrj0BOfo4VlIkkI0WLYuaQKB2ZSlH9X1+FHbqkpXjMZaknLskvY/TS1RRMRkzH
	 RexJ3hmchKDJWciwq9gE90tSYxtd27pf/TjKWV1z1Bh4n80CaVADl8SHgOa4E45hSDc7C
	 jb6qXS2JL/g1DFzmxKOaAcal6q4WYMW8yTREXMugKnTg6wSAFCX2u+lm3QTFMqhSh3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N/fWNdUBEEbTp9jvwzF6IlmFscvPtjqWEDgOJbmQkxM=;
	b=ZubGbzL4HReNs6IYUz58m9w6OH8zlfaKGiiI0P/XcS7kh/bUUXShr8YMEhUrsYaVopdw
	 gqe6SaDLd/lZngPGFAD1AiTn1cF0sqe3CRky9FuNGzJjtgm37PCBlu2vOb0A1GsYGGITY
	 mhS1Xnussz29CQnr3eKHwYb8GjjwLvf6tFK/YFPo/T5Vg0oRruNnBToGMSvVhur3ZLHTH
	 pbrUmFoSBPIlyxB80XW5szGVVmU2SiOi3dBbEfsjwP4qIZDRHFlu7CG4RaG7bv5S4+WMM
	 917cIwlwXu6/vK52BV/sgWozv7Xw3Os1fkWoEqNLH/KY1jYjDcnMaFH8VdNb9qYH8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g68cEL0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9759A606A320;
	Wed, 16 Dec 2026 17:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g68cEL0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE4B1F00936;
	Wed, 16 Dec 2026 17:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442729;
	bh=N/fWNdUBEEbTp9jvwzF6IlmFscvPtjqWEDgOJbmQkxM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g68cEL0CFrxsFEs0/lGTRML53tgoZr8X93FmrYxf42BHhJKeUhumtHtCS1xE8AZ2N
	 Yp+K2P7W8fdQZjznz1vmkDoY/ZLKIAVrcmPuJmPKoFz/oz7MW1KTzaCbapY2K83mh+
	 djjajkZESs6R4hldHPPRefY1t4OK1wsINBgofdMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 140/631] tipc: check the monitor record length before reading it
Date: Wed, 16 Dec 2026 15:45:16 +0100
Message-ID: <20261216145257.852930803@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 8fe5b963ebd5b51df301f70ce2c686987df3af32 ]

tipc_mon_rcv() reads member_cnt, gen, ack_gen and len from the domain
record before it checks that dlen covers the record header. A node
whose monitor is not active sends its STATE messages without a record
(tipc_mon_prep() leaves dlen at 0), which is the normal case in a
cluster below the monitoring threshold, so the receiver reads these
fields past the end of every such message:

  BUG: KMSAN: uninit-value in tipc_mon_rcv (net/tipc/monitor.c:499)
   tipc_mon_rcv (net/tipc/monitor.c:499)
   tipc_link_proto_rcv (net/tipc/link.c:2301)
   tipc_link_rcv (net/tipc/link.c:1773)
   tipc_rcv (net/tipc/node.c:2174)
   tipc_udp_recv (net/tipc/udp_media.c:389)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2433)
  Uninit was created at:
   __alloc_skb (net/core/skbuff.c:716)
   tipc_msg_create (net/tipc/msg.c:104)
   tipc_link_build_proto_msg (net/tipc/link.c:1857)
   tipc_link_proto_rcv (net/tipc/link.c:2311)

Read the fields only after the dlen check.

Fixes: 35c55c9877f8 ("tipc: add neighbor monitoring framework")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/179636224074.1014632.10566081812466493344@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/monitor.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/net/tipc/monitor.c b/net/tipc/monitor.c
index 76606813c3052..8d627534525c5 100644
--- a/net/tipc/monitor.c
+++ b/net/tipc/monitor.c
@@ -481,25 +481,26 @@ void tipc_mon_rcv(struct net *net, void *data, u16 dlen, u32 addr,
 		  struct tipc_mon_state *state, int bearer_id)
 {
 	struct tipc_monitor *mon = tipc_monitor(net, bearer_id);
+	u16 new_member_cnt, new_gen, acked_gen, arrv_dlen;
 	struct tipc_mon_domain *arrv_dom = data;
 	struct tipc_mon_domain dom_bef;
+	bool probing = state->probing;
+	int i, applied_bef, new_dlen;
 	struct tipc_mon_domain *dom;
 	struct tipc_peer *peer;
-	u16 new_member_cnt = mon_le16_to_cpu(arrv_dom->member_cnt);
-	int new_dlen = dom_rec_len(arrv_dom, new_member_cnt);
-	u16 new_gen = mon_le16_to_cpu(arrv_dom->gen);
-	u16 acked_gen = mon_le16_to_cpu(arrv_dom->ack_gen);
-	u16 arrv_dlen = mon_le16_to_cpu(arrv_dom->len);
-	bool probing = state->probing;
-	int i, applied_bef;
 
 	state->probing = false;
 
 	/* Sanity check received domain record */
-	if (new_member_cnt > MAX_MON_DOMAIN)
-		return;
 	if (dlen < dom_rec_len(arrv_dom, 0))
 		return;
+	new_member_cnt = mon_le16_to_cpu(arrv_dom->member_cnt);
+	new_dlen = dom_rec_len(arrv_dom, new_member_cnt);
+	new_gen = mon_le16_to_cpu(arrv_dom->gen);
+	acked_gen = mon_le16_to_cpu(arrv_dom->ack_gen);
+	arrv_dlen = mon_le16_to_cpu(arrv_dom->len);
+	if (new_member_cnt > MAX_MON_DOMAIN)
+		return;
 	if (dlen != dom_rec_len(arrv_dom, new_member_cnt))
 		return;
 	if (dlen < new_dlen || arrv_dlen != new_dlen)
-- 
2.53.0



