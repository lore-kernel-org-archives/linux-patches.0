Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433305;
	b=El4H1o3E2oopkRfgVm16yl4MfvUmoywregKOcRZznp8Q26rQe92bwYqXpOv3vbpgvXio
	 D9Bj8z/BQ1dKrV4fz5vC4y8CHleeuaxdHpf7fQdBcbqMZ9Ha3R8oL1UvQEk7bpZvCUrYy
	 ZDcqtMuyRGdsWpQ6hqhCX6hQnBBDixfYwxxs7OnPF65dzmVPPsq0nhMFeug5lJKszrd97
	 VQbJUMYCxtIAD5/0lVmds0DdU39BsgIb6NeBWErOJOwRhMSeQQfOgTBBEnu7UE/chlFI8
	 6l1xCOQ1fln8sVhsefDv/C1F48AE1+YRH1t3Wf2yuFiw4F9NVjAUYgxRdUQjMDII0wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEEIr4EwORrVjupSFduZuhgmIAeayRUvhCiiayvCvP0=;
	b=tIr665K5lsmtBQdEHInVG0YvSlOoVgVTQYonArimuLA5Txt6uDBxGQbHKHWFN6dyOWDR
	 9LmpMYPDeyPTiRwxItVAvFPNaAQV027pej0qzbtN6Cd8bpb5lZrjkHL2b+WFBAMkLbyJl
	 IjMHuSexfaWHLj7D3hlzb2W9vyw+XldTvAy4c0dcGalSKnDiV8TifpAXmd15pSDf0yArR
	 /qR/hxL45sHSdebWBazVWP0/EzIZkmynEA0mb8aFTJtP0W29iGMpxMSKOyx1wxrTYko+6
	 T408l9dcOQ7dVyD8q80YPoahjy8uYwKhfWcZkmU72uYMX83htTHknzhlRWTHDUndXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXu9C5C5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F55606A31D;
	Wed, 16 Dec 2026 15:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wXu9C5C5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E4D1F01562;
	Wed, 16 Dec 2026 15:01:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433304;
	bh=fEEIr4EwORrVjupSFduZuhgmIAeayRUvhCiiayvCvP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wXu9C5C5TolI6HF/YxpmCrtXzSueDxdiHgnNKiiwj0X7Arqp4gPH6NK6P+3ap02e3
	 QnuGom8RD+RTuetqMhMQWaybOkNHgyjXhvTmwAWTaDaClVExqqpGQ32CIyUuTTAmr+
	 CbqC2CH9ONs47ghK0KlxoI+H/+pdoXsDJSapVjjY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0155/1124] tipc: check the monitor record length before reading it
Date: Wed, 16 Dec 2026 15:38:16 +0100
Message-ID: <20261216145346.461428311@linuxfoundation.org>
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
index 1a438e312d66b..5398ed3b6d0ae 100644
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



