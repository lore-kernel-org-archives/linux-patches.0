Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868696;
	b=ERugyzMcQoKhzrbVwAlhaRNgJ0nZQ0OtxmP9EIWXt8WPikkLga37GMA/RX/C1z6uImK1
	 OHTI4LX8USingnWPklQYFzteQPs+ddvpHAM+si5+KT05rZpC++Ul+Y4cxjosLKhJWZs7S
	 r+NaYi/Elf/D7DVvI1sE2vsWMv3TCTTWKVEAc89W1rYmu1JZ0BgO4fHc1NMxyklmpqdkm
	 Z0+z1WyDgYZgq1goY8HTkdtLMGVTBkvUqrz9f+1qAqUV4pEMCJ8l1kUtfA54XoWrwuMty
	 quW9xlcs8Vk82YZztVYl7XXqQbuFT1xfMUlZglk2KNvN+/Mj/Wux0Wty7vh9X9txR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868696;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p0UQXHXxL+Nvb8mGrel6z4fDcg1CjpWmPGnQf3Jawf0=;
	b=TSgWf6CRgnaBZdhPtw3B8Bgv1sADLgml8xbaO7vO8A+c5hV6OOwOp9uxHs70SiWESJdH
	 WcFKWsLwD3guKn4uYDWMqWsH1q3akUV/tonrjnzsUjZk1PahsnCAP29hqRd0Rc+EpMeov
	 8Vk2dDhgxl44KZFSNDr4r0c6CCK3HAyhERLWH1vO6MNu6CK9HdBm5K2dTGKGUjjnuaOgs
	 UWaHrcsmqESk6CfM5huHj3X9r8ST+Ca93FPWFVOGRzeWfT1uKFBVaHGCdIB14V5YYvbbL
	 APjL8UKL9bIN4uFIBT7e8Zk0Gzngp/FvUluNa260/HIPLIjvkODGfYyaCD2s/duhihQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xqqd7cWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1E8606A334;
	Mon, 21 Dec 2026 15:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xqqd7cWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AE01F000D9;
	Mon, 21 Dec 2026 15:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868696;
	bh=p0UQXHXxL+Nvb8mGrel6z4fDcg1CjpWmPGnQf3Jawf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xqqd7cWR3kBX3fCqOIuEHoDUOPQ6jbzjFjjg0bc5gqu7T9UhL4cj2Mk1a6V245DQL
	 9fuQYPteubPrNa/Ili5BLE1rCe2gi6WHqIAG8sEAVRXVUWktrvAaHp7U8rdCAhYaNY
	 pSi0pNhOiMM9SVdvygdJ6LxwqCGU/GGO6kYyjSyI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Quanye Yang <quanyeyang@proton.me>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 100/359] mptcp: annotate lockless access to sk->sk_err
Date: Mon, 21 Dec 2026 16:50:00 +0100
Message-ID: <20261221155108.384889960@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Quanye Yang <quanyeyang@proton.me>

[ Upstream commit 97870870b7dd7970d4e6090b63627abf2ee3e6a5 ]

sock_error() can clear sk_err with xchg() without the socket lock.

On the no-data msk recv and splice paths, call sock_error() once and
only stop when it returns a non-zero error. Annotate the remaining
msk send and subflow error-report peeks with READ_ONCE().

Signed-off-by: Quanye Yang <quanyeyang@proton.me>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260925-mptcp-sk-err-net-v5-2-0cac04d6ea48@proton.me
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: de40645ec9a2 ("mptcp: return EOF after a DATA_FIN, as TCP does")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 14 ++++++--------
 net/mptcp/subflow.c  |  4 ++--
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 30baa52036a10..14f092e2cbd97 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -964,7 +964,7 @@ static bool move_skbs_to_msk(struct mptcp_sock *msk, struct sock *ssk)
 
 	moved = __mptcp_move_skbs_from_subflow(msk, ssk, true);
 	__mptcp_ofo_queue(msk);
-	if (unlikely(ssk->sk_err))
+	if (unlikely(READ_ONCE(ssk->sk_err)))
 		__mptcp_subflow_error_report(sk, ssk);
 
 	/* If the moves have caught up with the DATA_FIN sequence number
@@ -2028,7 +2028,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	ret = -EPIPE;
-	if (unlikely(sk->sk_err || (sk->sk_shutdown & SEND_SHUTDOWN)))
+	if (unlikely(READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN)))
 		goto do_error;
 
 	pfrag = sk_page_frag(sk);
@@ -2431,10 +2431,9 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 			    !timeo)
 				break;
 		} else {
-			if (sk->sk_err) {
-				copied = sock_error(sk);
+			copied = sock_error(sk);
+			if (copied)
 				break;
-			}
 
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
@@ -4789,10 +4788,9 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
 				break;
 			if (sock_flag(sk, SOCK_DONE))
 				break;
-			if (sk->sk_err) {
-				ret = sock_error(sk);
+			ret = sock_error(sk);
+			if (ret)
 				break;
-			}
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
 			if (sk->sk_state == TCP_CLOSE) {
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index ccf9e8ebdfb14..4cd1d923be274 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1617,7 +1617,7 @@ static void subflow_data_ready(struct sock *sk)
 		if (mptcp_data_avail(msk) < parent->sk_rcvlowat &&
 		    (tcp_sk(sk)->rcv_nxt - tcp_sk(sk)->rcv_wup) > inet_csk(sk)->icsk_ack.rcv_mss)
 			inet_csk(sk)->icsk_ack.pending |= ICSK_ACK_NOW;
-	} else if (unlikely(sk->sk_err)) {
+	} else if (unlikely(READ_ONCE(sk->sk_err))) {
 		subflow_error_report(sk);
 	}
 }
@@ -1974,7 +1974,7 @@ static void subflow_state_change(struct sock *sk)
 	 */
 	if (mptcp_subflow_data_available(sk))
 		mptcp_data_ready(parent, sk);
-	else if (unlikely(sk->sk_err))
+	else if (unlikely(READ_ONCE(sk->sk_err)))
 		subflow_error_report(sk);
 
 	subflow_sched_work_if_closed(mptcp_sk(parent), sk);
-- 
2.53.0



