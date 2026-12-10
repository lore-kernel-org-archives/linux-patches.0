Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915069;
	b=Wf2PR45FOe794C3GeAdAYjKdztCxyaHgiIwC5f3fQc2HCcm0B8hQQVED0kAN0i4ffgOn
	 8RJFYAuJ79s7wLcvm1Q/mkxhKzbI3MEAG/OTSYo9jNuRkbPba13Nn6WcqZw5w24+kTkfK
	 fnMvRtNA4rYBy9gH9JkHhi7sc4OheYt9YXOTNCP+KL4MvNqj5l9GA3m5eT5IHPEeGAiRK
	 JkNfEs6GnA2B0bMAWoa6uTjXoYM81p6GIwPXMiSqXEZa9EaUp5GN1eiJsxqvuOCaZ0N0k
	 zIKPLobkOU2oyxfIm1qw15+5/LqTGfZgrB/3VSPPgFszwmSAHWWkdoT9XT1v9lINJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Arq8qiBlvv8fwyvxfvkcLa1/8N5p5clBrgZ5qQTMyY8=;
	b=U48POnqQ6D7EnWvSlGRKQ2A0u544rBewq8l28M7TAkHu6BDkLN7JJNMgeTH/k+g9UmSJ
	 +WyTq/5y1PVBg1RPN+uSo9XmyYWRCXdfmry3szsBLnpcT9GhS1tn4LjnDWIgGQZIbV/B1
	 vkeN1Svqmq0PuXkbIP2PXKZcDfdDLAG4r+95Zwr9bJL5oA9PLxfkRHNrsXphlV56UWMQ1
	 nBnoDRbEych04dYjCCiVTnKl8102fZHPpl9XiCF84foeAeit4pWIV/iyp7dqdzDzhZ7KD
	 /4ldNQAM+ikWa1KJdAw8310B2vcBtWDWF7WQi3lUPKSNix3XgNq1UllDB9gAyvNJlOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZgYL87OU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25B0606A31A;
	Thu, 10 Dec 2026 15:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZgYL87OU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A771F0092B;
	Thu, 10 Dec 2026 15:04:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915068;
	bh=Arq8qiBlvv8fwyvxfvkcLa1/8N5p5clBrgZ5qQTMyY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZgYL87OUpw6jGzZ1Bb5RxqTLW/a2B368eWQK7xuERtKYfamBT6fKLBGs/hLyXr9c4
	 mDJoCA9F0BbjOGMsomtFN3vezwvrXNg9TlG00vMXBaF8EZHC7dhzHzGhIhZ0u5bbdB
	 3U+uEhAxISYODTIqaSLdpnu7nwaa4NgukwU7ZGXI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 492/592] netrom: let the application read data that arrived before DISC
Date: Thu, 10 Dec 2026 14:39:23 +0100
Message-ID: <20261210134044.734034247@linuxfoundation.org>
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
index 154367e6aad15..ac316d05b13d2 100644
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



