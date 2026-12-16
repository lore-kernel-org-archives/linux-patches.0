Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440588;
	b=PZ7o8NETpBwcE7lIcrL0xGAA07M87noZWvxSrODkZ6Fh8kamr4cAVtZUXEmC0DUmOypo
	 uQoCDHPXMhf2eEMqSfAClEHHhLolk1lWhpPI/05tsO+fv6bojscmkSToXSIdu5AEcZPzx
	 mUMR9WxoeLKSqa4tmuDNN4uiWzyVwE7F7fZVPMGQryGCXx7poqmT24obT/xbsVtOWCpcl
	 48Jixtgy5zuOsM5aKZo0n9MtG3izrb7y1BBwAHr2FBdZOgeu60MSe0bYkc63WwnZF/Gn/
	 qF33+G1yUbmW7Si4Q/B8YI5ux6UIDjqMpki4otwhPeQKN8m5c9m7tAIIoh/pDOxuiRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8TWpHx0HRIaTHpiAWYVcKiazvHtrMYXknI/fRUd19hg=;
	b=R7flAB7hMG/VVz4U4BNVdpHlkxgv8VSdAB0SpPeYLAbFPVkjedsaffi1AvlZmcx0CgO+
	 Hu02lFhAviQGugx2UOonWYgF9XBnQSDKQ1L0GuRj7FYRKPZlYRNKEf2AlNoUpbODIliiQ
	 +t9N/OMtaq8TDFOo5uGafXwpNzQZnsPWm9/ebanADInx6iMINSVFwzRoYVp8bkxBjoKlp
	 1XwEjM2NgJJ7ZQTlUi7cRTnAJ9UIYbREd3urEE0v+yO3BXLS5pNn79LrotAay73dnpUSS
	 ADX6MLIDs/vT0lGzrEJ7j3uXJ3GQ0wVt+5j8y+Oy25qhEYSKo63/B4rHlJNUeE+f1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GbLbXoty;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4D4606A31D;
	Wed, 16 Dec 2026 17:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GbLbXoty
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DBD31F00936;
	Wed, 16 Dec 2026 17:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440588;
	bh=8TWpHx0HRIaTHpiAWYVcKiazvHtrMYXknI/fRUd19hg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GbLbXotyKg+yKzLTmDD8qMg3rpI0QeQaXHWyihmaPn/x+Ic802+U+7nUbMERU5bxL
	 On4BSjIapk4/WuDQIPFvCHHg4HQJHl+GQkwMfEhQTwLTMn97IISc384jqsJdsDGteT
	 62o2cKLogvVvlXDaIEGHQ6N18g6b9CZUQlaVwt7w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 122/747] tcp: Dont bypass GTSM check for reqsk in tcp_v[46]_rcv().
Date: Wed, 16 Dec 2026 15:43:12 +0100
Message-ID: <20261216145308.951958148@linuxfoundation.org>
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
index 2628c3d5162cf..3c11586567407 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2244,12 +2244,18 @@ int tcp_v4_rcv(struct sk_buff *skb)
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
 			sk_drops_add(sk, skb);
 			reqsk_put(req);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index c4626f3afe666..7caf2a3380725 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1783,12 +1783,17 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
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
 			sk_drops_add(sk, skb);
 			reqsk_put(req);
-- 
2.53.0



