Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442391;
	b=GISM6ICNRCXPEEpOKMVnaoQz3xKZwKdqux9vJ5uxQAODJ/r6RtE4Irk58irYqh/jubj/
	 jNfJdTmNh3VghIaCmi7xICXxhGyE5xyLBouq3vfXvsACDLt6KPNRTUuMN7cYQnP1tjoss
	 8IBxwzYANTDD0imt/+f80bTlq8ijGOsCfs46E1i/trA7JZIQVdKa1+yVa+DdWHkJSA54l
	 G8caBCTrhmjXkJQwy4uaQAwSSQNYx5DakPUnHBFr8YtK4y3SQ2h+GqYZZietyQbHlGcn+
	 FMR4hRR70dZAHFfM7d7TDDWg7Shk6TcM5RgUHtt70moygC0DJJhVGXEfikmRBTPfKPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOb+/XfAJWqipkUg9krDb5Oce4HExbo/vGlC7xPLMbU=;
	b=J/fORPNMy0aL69c8pKbqLnII9/1WMeMyKXHSLw7vg/N3Tfj42hdiOzMsESBVhnCKEk5Q
	 fpt6ffeiD5RLYRnCgW5RhLkXeRmFB0fvtsCVIDSzZC1cpck7aszgCtRSUaqa2PpaC+ZtX
	 Wemrb6oDcvU2yjVr/NTKOLgqZ392EXyfFAu1nOuF4UAgREuDYxwD2TZiqNwgBolHBATmH
	 iM3b6LDfrA+2nnXk5E97pTqKriNonnvRK3q5MIBzXZs5JKJVYgAU1cMQzFITBaCT1vpIl
	 H/5AnpalgCnpJPcWNDoLytLuFlYXagFf9RcKzCXp7e85GD6OZxTZ1W8Wu+nQXZw0r6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjGTKWN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3EB606A31D;
	Wed, 16 Dec 2026 17:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjGTKWN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701DC1F00936;
	Wed, 16 Dec 2026 17:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442391;
	bh=eOb+/XfAJWqipkUg9krDb5Oce4HExbo/vGlC7xPLMbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mjGTKWN0oR2pXHsD0K4KUqEfDZEg3Wlq75aYAOpcpdeoQO0VBHtMuUE+CZ+Ugcfoo
	 qdSkqRZVzCfQ0Ctch+K6sO/CxJNl5N9tq7q3J0P8Nlt3naza7H89tn48KSc405/7zb
	 KBAKTq98dJ8mPou3CUnFjeVFmUeXHXVcK5meivIc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 020/631] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Wed, 16 Dec 2026 15:43:16 +0100
Message-ID: <20261216145254.407957039@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 7ed76b942f4ce..105a5458df9f5 100644
--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -188,8 +188,6 @@ struct request_sock_queue {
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
index 554999680b878..d27e1a9981230 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1304,6 +1304,15 @@ static int inet_ulp_can_listen(const struct sock *sk)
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



