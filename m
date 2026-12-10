Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913288;
	b=J/JNcWU1EWylSL2xtOogTp1BrnU8gmUFy3jzr1AFHfzX45IQJWgqv0itCeTgkbx2Kujo
	 /Vf+0TiksVXv4KhrzRu2LK8GONUOLpqx0MMuBzZEs9+pzzGzWdwWh87n5im9hFEa8ePNk
	 oXjHA/PF7oT22aeDn8XQOxCTCAeJjV2nCU/m+m83fYzUG4sYWdiyxERJskXkle3IVKnMF
	 SNHe8wwf07c2OTCZ33LqgtX3zsQv2Lh4gg1Ot1Q6137W2fWbzIOXOF3oreMgsodn2d7aV
	 pdWUMC9Ig1/tYnryVgD4Ml7+btxHcJ8BbaVJoCCKkm3/GRFoy3ao0hAPvyCC9opLLmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uzM5SzkyegHgOxmiCcGdsfojHI3MEBcx6seDNhmstFk=;
	b=F5GiUMyX4Hk2Lbq7R8vC1/6G+HmIE3hvqv0WGaRgBdG6Z39geuekhWMd8QpW2fEnk3Ue
	 jtBgihqtIBbyEjsLAVgjFJ95RHVcFsusVV4cPUSR8STqLNSRYQQByls+ZII6Etq0TsUfc
	 gWjBQ8/xCZYpsCiq5oikeXMf5isVFQdwMs8WJNRdDuHf7aqfr2y0BRRFzLJNmzZafBghD
	 dGjrpjRHoC12f9DNhHG1xj6dGLPYIhWQLTUOH7Bkb3uKOrO0x2vkhop6Tp5kHU3uOJof7
	 BuM364MhQBbhiYR3tR+PWTDEMMyv/yyQj2/xy9otxQaIH0aOzqvMtxgsixm+Z79Xbqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oUbSv0sX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8711B606A32F;
	Thu, 10 Dec 2026 14:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oUbSv0sX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E401F00936;
	Thu, 10 Dec 2026 14:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913288;
	bh=uzM5SzkyegHgOxmiCcGdsfojHI3MEBcx6seDNhmstFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oUbSv0sXXNiucdjVO/vez3MEa9KEqSO04ew4cPO87e4GFn9aFLMmFdFP7jIXE9qQG
	 yQajnO38OI/aqhzbJL9Pyqqwg6Cojj2z0XMG5xopZmCM0DhBEGNyDGh7L3ivlj/psL
	 VVFXCALgUp53KPA/qHQ3BiRaRotKLunDcgPxf5to=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 444/588] ax25: let the application read data that arrived before DISC
Date: Thu, 10 Dec 2026 14:38:36 +0100
Message-ID: <20261210134043.215223733@linuxfoundation.org>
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
index 7db0e2d3058a9..f99a19020c0b1 100644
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



