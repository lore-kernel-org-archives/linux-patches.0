Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433071;
	b=epFiffIBxIIokuOAvNieuHBRpRnW9LAf+WIcA7vA3F0hTH/TsbcaMIMJ5Fg4um7exu4f
	 aeu9vwOfr1wECKJd9QuVL1+O/8LMNZ4Z32QcpjHknT8IYPdpf8C6A437HUDeftd50aERZ
	 7KiodX5PkCZmh/SIr77nk5FT5EXMJGVAwiHzNPW3MpVeYeVeuFTq7coRJTGOF9zSycagi
	 sVZnj/dM84xLyLbhfpHhEdfGyVv0RPcBT4sMcmXSryE5moFy5y/03eiFdjbWrjc2vJLnr
	 rbTMeNuXdVT2ZHk3OX63hNIVR7Glp4+q4bQPO1ak0CmK8t3fYvkurEkBkOKKBlQQNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3j7CpbJ7yV1GCLf9snqkXRHnXSSx3cHl2CAtshL58JU=;
	b=TpNrgKBVO79GQ8LduRUreV5Jpn8hzKMgjJ+SCl2XGFqfuI3GciQ45xoABXXD1hDSoHAC
	 1w+PNZxMFHzpEcJ5kGQlqHzEUPgelg7oeoxTbYuOqFEi5tNtEswi1eubp2AfEaD0zRlzw
	 eEYybvBQA6li0zWM8jRj+sReRG5xiee5KlQede/B4EIBVWO4KBWs0VtCc9uAyRN/D7Gr5
	 ZgDehAHmJ6kG7CSzYtXh0imkBOl/gLfkUoaGK+AA3uVm5u2eHx1kkA9VN32i9LgjjgO59
	 8QDVvw5KqB908eEuW+i+20q2PRctxvYVjCPmkLJwUPsjKKUiRamz70dRnmVHjLpCCUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHbTjX5h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6A0606A32D;
	Wed, 16 Dec 2026 14:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RHbTjX5h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92BC01F01566;
	Wed, 16 Dec 2026 14:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433071;
	bh=3j7CpbJ7yV1GCLf9snqkXRHnXSSx3cHl2CAtshL58JU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHbTjX5hsioZL9uGRnjwTYE5/DMZ3Ecztw3g5FdpJ0nYmM4TY64iCowPGLCZdbXL9
	 WYiisDyyk5oR7Fc3QSS5W+uX90pY1LHNT/13Ds3IwBu3ruOCynW51+Eih8zDUENR/c
	 KXSShJBekqc2E0fAeuolS1d6yXXmYXaTc4XKzi4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0072/1124] tcp: Pass inet_sdif() to __inet_lookup_established() in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:36:53 +0100
Message-ID: <20261216145344.456431512@linuxfoundation.org>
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
index c52d4d598678e..8cb8be1293a77 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -504,7 +504,8 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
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



