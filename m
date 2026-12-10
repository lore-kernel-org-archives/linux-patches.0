Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913291;
	b=ckG3ewabtg7t0ie/aMHxA49AmN2lULRtSqp9Qc/8p+yNrE/CSLY/7+tO05B8un4Omg+M
	 uiwIjXeorZswGAjiVpfnfJ2uC3u9YyubYDVh3ipB9NNwRD0rNmrBH5mcAjVeYV4T+TT+4
	 d/0SZsoSGnc6g83Xct416VYecaf7o3pnwK5OYkisxLGEilqFW/k4a6qE6xrVLPib8yH7g
	 WHfCh95BChrpwhQlrVSawmQ+sTT74LmVOe5BOeaja2kVlZQH8VKQl7PM1PbnXsi1MKDHD
	 utRvRLgJE128qGN7amw7e4JEseXTELY7GDahw4D5tsrE4RzYTKGB6VQLSs9yaCWpvHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913291;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErAZpDhFLrqtq2Inq0lAZkpi5Yhi6TbwFnfgAligPSw=;
	b=dVRxTO3VMxU9ZeUYBb7n1NFGqj8GUrYUx+1e6uwwmYZTyvh2a91VA2gHQYLem4cKHdhY
	 a02DD4a/IkKtS7Z5MCASrbN7qKsNlhbUWJL5flCqk1YjRMsAlDUNQVa6LSGCMKLNFE9e9
	 tQZIhBb6TJcVeaQ59xkt+qPGEda7n4v4vFjJandEcXrCuqein2PD5UVzNa/ODw6/n4LUP
	 xQzM6nIeP+pvfWnOcfI1ebHV7GKE0ezsfDOEdFtG+O/YrQP1AXQdvghUPGr1H67WtOXtU
	 yTDHeJAt50FN+FHfcAom8uyw84CxZOd6WcJRg8zlsbQDC3PE+TcYq+GDVhLAt3rVW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sdg/8QUf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEA1606A31D;
	Thu, 10 Dec 2026 14:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sdg/8QUf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACD041F00A04;
	Thu, 10 Dec 2026 14:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913291;
	bh=ErAZpDhFLrqtq2Inq0lAZkpi5Yhi6TbwFnfgAligPSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sdg/8QUf4gYiRElkBSTju89sbczH3Mmy+j/0uHaPmw/zy7sTh6AOWjj5XRaFCkfGp
	 En3Flqxp0c61UXug0300v5n31Y6ttlvTL8FF2sgf1ZP05XIAieUCZH69HcSjdSybSt
	 +Co+omsE1Qzln/bG478s3CtMwdtHYY8Racm6OvhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 445/588] netrom: let the application read data that arrived before DISC
Date: Thu, 10 Dec 2026 14:38:37 +0100
Message-ID: <20261210134043.238921005@linuxfoundation.org>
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

nr_recvmsg() returns -ENOTCONN as soon as the socket is no longer
connected, even when INFO frames received before the circuit was
closed are still on the receive queue. A peer often sends its last
message and DISC REQUEST right after it; an application that reads a
moment later gets -ENOTCONN and never sees that message.

Only return -ENOTCONN when nothing is left to read, or when the head
of the receive queue is a connection waiting for accept(): a listener
queues those there, each skb owned by the new socket, and recv() must
not take them. A socket can stop listening with such connections still
queued, through connect() or its device going down: nr_connect()
now fails with -EINVAL on a listener, as for TCP, and while connections
are still queued, so that they never end up in front of data.

Tested on two QEMU guests (KASAN, lockdep) linked by KISS:

 - A opens a circuit to B, writes twelve messages of 200 bytes and
   closes the socket; B starts reading after the circuit has ended.
   before: B's first read returns -ENOTCONN, 0 of the 12 messages
   after:  B reads the messages that reached it before DISC REQUEST
           (4 of 12 here, close() on A throws the others away), then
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

No KASAN, lockdep or WARN report.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Assisted-by: Claude:claude-opus-5-5
(cherry picked from commit 2741d20a95be96424503f4d5975c72e696684bed)
[ v3: look at the skb at the head of the queue instead of the socket
  state, and refuse connect() on a listener or while connections are
  queued; this folds in the mod-orphan follow-ups a71ec7dc7672
  ("netrom: don't let recvmsg() take a pending connection off a
  listener") and "netrom: don't hand a former listener's pending
  connections to recvmsg()", pull request #111, not merged yet
  v2: keep returning -ENOTCONN on a listening socket ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netrom/af_netrom.c | 39 ++++++++++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/net/netrom/af_netrom.c b/net/netrom/af_netrom.c
index 0882c91bd9468..1f00b3848c950 100644
--- a/net/netrom/af_netrom.c
+++ b/net/netrom/af_netrom.c
@@ -651,6 +651,26 @@ static int nr_bind(struct socket *sock, struct sockaddr *uaddr, int addr_len)
 	return 0;
 }
 
+/*
+ * A listener queues its pending connections on sk_receive_queue, at the
+ * head, each skb owned by the new socket; data for this socket is owned by
+ * it. A socket that stopped listening, through connect() or its device
+ * going down, may still hold pending connections there.
+ */
+static bool nr_pending_connection(struct sock *sk)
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
 static int nr_connect(struct socket *sock, struct sockaddr *uaddr,
 	int addr_len, int flags)
 {
@@ -684,6 +704,15 @@ static int nr_connect(struct socket *sock, struct sockaddr *uaddr,
 		goto out_release;
 	}
 
+	/*
+	 * Not on a listener, nor while connections it took are still queued:
+	 * recvmsg() would then hand one of them to the caller as data.
+	 */
+	if (sk->sk_state == TCP_LISTEN || nr_pending_connection(sk)) {
+		err = -EINVAL;
+		goto out_release;
+	}
+
 	sk->sk_state   = TCP_CLOSE;
 	sock->state = SS_UNCONNECTED;
 
@@ -1208,7 +1237,15 @@ static int nr_recvmsg(struct socket *sock, struct msghdr *msg, size_t size,
 	 */
 
 	lock_sock(sk);
-	if (sk->sk_state != TCP_ESTABLISHED) {
+	/*
+	 * Data that arrived before the circuit was closed can still be read:
+	 * the peer often sends its last message just before DISC REQUEST.
+	 * A listening socket queues its pending connections there: never
+	 * read those.
+	 */
+	if (sk->sk_state != TCP_ESTABLISHED &&
+	    (skb_queue_empty(&sk->sk_receive_queue) ||
+	     nr_pending_connection(sk))) {
 		release_sock(sk);
 		return -ENOTCONN;
 	}
-- 
2.53.0



