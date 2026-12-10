Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913294;
	b=ErJrbVLKkVIBpkixzhdsOO2WGZk780s/SFPChmtqxnwAdL//6PnSRguqF/heWC/HFZ1b
	 0Zw27m2OjkxfOeeNBTcFLRGkRY84xLn63veI2ghsHhy9ZQyMDA9KVtkjVrl8llYUPpYVY
	 EXK+Npy9HlvBHV/0N0hnbXll66ltADJWh17/Tl/3qZS/d1aIs9tRCJVIkTyB9QZWPSv1d
	 Q+3EY0TjFWVhxjF7UmI5o+sl7MvTIe5qwhobV3Klr/GjYokUSVQSlUgs7PctrfDjk6wat
	 6nVAJyIiZ2WrZrjm32XgSWYKcIBJeZV/qwbo2hXNGN8G7oI8/TAcvE4Aaj5+oBHbBAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j6Z8mDjiWu2RSTX+aLZ3rav2pZgPxYzMwxUr0gveZAc=;
	b=YF4BIHa+0iaegtP5JYY4RMm7iiREm+xwWPNYwDw41uOlE80joyB9xUrxmioxPMcXC3oq
	 IPj2I073vu0G1A/h7S4wxplhrBdmA1eeaVLkHooAXwlRIsrufn026YwZvmbHWVNx8JA3+
	 L4J9j4fy3h3w3jpeWm6Qw7112nt7/iBoKGDMntGGG+EMDJS+SOKSIe7KQxvhxWHVxgTf3
	 8z4qELYFpZPtvhOWmQ5qbZP2+bnmh1okF4kxC31xUXhkJzGVJEbrFQFkF1TP3KJjLuk8+
	 Rc96439XEyokjUA6zgLWzshfCUipLU4V7E+b7z/SNq1AWBFYDcvhvan1pLXgtyCQi1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rww9Bd0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC22606A325;
	Thu, 10 Dec 2026 14:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rww9Bd0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76FE11F0092B;
	Thu, 10 Dec 2026 14:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913294;
	bh=j6Z8mDjiWu2RSTX+aLZ3rav2pZgPxYzMwxUr0gveZAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rww9Bd0rRe8ngp1hxDkx1zo1Y5eakAvjatq0RFtKI/qaZcLjAqbS+VBs+wkoTizbq
	 HxpWWyzq5GoxzmKtwiQQdVgWpNV6rgc02SKkY1wpl+c62sZBjxRF4mKwWBNBiIEw54
	 v8PnHVqzneMQn7+MY5niUus50l54/BGR+6JB4hYw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 446/588] rose: let the application read data that arrived before CLEAR
Date: Thu, 10 Dec 2026 14:38:38 +0100
Message-ID: <20261210134043.261869520@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

rose_recvmsg() returns -ENOTCONN as soon as the call is no longer in
the data transfer state, even when DATA packets received before the
call was cleared are still on the receive queue. A peer often sends its
last message and CLEAR REQUEST right after it; an application that
reads a moment later gets -ENOTCONN and never sees that message.

Only return -ENOTCONN when nothing is left to read, on a listener, or
when the head of the receive queue is a connection waiting for accept():
a listener queues those there, each skb owned by the new socket, and
recv() must not take them. rose_recvmsg() does not take lock_sock(), so
the listener test stays: without it, accept() could empty the queue
between the two queue tests, and recv() would sleep and take the next
Call Request. A socket can stop listening with such connections still
queued, through connect() or its device going down: rose_connect()
now fails with -EINVAL on a listener, as for TCP, and while connections
are still queued, so that they never end up in front of data.

Tested on two QEMU guests (KASAN, lockdep) linked by KISS:

 - A calls B, writes twelve messages of 200 bytes and closes the
   socket; B starts reading after the call was cleared.
   before: B's first read returns -ENOTCONN, 0 of the 12 messages
   after:  B reads the messages that reached it before CLEAR REQUEST
           (7 of 12 here, close() on A throws the others away), then
           -ENOTCONN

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

 - B listens; a thread of B calls a blocking recv() on the listener
   while B accepts A's first call, then A calls again. The test module
   sleeps 1.5 s between the two queue tests, to widen the race.
   v3:    recv() takes the second Call Request, which can no longer be
          accepted
   after: recv() fails with ENOTCONN, B accepts both calls and reads
          both messages

No KASAN, lockdep or WARN report.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 7f1e3eccafab041ebc14b0aada9458cfafd15f29)
[ v4: keep the TCP_LISTEN test in the recvmsg() guard, next to the
  test of the skb at the head of the queue (Sasha Levin)
  v3: look at the skb at the head of the queue instead of the socket
  state, and refuse connect() on a listener or while connections are
  queued; this folds in the mod-orphan follow-ups 03b0abf948b9
  ("rose: don't let recvmsg() take a pending connection off a
  listener") and "rose: don't hand a former listener's pending
  connections to recvmsg()", pull request #111, not merged yet
  v2: keep returning -ENOTCONN on a listening socket ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/af_rose.c | 42 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/net/rose/af_rose.c b/net/rose/af_rose.c
index ba28058b991b8..d79c07b376db1 100644
--- a/net/rose/af_rose.c
+++ b/net/rose/af_rose.c
@@ -872,6 +872,26 @@ static int rose_bind(struct socket *sock, struct sockaddr *uaddr, int addr_len)
 	return err;
 }
 
+/*
+ * A listener queues its pending connections on sk_receive_queue, at the
+ * head, each skb owned by the new socket; data for this socket is owned by
+ * it. A socket that stopped listening, through connect() or its device
+ * going down, may still hold pending connections there.
+ */
+static bool rose_pending_connection(struct sock *sk)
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
 static int rose_connect(struct socket *sock, struct sockaddr *uaddr, int addr_len, int flags)
 {
 	struct sock *sk = sock->sk;
@@ -922,6 +942,15 @@ static int rose_connect(struct socket *sock, struct sockaddr *uaddr, int addr_le
 		goto out_release;
 	}
 
+	/*
+	 * Not on a listener, nor while connections it took are still queued:
+	 * recvmsg() would then hand one of them to the caller as data.
+	 */
+	if (sk->sk_state == TCP_LISTEN || rose_pending_connection(sk)) {
+		err = -EINVAL;
+		goto out_release;
+	}
+
 	sk->sk_state   = TCP_CLOSE;
 	sock->state = SS_UNCONNECTED;
 
@@ -1445,7 +1474,18 @@ static int rose_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 	 * This works for seqpacket too. The receiver has ordered the queue for
 	 * us! We do one quick check first though
 	 */
-	if (sk->sk_state != TCP_ESTABLISHED)
+	/*
+	 * Data that arrived before the call was cleared can still be read:
+	 * the peer often sends its last message just before CLEAR REQUEST.
+	 * A listening socket queues its pending connections there: never
+	 * read those. Keep the TCP_LISTEN test: without lock_sock() a
+	 * listener whose queue is empty here could sleep below and take the
+	 * next Call Request.
+	 */
+	if (sk->sk_state != TCP_ESTABLISHED &&
+	    (sk->sk_state == TCP_LISTEN ||
+	     skb_queue_empty(&sk->sk_receive_queue) ||
+	     rose_pending_connection(sk)))
 		return -ENOTCONN;
 
 	/* Now we can treat all alike */
-- 
2.53.0



