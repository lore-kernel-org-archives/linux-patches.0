Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433060;
	b=xFBuABvywZl2QrrYAo+GwaMfl+7UUCy4aPOAtZEp0dcpcIExwlyApFsq5+DLUZ9owqpR
	 MRgjEZ00E1/HKZC2dmBJSTPpThLTs1rhkihu/AXAheW8kU6cMRB9qz8xCKrVDErP+N9UL
	 Ux4B3cW30TDrKXd742k/J8ep8QZoaGmLA1R/A15bvtYGoi7P22Gr6a/Mr7SmR5diW5USc
	 Og31iSTHgd5HhGmMzRINFrFGyFUpy80SyUQaap6TzRyUDoP2Iz4+lzkdLDbqGHHj2LpeS
	 030exkV72UvwinKozv99biu5duUEHXHcwQcsf3cNrp/FZUpFzM6YpTD7PRGAbWF2YBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Tl/3Paf0QiS7IDOhP2mb47Gb0auwgYsqPTiL2b8mks=;
	b=zZ03JuQJkolsZk8AmPPWxUJVqnh6xX/4tYOhRXoJQZDWTAYAzwb96rMsL4NLBblx33aK
	 3twOUXMAmULsu2anjTwh4Duek+y7rhfbagM903rCcKV9cTfsLybNBok5Twg9baoaS6Pap
	 PjBXgJNGsn+NrVoFmgbjQHpYnCbSn6GGzAzlThdSY3NMuhsjUCsblvCjgPgfeNQ3bXM+Q
	 ctGK7AlSKPGt4ZifIw0kgFkLoqkKY715nlkTtHzZFxwsSuw5TcQlIAzrTV+IQpuqtXefR
	 KJtY6JEiaIhEKkAyaOcA41cikpVTl4Abqx0ycaSGDFxfG3et9OQFSsH2zna9r1quugg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BOG89UDN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FCF606A31D;
	Wed, 16 Dec 2026 14:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BOG89UDN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA511F01566;
	Wed, 16 Dec 2026 14:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433060;
	bh=9Tl/3Paf0QiS7IDOhP2mb47Gb0auwgYsqPTiL2b8mks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BOG89UDNB3lOlSPmPNgb4S6JMOQoJSRL/Cqw2jsLmrpxvXRXkr5np9axt/HhZoIgA
	 mXZWj3S565f7JXFZRSQ42H59D5dmF06Bol9wuhG6sIDTbKlQS5LNll4SQkTOzAsnvt
	 lF4UggMOnTq3TwABocCpClQ2Wpi5bgdrCJ0cLYks=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0069/1124] tcp: Dont bypass GTSM check for reqsk in tcp_v[46]_rcv().
Date: Wed, 16 Dec 2026 15:36:50 +0100
Message-ID: <20261216145344.380724889@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit d988860c93294ec9d4e71cc63a0c630ce9303547 ]

The cited commit added TCP_NEW_SYN_RECV handling just before
the GTSM check in tcp_v[46]_rcv().

Without this patch, we cannot see SYN+ACK in the script below
because the ACK with TTL 10 completes 3WHS.

  --ip_version=ipv4
   0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
  +0 setsockopt(3, SOL_IP, IP_MINTTL, [250], 4) = 0
  +0 bind(3, ..., ...) = 0
  +0 listen(3, 10) = 0
  +0 < (ttl 255) S 0:0(0) win 65535 <mss 1460,nop,nop,sackOK>
  +0 > S. 0:0(0) ack 1 <...>
  +0 < (ttl 10) . 1:1(0) ack 1 win 65535
  +1 > S. 0:0(0) ack 1 <...>

Let's restore GTSM check for reqsk in tcp_v[46]_rcv().

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261128080700.3828378-4-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 10 ++++++++--
 net/ipv6/tcp_ipv6.c |  9 +++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index be00863b84c9f..277b9af22a026 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2138,12 +2138,18 @@ int tcp_v4_rcv(struct sk_buff *skb)
 		struct sock *nsk;
 
 		sk = req->rsk_listener;
-		if (!xfrm4_policy_check(sk, XFRM_POLICY_IN, skb))
+
+		if (static_branch_unlikely(&ip4_min_ttl) &&
+		    iph->ttl < READ_ONCE(inet_sk(sk)->min_ttl)) {
+			__NET_INC_STATS(net, LINUX_MIB_TCPMINTTLDROP);
+			drop_reason = SKB_DROP_REASON_TCP_MINTTL;
+		} else if (!xfrm4_policy_check(sk, XFRM_POLICY_IN, skb)) {
 			drop_reason = SKB_DROP_REASON_XFRM_POLICY;
-		else
+		} else {
 			drop_reason = tcp_inbound_hash(sk, req, skb,
 						       &iph->saddr, &iph->daddr,
 						       AF_INET, dif, sdif);
+		}
 		if (unlikely(drop_reason)) {
 			sk_drops_skbadd(sk, skb);
 			reqsk_put(req);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 5c6af8b9d9881..034252d076b21 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1792,12 +1792,17 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 		struct sock *nsk;
 
 		sk = req->rsk_listener;
-		if (!xfrm6_policy_check(sk, XFRM_POLICY_IN, skb))
+		if (static_branch_unlikely(&ip6_min_hopcount) &&
+		    hdr->hop_limit < READ_ONCE(tcp_inet6_sk(sk)->min_hopcount)) {
+			__NET_INC_STATS(net, LINUX_MIB_TCPMINTTLDROP);
+			drop_reason = SKB_DROP_REASON_TCP_MINTTL;
+		} else if (!xfrm6_policy_check(sk, XFRM_POLICY_IN, skb)) {
 			drop_reason = SKB_DROP_REASON_XFRM_POLICY;
-		else
+		} else {
 			drop_reason = tcp_inbound_hash(sk, req, skb,
 						       &hdr->saddr, &hdr->daddr,
 						       AF_INET6, dif, sdif);
+		}
 		if (drop_reason) {
 			sk_drops_skbadd(sk, skb);
 			reqsk_put(req);
-- 
2.53.0



