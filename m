Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439437;
	b=un+D7PSmtuwZpohVGqhQmMB6jTRAk/1uBJv332iYersTk1BZa+nIcbfTnBeBiPAmOgt1
	 RVtylYbibvtL1Ti08HwDLokFSl3gGaMcuyOLfZFGXJlKWVh0QZDAoL/crgd0JfjXX4JYO
	 k70BOzVBEFPQCgtjpgC43SIR9svoON2bGbSmUOgTCQZR2NAVX8WysfjB5D0XblVK/rHV7
	 jq22Mf0hKwJe5bU1lqxwDozYwaN6DT9fI3uoUQbq77XhgVzBjiyExuMhi2ZcLMNqs8dKD
	 xoUYzOdmSHIZeSsU5bySDoQ/qrubqDki5t10OOxEGzzLghMd4j/wjp14/8Nx8zFjzQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqxY6clKqJAMC6tcVBsahF8SipCMl4FM5EdH0uujn0Q=;
	b=J7ND4Bev89RfcmcYUydNs7CinmvAhb8F804I7CJqvhuMqsBff/IJnfvdeoJoDu1apiEL
	 bvt5ri8VWyh/kaK6iCxWmj+TnJwiFU2grCHql3aYCluJY1+2vLyStYl1IZL/nau6HBeuV
	 L/tJd+F40NG45XHWHTPg92WJPaSQ4U8/u8wGF34AglM8HJVf7pgHZx1/gmFtb4KML6iqm
	 /ZOtK/FRe6br77oJ92QjMCJIKVMkItLAVVExQlMUnO+3Rk8xVOIni/6o6GYKR5AhQUj9p
	 bJJEzGFQAGZkaKdWcfCieRPeC1nEpfg5++6ToySBMPPxjSkcsSZUV02cncvEXcaxvMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ce/OQRbO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82692606A31D;
	Wed, 16 Dec 2026 16:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ce/OQRbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EA41F00936;
	Wed, 16 Dec 2026 16:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439437;
	bh=OqxY6clKqJAMC6tcVBsahF8SipCMl4FM5EdH0uujn0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ce/OQRbOI9pUeY2lv8eqIjv/7O6WBrc0cMBrECi5ej9QDYr64MbLUtGoXdMcYfcVx
	 AKmImAx48vhtbT5UBKYOeNU2PB39r890zAr0kR2fBPXlWgslRd26S+Z7hFMR1PkJgc
	 ikRGy3N3Fkp4WZthmV4wrwRv94g3f5A4g5l96SDg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zijie Zhao <zijie4@illinois.edu>,
	Weidong Wang <weidongw@illinois.edu>,
	Allison Henderson <achender@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 697/986] net/rds: tcp: bound the memory held for an incoming message
Date: Wed, 16 Dec 2026 15:49:16 +0100
Message-ID: <20261216145345.616627999@linuxfoundation.org>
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

From: Weidong Wang <weidongw@illinois.edu>

commit 9015a3b827aebccbc8d410acecec29915b780b54 upstream.

rds_tcp_data_recv() queues pskb_extract() clones on the incoming
message until h_len bytes, taken from the peer's header, have arrived.
The clones are not charged to the socket, so a peer can make the
receiver hold up to 4 GiB by announcing a large h_len, or over 1 GiB
for a 1 MiB message sent one byte per segment, as each clone keeps the
truesize of the skb it was cut from.

Drop the connection when h_len exceeds RDS_MAX_MSG_SIZE, the limit
rds_sendmsg() enforces since v4.11, and discard the rest of the stream
until shutdown. Copy, rather than clone, pieces smaller than a quarter
of their skb's truesize, appending to a linear skb until it is full, so
that a message holds at most about four times its size.

Found by an AI code review agent and reproduced under QEMU. The fix and
changelog were drafted with AI assistance (Claude), then reviewed and
tested by the submitter.

Fixes: 70041088e3b9 ("RDS: Add TCP transport to RDS")
Cc: stable@vger.kernel.org
Cc: Zijie Zhao <zijie4@illinois.edu>
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
Reviewed-by: Allison Henderson <achender@kernel.org>
Link: https://patch.msgid.link/20261201-h047-send-v3-1-a70043d448b1@illinois.edu
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/rds/tcp.h      |    1 
 net/rds/tcp_recv.c |   66 ++++++++++++++++++++++++++++++++++++++++++++++++-----
 2 files changed, 61 insertions(+), 6 deletions(-)

--- a/net/rds/tcp.h
+++ b/net/rds/tcp.h
@@ -7,6 +7,7 @@
 struct rds_tcp_incoming {
 	struct rds_incoming	ti_inc;
 	struct sk_buff_head	ti_skb_list;
+	bool			ti_tail_copy;	/* last skb is a copy, can be appended to */
 };
 
 struct rds_tcp_connection {
--- a/net/rds/tcp_recv.c
+++ b/net/rds/tcp_recv.c
@@ -147,6 +147,15 @@ static void rds_tcp_cong_recv(struct rds
 	rds_cong_map_updated(map, ~(u64) 0);
 }
 
+/*
+ * A clone made by pskb_extract() keeps the truesize of the skb it is cut
+ * from, however few bytes it holds, and none of it is charged to a socket.
+ * Pieces smaller than a quarter of that are copied instead, and once a
+ * copy has started, data is appended to it until it is full. A message
+ * then holds at most about four times its size.
+ */
+#define RDS_TCP_MAX_CLONE_RATIO	4
+
 struct rds_tcp_desc_arg {
 	struct rds_conn_path *conn_path;
 	gfp_t gfp;
@@ -189,6 +198,7 @@ static int rds_tcp_data_recv(read_descri
 			 * we've already serialized at a higher level.
 			 */
 			skb_queue_head_init(&tinc->ti_skb_list);
+			tinc->ti_tail_copy = false;
 		}
 
 		if (left && tc->t_tinc_hdr_rem) {
@@ -210,20 +220,64 @@ static int rds_tcp_data_recv(read_descri
 					be32_to_cpu(tinc->ti_inc.i_hdr.h_len);
 				tinc->ti_inc.i_rx_lat_trace[RDS_MSG_RX_START] =
 					local_clock();
+				/*
+				 * The payload is queued on tinc until the
+				 * whole message has arrived, so a peer must
+				 * not announce more than a sender is allowed
+				 * to send.
+				 */
+				if (tc->t_tinc_data_rem > RDS_MAX_MSG_SIZE)
+					rds_conn_path_drop(cp, false);
 			}
 		}
 
+		/*
+		 * After an oversized header the connection is being dropped:
+		 * consume and discard the rest of the stream until it is shut
+		 * down, so that the receive queue drains and the shutdown is
+		 * not held up.
+		 */
+		if (!tc->t_tinc_hdr_rem &&
+		    tc->t_tinc_data_rem > RDS_MAX_MSG_SIZE) {
+			left = 0;
+			break;
+		}
+
 		if (left && tc->t_tinc_data_rem) {
 			to_copy = min(tc->t_tinc_data_rem, left);
 
-			clone = pskb_extract(skb, offset, to_copy, arg->gfp);
-			if (!clone) {
-				desc->error = -ENOMEM;
-				goto out;
+			/* unreadable (devmem) frags can only be cloned */
+			clone = skb_peek_tail(&tinc->ti_skb_list);
+			if (skb_frags_readable(skb) &&
+			    ((tinc->ti_tail_copy && skb_tailroom(clone)) ||
+			     skb->truesize > RDS_TCP_MAX_CLONE_RATIO * to_copy)) {
+				if (!tinc->ti_tail_copy || !skb_tailroom(clone)) {
+					clone = alloc_skb(min_t(size_t,
+								tc->t_tinc_data_rem,
+								SKB_MAX_ORDER(0, 0)),
+							  arg->gfp);
+					if (!clone) {
+						desc->error = -ENOMEM;
+						goto out;
+					}
+					skb_queue_tail(&tinc->ti_skb_list, clone);
+					tinc->ti_tail_copy = true;
+				}
+				to_copy = min_t(size_t, to_copy,
+						skb_tailroom(clone));
+				skb_copy_bits(skb, offset,
+					      skb_put(clone, to_copy), to_copy);
+			} else {
+				clone = pskb_extract(skb, offset, to_copy,
+						     arg->gfp);
+				if (!clone) {
+					desc->error = -ENOMEM;
+					goto out;
+				}
+				skb_queue_tail(&tinc->ti_skb_list, clone);
+				tinc->ti_tail_copy = false;
 			}
 
-			skb_queue_tail(&tinc->ti_skb_list, clone);
-
 			rdsdebug("skb %p data %p len %d off %u to_copy %zu -> "
 				 "clone %p data %p len %d\n",
 				 skb, skb->data, skb->len, offset, to_copy,


