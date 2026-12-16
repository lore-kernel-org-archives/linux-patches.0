Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442610;
	b=lcugFsu0UN/O7HUD/vKCyrwAW+NyEOjm4zkANJXVJ9KpW0DJgRtnXuh8WfpyMQG3+pNc
	 QKloGqCtYeLhHA9tzwC0aJ9htjRDmICg/wTaxaLXVS1hRIR+x/2aRLFw/beIwTNkCcsHi
	 BQTCnBLTAeyz/Ef8RxfMUMzY0EXQE/2rWUnGUqZmdL3qMzZsSk1/lRYuzScYFZFnZxRZs
	 CxEXNr8tGd+p8x5jOEfbu8EBpPfj1L+Hr7TlGyn7PI15fBAyWTWXarklckNgr3wg+p1rt
	 FnuM3rN+n25hZSldMuvOfcrw6t7rPAV7qG6CxT9GUnNmLWpZWYjn2w8NL51y8Uot+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uxC2/eJjh2r2KFXwJoi5Iy7QFxtqDn2kY6E6OA5/DEk=;
	b=zDgqNl6mAhsnQkuHTtiRbcBOUHVBLxCDzz2jCTUb9kEw5x8uibjEwL/HAwtI2YLkWK+u
	 J68VSgse9EIxtjqNuKqxvt5/kezH9HEz07xoHiwhlWJzysdpg4oIvoiBLcedR4vj7kVxR
	 kbPevF4LcBW1eMzB9RLW2Vy5hQa27vM1ZhFS8WeUTOMbu7PXLr0JWMuUivz78Bm/e+D70
	 bO7pYxM0sGkdt9r9YS5TVjH3httw9Q1ajmix+KyUWhHRkIpXTL/veP33ZPXDHiyACukpy
	 cg12a49MRUpNYVn78+kA4Rvoj9BD5LvqRRl4Q1IppNeDDC5+CFzxYLTVe0fnthWf/NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mYeuHdNW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D780606A31D;
	Wed, 16 Dec 2026 17:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mYeuHdNW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A251F00936;
	Wed, 16 Dec 2026 17:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442610;
	bh=uxC2/eJjh2r2KFXwJoi5Iy7QFxtqDn2kY6E6OA5/DEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mYeuHdNWANag9lJZtGmwOtkYdWMuyW3oq2qgv4wsHOYJizR29XOpwjvTzSEo3q0ng
	 z97HwPlpHIt6SPMUevCEjtdpbWjqvt+PvpV0gdnXkpSvrNVNkY9RTFtC6kkJT5B9QC
	 8mDHxN05IDZycc2vlTRwvy4eQRb4Wcf4euMe5s9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 097/631] tcp: Fix reqsk abort condition on ICMP errors.
Date: Wed, 16 Dec 2026 15:44:33 +0100
Message-ID: <20261216145256.667593452@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 533802ac82769..3321c0f63d07a 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -523,8 +523,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
-				      (code == ICMP_NET_UNREACH ||
-				       code == ICMP_HOST_UNREACH)));
+				      code != ICMP_FRAG_NEEDED));
 		return 0;
 	}
 
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 8f74f2f0f0194..6c41e0d18bec1 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -384,7 +384,6 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	struct tcp_sock *tp;
 	__u32 seq, snd_una;
 	struct sock *sk;
-	bool fatal;
 	int err;
 
 	sk = __inet6_lookup_established(net, net->ipv4.tcp_death_row.hashinfo,
@@ -414,9 +413,11 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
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



