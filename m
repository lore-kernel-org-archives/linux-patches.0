Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440591;
	b=WKV8ND993L8jMtzCPqGEa+QT+SSd9qIdjDK1Dz4jc132pFyaozs2FvQ4kx8W95NvsXr6
	 x+S7LstOUstcqRjCbQUelGSwDaUscBVf/uzwpMuiaBufSIxzewLGpARjUpNs3jvIyYoMp
	 GwgaUEZRrijAHYMbJz0K0f1lxEMeDT4rIYSTMUWk3KaEC88/aUexcsFJ0nZppodBMpqTe
	 tJOmUTDp3vMNQ67YqPDyUBqT5xnOXpiUiwVtzW9uxN2K4Jw3NZZjvgpfbecQnVYLzNRjM
	 Mle4PnSJesyAR9zTusOGL0AqgWPJQsm4ZPco6KnRLi6EezbKJZg1ARS+1gQQn8TqINQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vl9c7TD8qIfwVznCRrG4xfJ/fOkGX1+LJECTkTuvAm0=;
	b=KsRdaVcdJag7cF+KhqSZF0XJEu61FhoRqfbfE0V36AKBnnNtoTYMi5qSB+3xMAOPkhgp
	 UNQFhaY+k2do45wVNWmxbv94OWkJb1Tc4oqjMIDiTX2lfDOiEMeqlfyfTNOsBY8ran7ad
	 HRge7UQfKiArJe8ViSzkWsqbJSDw391QOCW5SRRrJMIbZXkaj1uPUnHlt0Wkia+FkbA5u
	 0/2Q2F98hohB+5tcwlpoS8CcTQ8zqvPG3DXfEylIFmXahVAVJd2Ot1v0mfKcVFLMUJhC1
	 WIfrCwUgPiqGCnQHGTBcAr0IYILd2SD1ciCTh7lo8RNwzLOswN+BAeRqOp4XeEBTcVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjM7+NFm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E4E606A31D;
	Wed, 16 Dec 2026 17:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kjM7+NFm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 690D71F00936;
	Wed, 16 Dec 2026 17:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440590;
	bh=vl9c7TD8qIfwVznCRrG4xfJ/fOkGX1+LJECTkTuvAm0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kjM7+NFmrkAB1RUtUhXDY88u5fmrb/WszW23p2fuUTxMNgLpo4Xa+M4tk1Gj683UH
	 ukLaHURKKG3UtTS16PmHJJrnKHVHRmbDvMK0JfB0OC5RALnBjBUzaIWQWzCV0gE5QL
	 CSGTH/4deb8Ic8rTBnX9ExkzNJML73+IDHd+/T/o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 123/747] tcp: Fix reqsk abort condition on ICMP errors.
Date: Wed, 16 Dec 2026 15:43:13 +0100
Message-ID: <20261216145308.975883601@linuxfoundation.org>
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
index 3c11586567407..8572ebbed69a1 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -530,8 +530,7 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
-				      (code == ICMP_NET_UNREACH ||
-				       code == ICMP_HOST_UNREACH)));
+				      code != ICMP_FRAG_NEEDED));
 		return 0;
 	}
 
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 7caf2a3380725..9a180a3f54960 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -382,7 +382,6 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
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



