Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433054;
	b=CFf2LqIdPJtMWhe4qYQpRvqhyBTeCeusQnPlf14AA1NmtygFiMUW2dbcpYv7u1DUwTSZ
	 z41yTx3lvPyM+QdDXdwTD27X23+4ci12YZRwUq9HOfpOY6zOfoNSwilpKFW3FzXfrIEcV
	 p3He0Ac1wg60hbYxFofYvbGlj9Fj9YyLXidzNDO6MYoLj3bBSkc70u32XXQl7wxn/7UCx
	 6I4NGxVbMI8gRDeVjUSQSLXK+yM1wMFlsMZeO+zH2x3GCjiRcuFh7NKUbYJ/S5CZgSIU9
	 +n2Pa7Wdfz61G/APzYynQj6uIAMft/jE5/BMyo6SkeFtQ8lkEgIXPqr8Vw7m7DAEyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l4z9tjJmeJycyZN0aXsiXQoeq2+Aq8/cpuPbxtQGtUQ=;
	b=wCrVWWVor5hbNySp5zEb19xmUzCcDDUiB+TogKku06D72c0S/jJ2kpT2q9Iktq89PIoI
	 YLSYQ+CyIwatfijOTt5S+cBMk8CvFU1E17OVvjATW1D2madrsio+Uk7ByD+LS0sUWaFeQ
	 t5j52viFpvVJStz7Y5Mox03x0FD5wJy7LRNPQJW5YD/s/3HpL4UOPgWPxhOlqKHwzegB8
	 2VQDmikPs/uxsfcciGC8JkDQ3BP5jt9VUrOisl3i+5YYIqP+MiiJ5XH3d0W9rFnn9gd/6
	 Xk5xDUgWGYoZGUl1KhJ2A+ExqC33DAFDV6RRueFkfNKddpkXGFni5Rt8MPEVVxZL02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFn6V8Xe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B958D606A31D;
	Wed, 16 Dec 2026 14:57:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dFn6V8Xe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 184391F01562;
	Wed, 16 Dec 2026 14:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433054;
	bh=l4z9tjJmeJycyZN0aXsiXQoeq2+Aq8/cpuPbxtQGtUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dFn6V8Xewm6eVwT6jB3WdZPj+DrwhLRJzpSfntMmCF9GQqZRS3R7hxHfZJHu4yCd2
	 3xb9n7kF3oPu6TDSDgY3KMehZxzKeLAcLRHXGphDKUqC7gMCxKGI4O94KIIbsTWEZS
	 Mgu2nTAAbKjJGcmUra8Nw5Rx/9CCNNNaE3WUXipg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0067/1124] tcp: Dont use inner IP TTL for IP_MINTTL in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:36:48 +0100
Message-ID: <20261216145344.331377181@linuxfoundation.org>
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

[ Upstream commit 9fdd3fac63fb9ef94a4a0149a972efef792eb977 ]

RFC 5082 introduced Generalized TTL Security Mechanism (GTSM),
and IP_MINTTL and IPV6_MINHOPCOUNT follow that.

If an incoming IPv4 packet has TTL less than inet_sk(sk)->min_ttl
configured via IP_MINTTL, the packet is dropped.

However, tcp_v4_err() checks the TTL extracted from the ICMP
payload, not the one in the outer IP header.

The minimal repro is:

  --ip_version=ipv4
   0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
  +0 setsockopt(3, SOL_IP, 21, [250], 4) = 0
  +0 fcntl(3, F_SETFL, O_RDWR|O_NONBLOCK) = 0
  +0 connect(3, ..., ...) = -1 EINPROGRESS (Operation now in progress)
  +0 > S 0:0(0) <...>
  +0 < (ttl 10) icmp unreachable host_unreachable [0:0(0)]
  +0 %{assert tcpi_state == TCP_SYN_SENT}%

Let's check ip_hdr(skb)->ttl.

Now GTSM is applied to locally generated ICMP errors with the default
TTL 64, and an ICMP from intermediate routers with the initial TTL
will be dropped too, but this behaviour matches tcp_v6_err().

Note that tcp_v6_err() properly checks ipv6_hdr(skb)->hop_limit.

Fixes: 97e3ecd112ba ("TCP: check min TTL on received ICMP packets")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261128080700.3828378-2-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 7a04308ed464a..9c4eba46a2093 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -546,7 +546,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	if (static_branch_unlikely(&ip4_min_ttl)) {
 		/* min_ttl can be changed concurrently from do_ip_setsockopt() */
-		if (unlikely(iph->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
+		if (unlikely(ip_hdr(skb)->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
 			__NET_INC_STATS(net, LINUX_MIB_TCPMINTTLDROP);
 			goto out;
 		}
-- 
2.53.0



