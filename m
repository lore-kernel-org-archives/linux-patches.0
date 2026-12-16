Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440413;
	b=ho+dzpsP1rITNr1mI59uD7M7fk1FVYqoZvBt/ss0+KYQAGjxcijMmI+3hsqh2xzlw5vE
	 vwRT8kj7PTMZaYqay3+dCPAp7XVzWOrEU/Z/ylIXpW2d90u3GPbfx1OFUsrj2UrJGOTJ8
	 TmWvbGyE6DaFCA9DK5FEEwtfUo22aJWJjFVt+nUdu0Kne+138+JxQQCnXwoEKnJGkfhjn
	 hxMlw9sXi+/sJKYJvCA4SJb3Ai7iokA7ftO8OjJKZ5i0nHCjGRX1Pz0C5bmBn0u6kvpRj
	 Kv2px4Lry5YUVxvpi6K3neN9vhrpdTmY2DY6zEnryqr86nEqXNWKeWBNqlu1I1TTq/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vK7Vuhr/NZeqc33FbEuio1UrB5WCkfA98Na6NdnBoNw=;
	b=yzvbXfI1yEvdA7RShXnkAL6pZXIyA22ww9d0gx9zOI1N26zGmgWWvhX+Dn57EPrDCvva
	 2+qX6q2TmX03Ch7Fx5ZdOf88Q8Ym516oLKTuo/99HhQPlDKtplfdHeE8SgPAoOpW0qxST
	 mn3QVCVZQIY+lNJNmFHsduvrbWPTkuW2yV1FOaxibmJkuWkNoaBtjKJO4vXm+/d+bXDow
	 vwp8hsf0+YnZu5AbIpk0JZTYufAeH1jeiXUfjAHZyrNr6O016XmVeZaWmjbg3ukBjH0XA
	 SIw6ABOwf00NORNmi82NvptlO40JZUk+Du3f011wwkKUO/fy6ZwzYUjQBwQQBRmpalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lIpSTxaa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB24606A324;
	Wed, 16 Dec 2026 17:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lIpSTxaa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79FE91F01568;
	Wed, 16 Dec 2026 17:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440413;
	bh=vK7Vuhr/NZeqc33FbEuio1UrB5WCkfA98Na6NdnBoNw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lIpSTxaa4PQS2692+AnRfZXrTljJnj6AbA9fjLI3NPLJtjujiO58rB+38gyq/Yp3Y
	 2imFf+T0Z7fNU7zcsiX6LiCKFSNKcYxsc+Wq3ko1mJ2S3OO1aoHJz6VsL3l+zL4MiE
	 kBnwXYiFVrO1JkSMhBkdtghIFL4BWLc5TSRoPsD8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 020/747] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Wed, 16 Dec 2026 15:41:30 +0100
Message-ID: <20261216145306.091526707@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit d5c539155431cfb93d3ea8080649ea093102a490 ]

Only called once from inet_csk_listen_start(), it can be static.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 90fecf474972 ("tcp: drain the queues of a listen() that fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/request_sock.h      |  2 --
 net/core/request_sock.c         | 24 ------------------------
 net/ipv4/inet_connection_sock.c |  9 +++++++++
 3 files changed, 9 insertions(+), 26 deletions(-)

diff --git a/include/net/request_sock.h b/include/net/request_sock.h
index ccdbce49f8897..ad0d6663264a3 100644
--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -195,8 +195,6 @@ struct request_sock_queue {
 					     */
 };
 
-void reqsk_queue_alloc(struct request_sock_queue *queue);
-
 void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
 			   bool reset);
 
diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 63de5c635842b..9832f4490d2b6 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -16,30 +16,6 @@
 
 #include <net/request_sock.h>
 
-/*
- * Maximum number of SYN_RECV sockets in queue per LISTEN socket.
- * One SYN_RECV socket costs about 80bytes on a 32bit machine.
- * It would be better to replace it with a global counter for all sockets
- * but then some measure against one socket starving all other sockets
- * would be needed.
- *
- * The minimum value of it is 128. Experiments with real servers show that
- * it is absolutely not enough even at 100conn/sec. 256 cures most
- * of problems.
- * This value is adjusted to 128 for low memory machines,
- * and it will increase in proportion to the memory of machine.
- * Note : Dont forget somaxconn that may limit backlog too.
- */
-
-void reqsk_queue_alloc(struct request_sock_queue *queue)
-{
-	queue->fastopenq.rskq_rst_head = NULL;
-	queue->fastopenq.rskq_rst_tail = NULL;
-	queue->fastopenq.qlen = 0;
-
-	queue->rskq_accept_head = NULL;
-}
-
 /*
  * This function is called to set a Fast Open socket's "fastopen_rsk" field
  * to NULL when a TFO socket no longer needs to access the request_sock.
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 2ed58a9b8a8ba..6c95b49a0abfa 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1399,6 +1399,15 @@ static int inet_ulp_can_listen(const struct sock *sk)
 	return 0;
 }
 
+static void reqsk_queue_alloc(struct request_sock_queue *queue)
+{
+	queue->fastopenq.rskq_rst_head = NULL;
+	queue->fastopenq.rskq_rst_tail = NULL;
+	queue->fastopenq.qlen = 0;
+
+	queue->rskq_accept_head = NULL;
+}
+
 int inet_csk_listen_start(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
-- 
2.53.0



