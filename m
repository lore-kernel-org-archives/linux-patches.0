Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913425;
	b=i547jyLx1lf/7+GUOMNeWofW1dYPV0szrGQpdwR1ujPu2dccrV3pDklI3BNEjbraTxDz
	 ghRepRh0z5lcdYHannApD1hEJvVwWIujuHbyObEV+gyiAkPdCO7/qLa/FQd9m9KC/RzHm
	 gAgGVHwOWCUj4oz9lNThd0pITJT7YMsMZnM6dOPhlUA2lKcaLobOzmi8vLsfrz7yrD9qj
	 CH3+0zwDebppyYFKP+Aa32YtD/2LJZoI9pd6LAqzfPdf3U3L2JPa4jkCFcpLhK68LorkM
	 jK/4r0iAypOvKVMnms99Y0O7fS0DH9O10ESzZu+K+JHJogLkAU/NA176b71LaN4BOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uG+nvwL/CFWfpwIsDezoKvypCa5i0u+vyKlCOAXqCp4=;
	b=zi44fZbgTn0y4K7ct7nNJfCm3kaGgYtH+58v4RLQ1VIJpfGC0Z+dPiifGENdFXK44fTn
	 A3u6qyPUuuzFRHN1aqvxU35DBbwxs43+L/jy+Ro42Wx5QZ+wZwCjppWaM9se+rnM4nQQW
	 pi8/JGdDH5PwsBUiy7GF3T6iKNXz9+1CEMd3yrT1Ut713SRcwF67ogX4RVggXqZ0h8lBw
	 rZgFhudGs4k9ltZhcTZ00BBKm6j1OEI/DDF46/lxkGz/QW+rXEJrPB3Fi7V/jcriNyyZf
	 2lb3/glWQgAIgoZgw6A69Xx7JLB9VYO0s2tC7cwv68zBRVCzgQ+UlzFzZhD28P2l7OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2WMPxIg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F035606A32D;
	Thu, 10 Dec 2026 14:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N2WMPxIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D3F1F00936;
	Thu, 10 Dec 2026 14:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913425;
	bh=uG+nvwL/CFWfpwIsDezoKvypCa5i0u+vyKlCOAXqCp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N2WMPxIgapJDFy/u4EN4wDt94KCYV6Cerd+JL/3uMhn8S0I+lmGvku2gSMFLN0h/r
	 OYvicC82d1eu5q1kip4aAff6GtcmcRdVwHVbCB0okG3gzuOsNbK8uCPNw3XgYoilaK
	 EqsZGk/aui2GtSixzx0f8ycWPuantY2aJqGbaBx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 493/588] inet: move reqsk_queue_alloc() to net/ipv4/inet_connection_sock.c
Date: Thu, 10 Dec 2026 14:39:25 +0100
Message-ID: <20261210134044.460929885@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit d5c539155431cfb93d3ea8080649ea093102a490 ]

Only called once from inet_csk_listen_start(), it can be static.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260204055147.1682705-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 90fecf474972 ("tcp: drain the queues of a listen() that fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/request_sock.h      |    2 --
 net/core/request_sock.c         |   24 ------------------------
 net/ipv4/inet_connection_sock.c |    9 +++++++++
 3 files changed, 9 insertions(+), 26 deletions(-)

--- a/include/net/request_sock.h
+++ b/include/net/request_sock.h
@@ -191,8 +191,6 @@ struct request_sock_queue {
 					     */
 };
 
-void reqsk_queue_alloc(struct request_sock_queue *queue);
-
 void reqsk_fastopen_remove(struct sock *sk, struct request_sock *req,
 			   bool reset);
 
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -17,30 +17,6 @@
 #include <net/request_sock.h>
 
 /*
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
-/*
  * This function is called to set a Fast Open socket's "fastopen_rsk" field
  * to NULL when a TFO socket no longer needs to access the request_sock.
  * This happens only after 3WHS has been either completed or aborted (e.g.,
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1375,6 +1375,15 @@ static int inet_ulp_can_listen(const str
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


