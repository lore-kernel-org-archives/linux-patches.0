Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444394;
	b=Ra+w+Anyab0z/cpEimSOzdI0im6BYbvAiA+RFVRmLbwoAaf28o4C1zJFz9MmBrcYRN3e
	 9ZkCCgTDC7RQ/phvwf00PHzrjvGaA2xtZsK6Y7Guum0qao4a56F5moPXuF4dvqgPHCW+B
	 Lixihg5MQzhaXFbLj1TrPKdTd7051pE59aufojN1O+V2K0eO8iqZH2Dj3LsHA6L1Ik5od
	 M8sZXvro3Wd3JlYyuGXs18vRzUMIbrZS7Q9TI4sfnUWGBmLQmagaif3UsYjxW6C7nFnND
	 Mm6zOcNcBgk+o+jWm3ZsI5XOOaIcnJBeNI4J4C8KJkAbf9w9A2uYCI2Afj6bG69j5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Ow/GFG+I+FHrjt4c4VvSd1qPHdeiqO+zMVhzARODbY=;
	b=qjoNVXo9mG8JyKzbVA3U/7R1QWS+q7p4xFk3Zwv5Fo9ulszDAkI9BzTerLfykqGmjn9d
	 kaXlpRQqmGBpMqpfqIWpTVQu5/9uBhCb+/bciuBkDKoU7CpN68nRtZt+TkloUgCNDc+ZP
	 YVvY/QU9/FTL/OmswUu2r0egywHff1T8dNtMTxa9QjGXwbYtrMPKI6FC4hrpuRTAl+65R
	 m2c/n8pNg6Nz+U3u7xxD0DGka1Z3NNn1T+AQA8/pC4ejRERUWwUdAl/DLWs9jvpAevhbV
	 adMTJd655jW10i9NAse6M+Jv4+WYfB0iBO+lSAYlbM/EkX9AwNqnxa3nCCcZ5zsuVSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kpHAgoTn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD76606A6AA;
	Wed, 16 Dec 2026 18:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kpHAgoTn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046A01F00936;
	Wed, 16 Dec 2026 18:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444394;
	bh=2Ow/GFG+I+FHrjt4c4VvSd1qPHdeiqO+zMVhzARODbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kpHAgoTn3LChwhXOrqhGEPrl6cVlDROOZPfQX2hh+GrRJGZBYeGpe3sFJYs4Ce/zk
	 8AeC9SDUCYZg19kF/t5olOWJ0bkPtGThU6O+8qDHzSJKZOaqeoKYwda139WRsE7cU3
	 iqbwZb0/S8XyYZfRtxIhRCJaZ0J3Rtr1aCWQqjb8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 095/540] tcp: Fix reqsk abort condition on ICMP errors.
Date: Wed, 16 Dec 2026 15:45:52 +0100
Message-ID: <20261216145248.709618575@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit ad7facefcdf1dbc153a2f3bb569b9da8dd61d0fc ]

TCP_SYN_SENT and TCP_SYN_RECV sockets treat ICMP soft errors
as hard errors as mentioned in RFC 5461 Section 4.1.

Commit 9cf7490360bf ("tcp: do not drop syn_recv on all icmp
reports") introduced the abort arg to tcp_req_err() to avoid
aborting TCP_NEW_SYN_RECV reqsk on ICMP_REDIRECT and
ICMP_FRAG_NEEDED.

However, tcp_v4_err() only checks ICMP_NET_UNREACH and
ICMP_HOST_UNREACH under ICMP_DEST_UNREACH and ignores other
codes such as ICMP_PORT_UNREACH.

For example, we can see SYN+ACK retransmitted after receiving
hard error:

  --ip_version=ipv4
   0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
  +0 bind(3, ..., ...) = 0
  +0 listen(3, 10) = 0

  +0 < S 0:0(0) win 65535 <mss 1460,nop,nop,sackOK>
  +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK>
  +0 < icmp unreachable port_unreachable [0:0(0)]
  +1 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK>

Similarly, tcp_v6_err() passes fatal from icmpv6_err_convert()
and ignores soft errors such as ICMPV6_TIME_EXCEED, ICMPV6_NOROUTE,
and ICMPV6_ADDR_UNREACH.

Let's abort reqsk on ICMP_DEST_UNREACH (except ICMP_FRAG_NEEDED),
ICMP_TIME_EXCEEDED, and ICMP_PARAMETERPROB (and their IPv6
equivalents) to match TCP_SYN_SENT and TCP_SYN_RECV.

Fixes: 9cf7490360bf ("tcp: do not drop syn_recv on all icmp reports")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261128080700.3828378-5-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 3 +--
 net/ipv6/tcp_ipv6.c | 7 ++++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index fca5a6235a447..b8d0f395da005 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -524,8 +524,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
-				      (code == ICMP_NET_UNREACH ||
-				       code == ICMP_HOST_UNREACH)));
+				      code != ICMP_FRAG_NEEDED));
 		return 0;
 	}
 
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index a9f3b1cf2ed9a..c0ca029cdc44d 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -388,7 +388,6 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	struct tcp_sock *tp;
 	__u32 seq, snd_una;
 	struct sock *sk;
-	bool fatal;
 	int err;
 
 	sk = __inet6_lookup_established(net, net->ipv4.tcp_death_row.hashinfo,
@@ -418,9 +417,11 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	}
 
 	seq = ntohl(th->seq);
-	fatal = icmpv6_err_convert(type, code, &err);
+	icmpv6_err_convert(type, code, &err);
 	if (sk->sk_state == TCP_NEW_SYN_RECV) {
-		tcp_req_err(sk, seq, fatal);
+		tcp_req_err(sk, seq, type == ICMPV6_PARAMPROB ||
+				     type == ICMPV6_TIME_EXCEED ||
+				     type == ICMPV6_DEST_UNREACH);
 		return 0;
 	}
 
-- 
2.53.0



