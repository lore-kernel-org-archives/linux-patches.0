Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440582;
	b=ywsPNqgOvlj8Q+YUR5cohNpQ1CA+LBSzfLESMTG4pCZxF3Is0VL78UcA37GKMiPI6yEu
	 EDK0RaSVPLM8sxGFvJquLri0QZ0OA/RwE2SbHm7pc0yZbiylLA7eQKjMi34/lIetL2uH1
	 ihonTc4vjc8FPjnFwDQkI93lYGqfpv/vWyhpiWS8KwfIGwpEFeWp+OMAM25lIp0Dm4A68
	 t5sJjCTRzPtxO8XhjOvYW8hWeKsDEdggV+br3I8UZi06+HUQVV6+Qy22KOaA0rE6Q5Wb/
	 rilkWXZnb73A0LQ8YiIIuVvaZXfjd3YQ8BZ0RP4mpOf9J1/5D3ElFbC9hbnrtMiEOBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92rzpl97uXNsnAiGbWgzRmxPsYXBtrAbZF/Bsd/4Dgc=;
	b=n/nplZDkp+dKBWeWWW05vxr2Ouzn0isckY6mW/85fb53P9DODzwBDsW0b+8UvMpWkLsa
	 PLp9rIIAU5wzLAP5S4HBKDhdf158SJvAEjVOMPqcXmryBukZXna5LUIrEBp8xspp+8scj
	 vyCMYiUjWERt5LeC7KTPGVIL/jkhz1GsYzCLZk4O08mXXhqXSTL9AZZolYO9eVrgcQBiB
	 vkDGaH3XwFwGI6IAf4wgfvDgfR5VtZXN+I/T9L1cP0BY4CSWW91jf9eDiLTWuKKDbLVhr
	 D+Ij8yCoJcZ0bqn3qazK2FEHKYn1CpVglAOzy9lMLt6qoq+DDqWy01EylsglzsNFTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yqx0F2ZF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7527606A31D;
	Wed, 16 Dec 2026 17:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yqx0F2ZF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4156E1F00936;
	Wed, 16 Dec 2026 17:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440582;
	bh=92rzpl97uXNsnAiGbWgzRmxPsYXBtrAbZF/Bsd/4Dgc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yqx0F2ZF1BoMtt2CoUkvS85tmdYy8/g82LEU+CyT8rdlF3qyCDmRjlMzQxR7iVTQD
	 bjrDgxUvqe5pfPrvv4gHRhyZs27JssfySpR3bu1rK/PWvkpkKxBaOBXgUhfxK7l1Fo
	 R4ZsJRVoukwNDeYII06BqtRrAqWEjZtX8KofrDrM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 120/747] tcp: Dont use inner IP TTL for IP_MINTTL in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:43:10 +0100
Message-ID: <20261216145308.897369111@linuxfoundation.org>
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
index 8475e57b7f6d6..8a0a17a58571b 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -544,7 +544,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	if (static_branch_unlikely(&ip4_min_ttl)) {
 		/* min_ttl can be changed concurrently from do_ip_setsockopt() */
-		if (unlikely(iph->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
+		if (unlikely(ip_hdr(skb)->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
 			__NET_INC_STATS(net, LINUX_MIB_TCPMINTTLDROP);
 			goto out;
 		}
-- 
2.53.0



