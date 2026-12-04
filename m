Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387903;
	b=ySOfwKf4pAriWW++7mWaPO5q1DJujVkLNWnGHuxvBmJ7HhItN2JAWmAbgYOXsZWBW8+A
	 Xr8zfTGDKX1djKtyA7gyd5xQPpMzVuTJ+/HVQIvn2tYNCp1pmEaiYjI6OIIPu1oO1omGe
	 5uGwesfjOyNGBcLJkxi2Fviq6NUCTcfuKzjs1R6pFg+w1aHv2v4XfYOTyXxOdRE+kiHEX
	 /EuxqJUOoj7fHwR92gLnhZBpat0+pJymopRX2xHCrrsTIJSu/jJCmg0quueGnr067jXaH
	 AE+4P9BeiOzjeFvh5/oLiiBmJbV+L1fyQhWeMFNqAFLXl6nBp23sCeTy5fRrIX76bkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Qc22yVdfWapXt7FsX/f+Sn1j7j4cC6bJoBs3YvrNoU4=;
	b=EQ4o16x6xREZnilSVHybD1ks/s09Aw7fJR8xyjbtzg5DZa1TBUcb0FLWzy534F329vpu
	 P3pHCefFG4NuLeyd2kNXMAC/IZlDEP2UuLKsLdJFZTwjGb1pvdw6GBp7Rj6bZnlathwRk
	 VGTx4hqQHQas4NyZzEOctaTNrATfr1BnmAvv6fCMuc43Ol8ffyNmSmZ0lBVnm3wIqEpph
	 FMr6jD323LinL5c5eF58lkxpTRZPH+pLsxxLw3M/0ouNdjdwHCI36mJCBkfl7uxD+8vFC
	 ujJXRaDanosiSlFIapRRAIyPQhAB35sq7PJoorYL/ya1n4PA0K4trw/XO57Ogj2fECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XHL4oA+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15B5606A32D;
	Fri,  4 Dec 2026 12:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XHL4oA+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66BC51F000CE;
	Fri,  4 Dec 2026 12:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387902;
	bh=Qc22yVdfWapXt7FsX/f+Sn1j7j4cC6bJoBs3YvrNoU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XHL4oA+8cfcL0Pcsm/R7IbaQrGOJyiQ5ShOFeN+WA2QcwP8ROOtvEuv/Pt4CKAOg5
	 D11kSGDMidlU/h1e0KpA9V6UkV53E1xgJ124Xh9RVAR3SDab5ykS3DAIdUsj+KbVQe
	 fHDxm37W4uXMPIxYFne/JB/nRXqol98RCz2xlti4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0403/1059] tcp: use the echoed source route in cookie_v4_check()
Date: Fri,  4 Dec 2026 18:58:54 +0900
Message-ID: <20261204100654.775259990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 54d574d4afd9de820c8a017665c8095f0f5fdbaa ]

When the ACK carries a source route option, cookie_v4_check() routes
the new socket to opt->faddr, where opt points to the options of the
received packet.

ip_options_compile() only fills faddr for options given by
setsockopt() (when called without an skb), so on receive faddr is 0
and the lookup is done for daddr 0, which gives a local route.

Use the options echoed by tcp_v4_save_options() instead, as
inet_csk_route_req() and inet_csk_route_child_sock() do with
ireq->ireq_opt. Read them after security_inet_conn_request(),
since CIPSO can replace ireq->ireq_opt there.

The route now goes to the first hop of the source route, so also
refuse a strict source route through a gateway, as
inet_csk_route_req() does.

Found by sashiko while reviewing the sk_mc_loop() fix.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261012101029.927296-3-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced the received packet's IP options with the echoed request options and adapted context to older code: RT_CONN_FLAGS, sk->sk_uid, and reqsk_free()/goto out error paths instead of SKB_DR_SET/out_free. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/syncookies.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/syncookies.c b/net/ipv4/syncookies.c
index 0b6e0a9569cb4..0497a2d4a2d75 100644
--- a/net/ipv4/syncookies.c
+++ b/net/ipv4/syncookies.c
@@ -320,13 +320,13 @@ EXPORT_SYMBOL_GPL(cookie_tcp_reqsk_alloc);
  */
 struct sock *cookie_v4_check(struct sock *sk, struct sk_buff *skb)
 {
-	struct ip_options *opt = &TCP_SKB_CB(skb)->header.h4.opt;
 	struct tcp_options_received tcp_opt;
 	struct inet_request_sock *ireq;
 	struct tcp_request_sock *treq;
 	struct tcp_sock *tp = tcp_sk(sk);
 	const struct tcphdr *th = tcp_hdr(skb);
 	__u32 cookie = ntohl(th->ack_seq) - 1;
+	struct ip_options_rcu *opt;
 	struct sock *ret = sk;
 	struct request_sock *req;
 	int full_space, mss;
@@ -408,6 +408,8 @@ struct sock *cookie_v4_check(struct sock *sk, struct sk_buff *skb)
 		reqsk_free(req);
 		goto out;
 	}
+	/* Load ireq->ireq_opt after the LSM hook, which can replace it. */
+	opt = rcu_dereference_protected(ireq->ireq_opt, true);
 
 	req->num_retrans = 0;
 
@@ -420,7 +422,7 @@ struct sock *cookie_v4_check(struct sock *sk, struct sk_buff *skb)
 	flowi4_init_output(&fl4, ireq->ir_iif, ireq->ir_mark,
 			   RT_CONN_FLAGS(sk), RT_SCOPE_UNIVERSE, IPPROTO_TCP,
 			   inet_sk_flowi_flags(sk),
-			   opt->srr ? opt->faddr : ireq->ir_rmt_addr,
+			   (opt && opt->opt.srr) ? opt->opt.faddr : ireq->ir_rmt_addr,
 			   ireq->ir_loc_addr, th->source, th->dest, sk->sk_uid);
 	security_req_classify_flow(req, flowi4_to_flowi_common(&fl4));
 	rt = ip_route_output_key(sock_net(sk), &fl4);
@@ -428,6 +430,12 @@ struct sock *cookie_v4_check(struct sock *sk, struct sk_buff *skb)
 		reqsk_free(req);
 		goto out;
 	}
+	/* Same check as in inet_csk_route_req(). */
+	if (opt && opt->opt.is_strictroute && rt->rt_uses_gateway) {
+		ip_rt_put(rt);
+		reqsk_free(req);
+		goto out;
+	}
 
 	/* Try to redo what tcp_v4_send_synack did. */
 	req->rsk_window_clamp = tp->window_clamp ? :dst_metric(&rt->dst, RTAX_WINDOW);
-- 
2.53.0



