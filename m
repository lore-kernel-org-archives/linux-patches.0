Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915066;
	b=jAPp87/Env/hW4UTsSZAIb5pok8AFNXaKcA8LT0Z3i4C35D5ROIPYLUuPQKv1KxS2vgv
	 1zwjo9/WI6WhSHvTyqAzt2gt/h6sxAIqrbsVzMMh0TbWeBMWx6PCBADR3wJB19A7hE9qN
	 3IRHc8A+vezAHEpYrqM2gasDJhS5dZw06QnxN8zZ1E3SjrWzSEOi+lq4U7qBmnm/962I7
	 E/vqjtFT5WgF50CG52uq4V4dF/V6Gli8TrDxuV/9cNGTIEt3UsZY3FwiG7teZyWQxjpT7
	 2jpyNhLUAncaYxKdpwJsn1hYjpfUBCkQIveN8b5FImrETkPMCSCH3LTcjpo5nYSkgyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fF7t6HtEdo5kZZzOWF+nyQcEZUmaA3v3oRSn0fQ4hps=;
	b=3lqWGLcTBRd6vhgFA95V2AS0ep2+yauZbmJGRjhqMkfwUbhK07bEFxp/ZNF3vN+QnuWf
	 CRZkYXPZ5IK9NUepPIw6GrM4SQqgXNaboQH9AUwdu2bEYfGAWsTXaTLk8oqSjrvLbsj/7
	 l/FRfXDOGA5e9hQOnjDPoLLy8XILVIApczDK4DPiIS43Zkmp9TtiwT2xKxVEFQrgj/GzA
	 3LUdnxJ3LoUFGF9mVQt2hpRWRpcmOvinZ9iY6Vpy4f8GwcEYjfg1sWoZ0baUT0+b4Bizw
	 4LDfk81r+QkVvZ2lCTCsMJUT7kY8SrYiFskMdaR0+iG/s0VkuQXkoUNFuWEq9lFWtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IOo9e/Ge";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26783606A31A;
	Thu, 10 Dec 2026 15:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOo9e/Ge
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751041F00A07;
	Thu, 10 Dec 2026 15:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915066;
	bh=fF7t6HtEdo5kZZzOWF+nyQcEZUmaA3v3oRSn0fQ4hps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOo9e/Ge/UEiiOyOaPoxGklgHW+9wiH9Y23kNNu8edWdaYh9KPfOxNKgf4tbeSagO
	 NTW5XqXaQeZ1pEtiar2HCvIZ894ztG38ocVs6K7AtmQg7X1D7+K/rOqgvwv7UJBxu9
	 SovOTFoHo5/iBN6BcW56Ro4qUTBkHXx1BWGGR/Aw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 491/592] ax25: let the application read data that arrived before DISC
Date: Thu, 10 Dec 2026 14:39:22 +0100
Message-ID: <20261210134044.709818781@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Bernard Pidoux <bernard.f6bvp@gmail.com>

ax25_recvmsg() returns -ENOTCONN as soon as a SOCK_SEQPACKET socket is
no longer connected, even when frames received before the link was
closed are still on the receive queue. A peer often sends its last
message and DISC right after it; an application that reads a moment
later gets -ENOTCONN and never sees that message.

Only return -ENOTCONN when nothing is left to read, or when the head
of the receive queue is a connection waiting for accept(): a listener
queues those there, each skb owned by the new socket, and recv() must
not take them. A socket can stop listening with such connections still
queued, through connect() or its device going down: ax25_connect()
now fails with -EINVAL on a listener, as for TCP, and while connections
are still queued, so that they never end up in front of data.

Tested on two QEMU guests (KASAN, lockdep) linked by KISS:

 - A connects to B, writes twelve messages of 200 bytes and closes the
   socket; B starts reading about 5 s after the connection has ended.
   before: B's first read returns -ENOTCONN, 0 of the 12 messages
   after:  B reads the messages that reached it before DISC (2 of 12
           here, close() on A throws the others away), then -ENOTCONN

 - B listens without accepting, A connects and sends one message, then
   B calls recv() on the listener: it fails with ENOTCONN, accept()
   returns the connection and B reads the message.

 - Same, but B first calls connect() on the listener.
   v2:    connect() goes ahead, recv() then takes the pending
          connection, which can no longer be accepted
   after: connect() fails with EINVAL, recv() with ENOTCONN, and
          accept() still returns the connection with its message

 - Same, but the device of B's listener goes down instead.
   v2:    recv() takes the pending connection
   after: recv() fails, and connect() fails with EINVAL while the
          connection is still queued

No KASAN, lockdep or WARN report.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit be200c68f16b3383940c96e27fc0aed88e747b8b)
[ v3: look at the skb at the head of the queue instead of the socket
  state, and refuse connect() on a listener or while connections are
  queued; this folds in the mod-orphan follow-ups 94d7db7143b1
  ("ax25: don't let recvmsg() take a pending connection off a
  listener") and "ax25: don't hand a former listener's pending
  connections to recvmsg()", pull request #111, not merged yet
  v2: keep returning -ENOTCONN on a listening socket ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ax25/af_ax25.c | 38 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 37 insertions(+), 1 deletion(-)

diff --git a/net/ax25/af_ax25.c b/net/ax25/af_ax25.c
index 6088baf162b15..50e82c966b823 100644
--- a/net/ax25/af_ax25.c
+++ b/net/ax25/af_ax25.c
@@ -1247,6 +1247,26 @@ static int ax25_bind(struct socket *sock, struct sockaddr *uaddr, int addr_len)
 /*
  *	FIXME: nonblock behaviour looks like it may have a bug.
  */
+/*
+ * A listener queues its pending connections on sk_receive_queue, at the
+ * head, each skb owned by the new socket; data for this socket is owned by
+ * it. A socket that stopped listening, through connect() or its device
+ * going down, may still hold pending connections there.
+ */
+static bool ax25_pending_connection(struct sock *sk)
+{
+	struct sk_buff *skb;
+	unsigned long flags;
+	bool pending;
+
+	spin_lock_irqsave(&sk->sk_receive_queue.lock, flags);
+	skb = skb_peek(&sk->sk_receive_queue);
+	pending = skb && skb->sk != sk;
+	spin_unlock_irqrestore(&sk->sk_receive_queue.lock, flags);
+
+	return pending;
+}
+
 static int __must_check ax25_connect(struct socket *sock,
 	struct sockaddr *uaddr, int addr_len, int flags)
 {
@@ -1302,6 +1322,15 @@ static int __must_check ax25_connect(struct socket *sock,
 		goto out_release;
 	}
 
+	/*
+	 * Not on a listener, nor while connections it took are still queued:
+	 * recvmsg() would then hand one of them to the caller as data.
+	 */
+	if (sk->sk_state == TCP_LISTEN || ax25_pending_connection(sk)) {
+		err = -EINVAL;
+		goto out_release;
+	}
+
 	/*
 	 * A connection that failed or ended through ax25_disconnect() left
 	 * the socket SOCK_DEAD and shut down for sending. The socket is still
@@ -1792,7 +1821,14 @@ static int ax25_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 	 * 	This works for seqpacket too. The receiver has ordered the
 	 *	queue for us! We do one quick check first though
 	 */
-	if (sk->sk_type == SOCK_SEQPACKET && sk->sk_state != TCP_ESTABLISHED) {
+	/*
+	 * Data that arrived before the link was closed can still be read:
+	 * the peer often sends its last message just before DISC. A listening
+	 * socket queues its pending connections there: never read those.
+	 */
+	if (sk->sk_type == SOCK_SEQPACKET && sk->sk_state != TCP_ESTABLISHED &&
+	    (skb_queue_empty(&sk->sk_receive_queue) ||
+	     ax25_pending_connection(sk))) {
 		err =  -ENOTCONN;
 		goto out;
 	}
-- 
2.53.0



