Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436879;
	b=DhthMyk6aPiw01yJSsl3z4gYJ/hUAtvv/RrV3nNJRi0Rmn4qqO59IvwO6PLofkz5V8WI
	 oON9REPRCpLghOmurqRAMiX6Zkmso7Po8Egh61NXJ0rqxaWHjG4TAH1A3eAdyo03lVHhq
	 NLJwgry+zwuCaDcFZ+SrFuv9AREJZc6MjCzSbt1l0gczgDgtxWDl8bIVxtTR8TgRAKl9y
	 UJNpmDjkBueF+qhd6uLP2LwSegH90nDANmmc8kgoU+a6ZfRs1DIadnJR1B/yWcm11TkoR
	 YVwntJWYkITqPg3H7tQM4UuRBOLyzTqalut5AmkrpLsrS/otoL63mvNzepPWPCOFGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xw87+CRHOgXK+9gsA8cDlo4gzZvWcfG4uCHd094kmjU=;
	b=uPnKLEbyxIrxWOQOAC3voFN6FQzTYPGOb1x8D/aIJ+279stNmalf/DC0z+0eq/B6otgq
	 SRs0HzBFEICW8N7Ld2w1P50RfGRKXmnxl08JVgJnYa5N4SAxs9k9Wqs2nHUUxg0+F3orF
	 gPz5rCvpXQWcQuCaYktfwf2Cr0KGiEifMtGWD9yk0z/FTAQh818SNW5FbP2c/6Cu7gcUM
	 D4r+l6zHWrLrttrWJU9YitedIjZGiR6HQbgtW1KdtQPgeZwdjCxJBUP9Sspx4XtYiaCrw
	 +o7YwN9iaBpP4cPZAvINmBfKcvomoQ6s/kSIE+Mn13Lc1WoVFgm6G9aoew4Oja/E/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G7JQ8pUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F274606A680;
	Wed, 16 Dec 2026 16:01:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G7JQ8pUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4391F00936;
	Wed, 16 Dec 2026 16:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436878;
	bh=xw87+CRHOgXK+9gsA8cDlo4gzZvWcfG4uCHd094kmjU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G7JQ8pUF/70Ho0QcpVpgc2rTndUti9+tut+x2aIQJtLOn+1uNOYbFVaN9lunlf9zk
	 933GUE2rpif2BhUhY/ZEdxOZyhJsQmmH7sR2Xm3d2N2gMuYHD3ul4aKrlL0hzr/WbJ
	 /FtQ3jYb039mTiKCEmzSslUMbN1EMoTdgXSKYxDM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 089/986] tcp: Dont use inner IP TTL for IP_MINTTL in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:39:08 +0100
Message-ID: <20261216145331.791164886@linuxfoundation.org>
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
index 1f748e068b366..d92107dd25ab9 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -551,7 +551,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	if (static_branch_unlikely(&ip4_min_ttl)) {
 		/* min_ttl can be changed concurrently from do_ip_setsockopt() */
-		if (unlikely(iph->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
+		if (unlikely(ip_hdr(skb)->ttl < READ_ONCE(inet_sk(sk)->min_ttl))) {
 			__NET_INC_STATS(net, LINUX_MIB_TCPMINTTLDROP);
 			goto out;
 		}
-- 
2.53.0



