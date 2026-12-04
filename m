Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382790;
	b=PtW5H2eT9E2nfmn3WZ584HXMHizuxMKr6PC1akvCTqvlFr2D9wnL5LKgwCCngRA4mkRE
	 64RpN7XHkNJBG8TASiMQfqz3SNh8MppJUCNEvkceL2NLY2EsNTzKHvGSkIp3wKgYWgD4/
	 cxNnQKW4iVfKD4DU4vXJkoeahDIryl5E0LhNY9B2VEqZW59YExhXvncOvw0lgoVSZCokD
	 XNplf8lZGmFweNe7w/mcQeIRpgaJuBWBexTsUMFXWGcxi8yRZ/NtdJEIBgd+/n1H2ith8
	 JOhzvxRhIWhtLcw7FggKvLAHYPNX57ZrBzIS9zk08ZL77EXfMiT7r0Jd6UFyy2zVadA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6a7xY455BrUUH6wdxgd4aBitR9pv2UWVOAckPupufA=;
	b=Yb1PM+YGghDwQw1BgrLHe+AUf+3A1YzYen+2EHK/ZxnMRQXM59bqVgJI9y5+uCExoXyz
	 X6LDkGTrMopomP0syAcKX8328Hf8QonYU1hTbIFx5aeww8EEqQVNwOREk2hZSTa8OM6F6
	 +JX6M/B/UXVqQ2oCtpOrMIe+cLj6Z7ci4mDN1b7+WEkw0XEBw88FWEbm06t8T+bzkAzdC
	 fHg6hYDkKjJS9TtoWpGD+/4uLwabphbFICLCdMl+BFebxIpGb+ADchCKgX0p21iKgDKHX
	 AeBQ2VCk0BlTZ/O9oPPIpUOnH7y7zaH4rbBKQP8AncaMSj0E43VKXRIQXenn6b95PCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GBFVfm0d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4040B606A322;
	Fri,  4 Dec 2026 11:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GBFVfm0d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DE5F1F000C2;
	Fri,  4 Dec 2026 11:13:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382789;
	bh=G6a7xY455BrUUH6wdxgd4aBitR9pv2UWVOAckPupufA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GBFVfm0d5Zr5lAiCrrt7xvvbNuLZYwaPoV+7lATU0czV0+RLjbeFM3rKzkZDFV6Ub
	 S9H+HXpTBhSYM3Se26alGDUDxpT/A4sfvzfLXWfC4Q3aVGJw8hU8h+aBEyohW7lFr7
	 4KUqkIvZ4swVRDUC7yDTnoKdds4R+IKTkU4KvQTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 601/703] ax25: leave the busy state when the application reads
Date: Fri,  4 Dec 2026 19:08:20 +0900
Message-ID: <20261204100643.769606089@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

When the receive buffer of a connected socket is full, the frame is
not taken, AX25_COND_OWN_RX_BUSY is set and the peer gets RNR. Only the
heartbeat clears it again, up to five seconds after the application
has read its data. Until then every I frame is answered with RNR and
the peer waits, so with a slow reader the flow stops and starts in
steps of up to five seconds.

Add ax25_check_rx_busy(), which leaves the busy state once the buffer
is half empty and sends RR at once, as the heartbeat does. A DAMA slave
only clears the condition and answers the master's next poll, as
ax25_ds_heartbeat_expiry() does. Call it from the standard heartbeat
instead of its own copy of the code, and from ax25_recvmsg() after a
frame of a SOCK_SEQPACKET socket is consumed.

Tested on two QEMU guests (6.12.94, KASAN, lockdep) linked by KISS: A
writes twelve messages of 200 bytes on a connected socket, B has a
minimal receive buffer and starts reading after 20 s.

  before: B reads messages 1-3 at 20.0 s, messages 4-12 at 23.5 s
  after:  B reads messages 1-12 between 20.0 s and 20.1 s

No KASAN, lockdep or WARN report.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 321859eeb03bd6d5e2a7c298b974ec6e93370435)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/ax25.h        |  1 +
 net/ax25/af_ax25.c        |  9 +++++++++
 net/ax25/ax25_std_timer.c | 11 +----------
 net/ax25/ax25_subr.c      | 27 +++++++++++++++++++++++++++
 4 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/include/net/ax25.h b/include/net/ax25.h
index e3c10a9395944..59d2dd2b77431 100644
--- a/include/net/ax25.h
+++ b/include/net/ax25.h
@@ -452,6 +452,7 @@ void ax25_requeue_frames(ax25_cb *);
 int ax25_validate_nr(ax25_cb *, unsigned short);
 int ax25_decode(ax25_cb *, struct sk_buff *, int *, int *, int *);
 void ax25_send_control(ax25_cb *, int, int, int);
+void ax25_check_rx_busy(ax25_cb *ax25);
 void ax25_return_dm(struct net_device *, ax25_address *, ax25_address *,
 		    ax25_digi *);
 void ax25_calculate_t1(ax25_cb *);
diff --git a/net/ax25/af_ax25.c b/net/ax25/af_ax25.c
index d0ac09cc46e74..7db0e2d3058a9 100644
--- a/net/ax25/af_ax25.c
+++ b/net/ax25/af_ax25.c
@@ -1874,6 +1874,15 @@ static int ax25_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 	skb_free_datagram(sk, skb);
 	err = copied;
 
+	/* Room was made: leave the busy state now if we can */
+	if (sk->sk_type == SOCK_SEQPACKET) {
+		local_bh_disable();
+		bh_lock_sock(sk);
+		ax25_check_rx_busy(sk_to_ax25(sk));
+		bh_unlock_sock(sk);
+		local_bh_enable();
+	}
+
 out:
 	release_sock(sk);
 
diff --git a/net/ax25/ax25_std_timer.c b/net/ax25/ax25_std_timer.c
index 05ff1032748f6..be5720b469d8d 100644
--- a/net/ax25/ax25_std_timer.c
+++ b/net/ax25/ax25_std_timer.c
@@ -58,16 +58,7 @@ void ax25_std_heartbeat_expiry(ax25_cb *ax25)
 		/*
 		 * Check the state of the receive buffer.
 		 */
-		if (sk != NULL) {
-			if (atomic_read(&sk->sk_rmem_alloc) <
-			    (sk->sk_rcvbuf >> 1) &&
-			    (ax25->condition & AX25_COND_OWN_RX_BUSY)) {
-				ax25->condition &= ~AX25_COND_OWN_RX_BUSY;
-				ax25->condition &= ~AX25_COND_ACK_PENDING;
-				ax25_send_control(ax25, AX25_RR, AX25_POLLOFF, AX25_RESPONSE);
-				break;
-			}
-		}
+		ax25_check_rx_busy(ax25);
 	}
 
 	if (sk)
diff --git a/net/ax25/ax25_subr.c b/net/ax25/ax25_subr.c
index a1e33092e6d88..35bf50d0c3d65 100644
--- a/net/ax25/ax25_subr.c
+++ b/net/ax25/ax25_subr.c
@@ -212,6 +212,33 @@ void ax25_send_control(ax25_cb *ax25, int frametype, int poll_bit, int type)
  *
  *	Note: src here is the sender, thus it's the target of the DM
  */
+/*
+ *	Leave the busy state as soon as the application has made room in
+ *	the receive buffer, instead of waiting for the next heartbeat.
+ *	A DAMA slave does not send on its own: the master's next poll is
+ *	answered with RR. Called with the socket spinlock held.
+ */
+void ax25_check_rx_busy(ax25_cb *ax25)
+{
+	struct sock *sk = ax25->sk;
+
+	if (!sk || !ax25->ax25_dev ||
+	    !(ax25->condition & AX25_COND_OWN_RX_BUSY) ||
+	    (ax25->state != AX25_STATE_3 && ax25->state != AX25_STATE_4) ||
+	    atomic_read(&sk->sk_rmem_alloc) >= (sk->sk_rcvbuf >> 1))
+		return;
+
+	ax25->condition &= ~AX25_COND_OWN_RX_BUSY;
+	ax25->condition &= ~AX25_COND_ACK_PENDING;
+
+#ifdef CONFIG_AX25_DAMA_SLAVE
+	if (ax25->ax25_dev->values[AX25_VALUES_PROTOCOL] == AX25_PROTO_DAMA_SLAVE &&
+	    ax25->ax25_dev->dama.slave)
+		return;
+#endif
+	ax25_send_control(ax25, AX25_RR, AX25_POLLOFF, AX25_RESPONSE);
+}
+
 void ax25_return_dm(struct net_device *dev, ax25_address *src, ax25_address *dest, ax25_digi *digi)
 {
 	struct sk_buff *skb;
-- 
2.53.0



