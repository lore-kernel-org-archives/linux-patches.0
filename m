Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869723;
	b=MkG9vZSTWC/m4gcWDBpfKXFtLfjjxlI1LZ3AYKyTHaGBSCZ/X/t6/LYExQOaE7MCVYpB
	 QmZ6FFl7jQUl1F0Rr7Z/6myLb7pRWHlkcer8JjWyxfmuPHo4/fARbYAoaaA5xS1w0rouE
	 Jjr25paumObFX0UwY0cwOcK7epCi7/xM2D3GtYiM+ywLYxnMFHlvCAv1rn+BtWxiQLpsK
	 KWnTfj50bXSdDZjUv3LypbRtDU4s9Oy8oF5nIC0jt3WxDk4fVyxA+sOYn5NYVVChlCcb8
	 G5Er9+PYmoR/3OVNCOhqwO524DPC9TRlHtX3sMU0Yngtk0ZXzO0SS4KWIgBPPiYc9FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MAJSIS0CcBsea07iys+ED6bDciRIhesV63mwBd/WYH8=;
	b=tQqutOjaB4Nqij76uaSnYC1nacE2wTBWMplLXjA4SRP3MfWPUug5A6UkGmda6Flomf6Q
	 wZDH5dFbkuoGQDqYl29s1MyqWcl78IrA3lYM5veoZiA/PHJdGJZzNGwtCZyjTAiOeyTKo
	 BOJjSAnPYc8gC8jLmEEoWgfkrA5OgwUjR213DRbx8/vO7K95GY1x5P7px26mO0M74lywL
	 pjf44LlaMaV7QrtYDos+VNs5USvHJx/vwV724bORHvxsJIkfLZlgSO74VJOQ7c5PA9jqJ
	 NfqtB0yL5Rdz0dUl/fRMMfoG7bbiH/Zy7YdXKFZDpYLyBKofiyY1EwqPg8TVWJvv9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5XPIcSN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1E6606A31A;
	Mon, 21 Dec 2026 16:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5XPIcSN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9931F000D9;
	Mon, 21 Dec 2026 16:15:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869723;
	bh=MAJSIS0CcBsea07iys+ED6bDciRIhesV63mwBd/WYH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5XPIcSNlgsGUPxKiemZz49XR4afYuu9vlJTLmISw2Q6XzlgHZoqzJRVt2aNbhJe/
	 mudA6JumkSj8J2ABckYbGQ/X5SgIWTCg71HVxtrRF6r8w4fFMvu6kfJyMKOOumt9oi
	 iAml+aZn9jywuTPSezJl8FSf01SaNkJhSDJUz9tQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 150/336] mptcp: dont resend data acked without MPTCP opts
Date: Mon, 21 Dec 2026 16:51:31 +0100
Message-ID: <20261221155106.828943673@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit 2bf5f1f400fa7dfd44ec1a0a6a966ce7c070960b upstream.

The previous commit resets the subflow, instead of resending data that
has been acked without MPTCP options, but only if this data had already
been resent. Data acked without these options the first time was still
resent once: a peer that had fallen back to TCP alone, e.g. because a
middlebox removed the DSS of new data after a zero window probe,
delivered it a second time to the application, without error.

Track the TCP sequence number acked with MPTCP options, to also catch
data acked without them the first time. Only before any MP_JOIN subflow
has been established, also for the data already resent: after that, the
peer can no longer fall back to TCP, and the Data ACK can be omitted
when its value does not advance, see RFC 8684, sections 3.7 and 3.3.2.
On a single subflow, a peer omitting the Data ACK like this can then see
its subflow reset if this Data ACK is lost, as before at the next
resend, or if it drops data after having acked it at the TCP level.

This issue has been reported by Clashiko, and reproduced with a new
Packetdrill test: data acked without MPTCP options was resent at the
MPTCP level, instead of a reset:

  dss_resend_after_bare_ack_reset_server.pkt:28: error handling packet: live packet payload: expected 0 bytes vs actual 1000 bytes

Two other new tests check that this data is still resent after a join,
but not after a join rejected by the peer.

Fixes: 119d51e225fe ("mptcp: fallback when MPTCP opts are dropped after 1st data")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/options.c  |   19 ++++++++++++++-----
 net/mptcp/protocol.c |   11 ++++++++---
 net/mptcp/protocol.h |    2 ++
 net/mptcp/subflow.c  |    2 ++
 4 files changed, 26 insertions(+), 8 deletions(-)

--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1062,6 +1062,10 @@ static bool check_fully_established(stru
 		pr_warn_once("bogus mpc option on established client sk");
 
 set_fully_established:
+	/* the peer can no longer fall back to TCP */
+	if (subflow->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
+
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
@@ -1267,11 +1271,16 @@ bool mptcp_incoming_options(struct sock
 	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
 		return sk->sk_state != TCP_CLOSE;
 
-	/* MPTCP opt acking the old data, not an infinite map: no fallback */
-	if (unlikely(subflow->old_data_pending) && mp_opt.suboptions &&
-	    !(mp_opt.use_map && !mp_opt.data_len) &&
-	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
-		subflow->old_data_pending = 0;
+	/* MPTCP opts, not an infinite map: the peer did not fall back */
+	if (mp_opt.suboptions && !(mp_opt.use_map && !mp_opt.data_len)) {
+		u32 ack_seq = TCP_SKB_CB(skb)->ack_seq;
+
+		if (after(ack_seq, subflow->opt_ack_seq))
+			subflow->opt_ack_seq = ack_seq;
+		if (unlikely(subflow->old_data_pending) &&
+		    !before(ack_seq, subflow->old_data_end))
+			subflow->old_data_pending = 0;
+	}
 
 	if (unlikely(mp_opt.suboptions != OPTION_MPTCP_DSS)) {
 		if ((mp_opt.suboptions & OPTION_MPTCP_FASTCLOSE) &&
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -893,6 +893,9 @@ static void mptcp_subflow_joined(struct
 {
 	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
+	/* an active join is added once fully established, see options.c */
+	if (!mptcp_subflow_ctx(ssk)->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
 	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
 }
 
@@ -1364,10 +1367,12 @@ alloc_skb:
 		copy = 1;
 	}
 
-	/* old data acked without MPTCP opts: the peer may have fallen back */
+	/* data acked without MPTCP opts: the peer may have fallen back, only
+	 * possible before a join, see RFC 8684
+	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
-		     subflow->old_data_pending &&
-		     !before(tcp_sk(ssk)->snd_una, subflow->old_data_end))) {
+		     !test_bit(MPTCP_JOINED, &msk->flags) &&
+		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -118,6 +118,7 @@
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
 #define MPTCP_ORPHAN_COUNTED	5
+#define MPTCP_JOINED		6
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1
@@ -592,6 +593,7 @@ struct mptcp_subflow_context {
 	int     cached_sndbuf;	    /* sndbuf size when last synced with the msk sndbuf,
 				     * protected by the msk socket lock
 				     */
+	u32	opt_ack_seq;	    /* highest TCP ack_seq with MPTCP opts */
 
 	struct	sock *tcp_sock;	    /* tcp sk backpointer */
 	struct	sock *conn;	    /* parent mptcp_sock */
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -586,6 +586,7 @@ static void subflow_finish_connect(struc
 
 	msk = mptcp_sk(parent);
 	subflow->rel_write_seq = 1;
+	subflow->opt_ack_seq = tcp_sk(sk)->snd_una;
 	subflow->conn_finished = 1;
 	subflow->ssn_offset = TCP_SKB_CB(skb)->seq;
 	pr_debug("subflow=%p synack seq=%x\n", subflow, subflow->ssn_offset);
@@ -2130,6 +2131,7 @@ static void subflow_ulp_clone(const stru
 	new_ctx->tcp_state_change = old_ctx->tcp_state_change;
 	new_ctx->tcp_error_report = old_ctx->tcp_error_report;
 	new_ctx->rel_write_seq = 1;
+	new_ctx->opt_ack_seq = tcp_rsk(req)->snt_isn + 1;
 
 	if (subflow_req->mp_capable) {
 		/* see comments in subflow_syn_recv_sock(), MPTCP connection


