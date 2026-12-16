Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436892;
	b=Swzn0gGedsU2AH2zY9d/DNaVmvD0/eeYCyXt8g4XA/spElK57FbAnAGXNtFMTAWo2+v8
	 eq1xNjsE/DB1w8CgM6HlezH+wT0CRtcN4U7ANiTxQAkNcvLVGwtTI71rB6wwxTtFO3ZAg
	 xfFMexhKHQh1H3+PyYB5aj6uST5zwBoGtS0UXnGh0KqgwNRekK8FVafYW2NzMAgHA1a26
	 1KW1DrKMnlOMpMB+T9GbLIMuVdHlYVLTkI2eOBPEP5UjyiwA2NUqm5GOyY9wlJcQoeqBt
	 2KILWOr2g16cQHEGyZd5sKdOF4watF0Vsmor2AFuMReXc4KpBo0Ke/f8f5a60dwYr6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436892;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PQl0Nw8GQo0tzb7yWKParenttFpc8M+xfC/PYQuuX8o=;
	b=ZeF/1wFrzcn6wtOLxbiC1AQfSBVjDjkjNjL2sf86kd7+p0PiOhLK+2Y8UmgI+BoRjZSN
	 p7rrDtePBInNzL8Ff++D2Ib+uMlRs+JbuOlALd+qqocqm+zWNv15JkLD5fRLGhID7JyJu
	 jy/REybAHnfYCk0i2H9pj+4s+aEoQ0sEVFkl1ka+rkjmy53kHsf0SxONn1lllKXRmEiER
	 WK8zQNH4a7Xjf0VUHcAVmoQw9k/G26UCW11lGylPrgXooPAnu9P50g2snvyRjbOrz9AoZ
	 Ee0frBJPtdacsIAyjp54hV5mKrgwuaqZMNsjupQSZwcK+SXxUWmaegrU1IpYE1LiDIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A2dCaHzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E05606A321;
	Wed, 16 Dec 2026 16:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A2dCaHzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369AD1F00936;
	Wed, 16 Dec 2026 16:01:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436892;
	bh=PQl0Nw8GQo0tzb7yWKParenttFpc8M+xfC/PYQuuX8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A2dCaHzMSPPJdUrFhZHZ+DnMaAGKpqXujYaoBW5v760h9eWPxwpISCiQni3W1+sDr
	 0A3px8bSxBfGQ7eGWLd2dsqElPY8jbIR8LcAj6p/QNvrkPWkTx/9RLkAkMDer8YaC4
	 XSJCJnj3GlDiff2ftOzlcZNpg83pZrMgnFTsgum4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 094/986] tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:39:13 +0100
Message-ID: <20261216145331.901280072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 5e5ef708e7ca42fe96b3ed5d7a7eddbe54a14ed9 ]

tcp_v4_err() passes 0 sdif to __inet_lookup_established().

So, ICMP error coming from VRF can be leaked to a socket not
bound to the device.

For example, this test fails at the last assert because the
socket receives ICMP error:

  --ip_version=ipv4
   0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
  +0 connect(3, ..., ...) = -1 EINPROGRESS (Operation now in progress)
  +0 > S 0:0(0) <...>
  +0 `ip link add vrf0 type vrf table 10`
  +0 `ip link set vrf0 up`
  +0 `ip link set dev tun0 master vrf0`
  +0 `ip route add 192.0.2.0/24 dev tun0 table 10`
  +0 < icmp unreachable port_unreachable [0:0(0)]
  +0 %{ assert tcpi_state == TCP_SYN_SENT, tcpi_state }%

Let's pass inet_sdif() to __inet_lookup_established().

Fixes: 3fa6f616a7a4 ("net: ipv4: add second dif to inet socket lookups")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: David Ahern <dsahern@kernel.org>
Link: https://patch.msgid.link/20261128080700.3828378-8-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 15b646c487ee5..b90c80920f1fa 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -509,7 +509,8 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 	int err;
 
 	sk = __inet_lookup_established(net, iph->daddr, th->dest, iph->saddr,
-				       ntohs(th->source), inet_iif(skb), 0);
+				       ntohs(th->source), inet_iif(skb),
+				       inet_sdif(skb));
 	if (!sk) {
 		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
 		return -ENOENT;
-- 
2.53.0



