Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444510;
	b=H99kWE/zwbjAJNoMcTdMayVzchao0HBurKTNLjZ+euxaiAcAC4/I2xfiTbyWUz490O8H
	 +KK2V7Iose6kFKqkgCSsc/cF1J37X2ekWXVeoixRMEdG8wbaeGQ9w3Ikcrp33/YMo4evw
	 MPHeaIZrem532QcOPcFPas4Cw2T3TXvM9AlIM8zFJ4WkM0cEFD2zBmh6jNM6fFd7AVieL
	 iAhLaS3rucWVR8npXCC98ygB3XmUgZFObTsF8NEW8hZKPz/xOnHkqLgukOKPWhdsTndBB
	 WCFS6AXjysCsHUTIwcLBDLS3XPC4Z7ddzfFxAM0nrM1HJoaNxWFTUBioKeh8BczqEvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iWcq8gt5JTw0N3pTb4oInv/EdUyvGsVfjXKbmGbNt0M=;
	b=sNOgjTDWDRhOXFIMKvXFDu1W68yTtzvXC+Vom3WWjq+2r+YoWDBzsAXyvfhJSl3o0p4m
	 XVcH+9QfLLq66sqLY5YJuR8mzqr3xaMepPps72JzL4DOVc7CmNjaI7obK6dgeN3Wqd9YJ
	 d83u/+a0stxVmSE0L0a9nClciaVeh+LI7H9TVUu6UUC3OCy/IQEMR2AF9AqEZeMQ+cAa5
	 CCdnFZL0VVzapV0kyfwc1Xp0uEwlaRZPDz6Gpq7Pig7dX7B3GSyeAnHFT7Uh2+JXWL1oz
	 fPTMK5YKdtdCZtDuI8hvgLPwoVT2QjmVmUEk5mthWXUhlJAsFhokGaTRedPVVXAxJJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSxxd6zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591CC606A69B;
	Wed, 16 Dec 2026 18:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QSxxd6zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69FC91F00936;
	Wed, 16 Dec 2026 18:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444509;
	bh=iWcq8gt5JTw0N3pTb4oInv/EdUyvGsVfjXKbmGbNt0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QSxxd6zcpdt4CQCa5yWKexqjifRWukGj3d1iJ1aAlv3Z8zxLjLIqKwcqPJXnKUKkP
	 scNXvP+GdWSLYUenCDj8zL5Kl+U8uAxKgP8GivLkfsz9SvqU412P1NpNWahL/Jlj8s
	 ipt+ZD7k5+9gZEueXX6RFcMt6v/SVPoajLoA7XjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 135/540] tipc: check the monitor record length before reading it
Date: Wed, 16 Dec 2026 15:46:32 +0100
Message-ID: <20261216145249.932127310@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index e96dcdaa93894..ec91d0a2f723a 100644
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



