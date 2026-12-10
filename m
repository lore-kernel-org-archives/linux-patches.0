Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917436;
	b=ft1n6xlXH7WEGdVNYJOjzVzFZ0aytFHaG1WCTY2umXcU46nBhq0XP+qg8bOuJQMdRDHT
	 4yq0ztqmhuXzHO6x+BBMG35rZQraxf0Xu0g3zLovW4O/e4wbt1NHjpPhBJnUjwwVAQ5Z0
	 PRp1Q68loQLkfXXB3/A6zLVpnGCZaw3IuQDAn8Ox0Fp/60vGIIuG22Tm+/6GQjrEdtDmS
	 Agb7gX2f0P6LaYWFj83DOx6mt8ivIkXsyOkHvDDC8gq8rSqeikif7cJr0n2y91i783kLT
	 bq5UtwQrJD7gRVycOzJDE5be/osd8dWVIxasLaSkf/a7iQjinnFswm0Snh4YbGWd9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqHVEXYJg9cmP/32Hp7yzTamqPrJJQnIG5O1EpW+pTo=;
	b=SFgVliHIJFd1dYXUjYFHEI62Yxthn3nieH4g2svlN5f6BGEEcU5kM9LLc7dq9wWCf+lG
	 rKzxap3NeTJ6u7Ng+qpneuU+PAi7MbdU0ekAGLViUrXcbrRU9a0g1gTaqES4bec5VAklO
	 2uU2WcYHM+4C3bYPTwq15JbAl1ZCXK5u5QZ88ecXeaAW9BbcmjrQ6h5yDVKeamKPp2GgK
	 Mr+2qpZFg5x+0Fn2t/sUvdLS3HDccBeOajlI/lBup8GUbFr/LsAPBihb1ndxzz0BgxzOK
	 o20BlJ1JdBVz9TkhSnHiHoMki8Y1RBGtVRJALaHnTfP/Q6WKkexUuJbyUuymVsSwYwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sCB/H4N7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B530606A31A;
	Thu, 10 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sCB/H4N7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D5141F0092B;
	Thu, 10 Dec 2026 15:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917436;
	bh=XqHVEXYJg9cmP/32Hp7yzTamqPrJJQnIG5O1EpW+pTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sCB/H4N74mO8O+Fo45Q5G45/ra34ipgNEn8pySDq+XdMFtOzNgMAvYq2Z4LIZGCn3
	 obPwRqQleuoHribh3vSklObvjY1EmYDVy95PEjuVwFJ8PFHNE4vExcPgo7yGoCwms5
	 umpWNkvOJjqux8+v6znN5MidpQJlIbEXIEpflgTw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 189/443] tcp: set TCP_SYNCNT locklessly
Date: Thu, 10 Dec 2026 14:36:32 +0100
Message-ID: <20261210134025.138073579@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit d44fd4a767b3755899f8ad1df3e8eca3961ba708 ]

icsk->icsk_syn_retries can safely be set without locking the socket.

We have to add READ_ONCE() annotations in tcp_fastopen_synack_timer()
and tcp_write_timeout().

Signed-off-by: Eric Dumazet <edumazet@google.com>
Signed-off-by: David S. Miller <davem@davemloft.net>
Stable-dep-of: a4a304f126da ("bpf: Use the checked TCP header length in the syncookie helpers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp.c       | 15 ++++++---------
 net/ipv4/tcp_timer.c |  9 ++++++---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 0a63700e98909..582b861cffe1f 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3453,9 +3453,7 @@ int tcp_sock_set_syncnt(struct sock *sk, int val)
 	if (val < 1 || val > MAX_TCP_SYNCNT)
 		return -EINVAL;
 
-	lock_sock(sk);
 	WRITE_ONCE(inet_csk(sk)->icsk_syn_retries, val);
-	release_sock(sk);
 	return 0;
 }
 EXPORT_SYMBOL(tcp_sock_set_syncnt);
@@ -3640,6 +3638,12 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 	if (copy_from_sockptr(&val, optval, sizeof(val)))
 		return -EFAULT;
 
+	/* Handle options that can be set without locking the socket. */
+	switch (optname) {
+	case TCP_SYNCNT:
+		return tcp_sock_set_syncnt(sk, val);
+	}
+
 	sockopt_lock_sock(sk);
 
 	switch (optname) {
@@ -3747,13 +3751,6 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 		else
 			WRITE_ONCE(tp->keepalive_probes, val);
 		break;
-	case TCP_SYNCNT:
-		if (val < 1 || val > MAX_TCP_SYNCNT)
-			err = -EINVAL;
-		else
-			WRITE_ONCE(icsk->icsk_syn_retries, val);
-		break;
-
 	case TCP_SAVE_SYN:
 		/* 0: disable, 1: enable, 2: start from ether_header */
 		if (val < 0 || val > 2)
diff --git a/net/ipv4/tcp_timer.c b/net/ipv4/tcp_timer.c
index d086026018d62..ea88bf645e38e 100644
--- a/net/ipv4/tcp_timer.c
+++ b/net/ipv4/tcp_timer.c
@@ -235,7 +235,8 @@ static int tcp_write_timeout(struct sock *sk)
 	if ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV)) {
 		if (icsk->icsk_retransmits)
 			__dst_negative_advice(sk);
-		retry_until = icsk->icsk_syn_retries ? :
+		/* Paired with WRITE_ONCE() in tcp_sock_set_syncnt() */
+		retry_until = READ_ONCE(icsk->icsk_syn_retries) ? :
 			READ_ONCE(net->ipv4.sysctl_tcp_syn_retries);
 		expired = icsk->icsk_retransmits >= retry_until;
 	} else {
@@ -412,8 +413,10 @@ static void tcp_fastopen_synack_timer(struct sock *sk, struct request_sock *req)
 
 	req->rsk_ops->syn_ack_timeout(req);
 
-	/* add one more retry for fastopen */
-	max_retries = icsk->icsk_syn_retries ? :
+	/* Add one more retry for fastopen.
+	 * Paired with WRITE_ONCE() in tcp_sock_set_syncnt()
+	 */
+	max_retries = READ_ONCE(icsk->icsk_syn_retries) ? :
 		READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_synack_retries) + 1;
 
 	if (req->num_timeout >= max_retries) {
-- 
2.53.0



