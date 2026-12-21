Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868596;
	b=0HKKVarlfjwDe7G48wSQqO6IvixgzIHIZ1sIIfwWK92gyHUTEa6STfd4V0HVd8THbOPi
	 62zC2r2XKRRu+8t/Dli+nZl1eus4Ndtiv9DgEfIR7T/Q1TBGkC6MEITU7Kw9Vn6ZRXbbU
	 rDXOTyhdfBD7CS2XUANdFWOeYLued7s3/zVa5Cpq7ZCt45DSiVTLMu3hsY1Uz3ZFn8ZRA
	 SdpIt8U1UoAZiAi4Td1GdblD5ATKpG13nlR22R6uCJG+qkGTYR15Z62p26tsdlOStb9jD
	 4PrrL6T7HvmD3XTtNmAxRzT2qOZfakEF4jup99ze18KH5b8OUFKu/mnjqsI3JHiYftw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jBcrYDaDwfLI/+3Qhqj4CKbgB8tgzuNCPIZ2IeZlXp0=;
	b=n78EB1giklFP9Yt8jhOoURI0+f/A7CK+pvjRjYHJtBSNvywLN4Bey51UKVwsYQrAyXrg
	 VdC9QiqivdONMR/wa5Yqb/2Yddrr7fEOaMhv2QtPNfmrat3Xs/3/tsyKg8U7RohKn2nvd
	 gnsK2kyWPY1eK9PzI2S3kPtRINqITyE75EuSskXlPMMB5rGdxiV8xik8KsBqdmDuZ+PjL
	 IezMWSR95W/E6P/1VIxAPG38cZVGSBnZkRe7DbjRFrbQZfq3WRUoYfEZusOlCb9nG/8+P
	 1mi5i9gD6b2j8GiQG3sg9by2fYq3ise6G2yZTycnjlLplKcugXYmErty75sRWAHGsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fyzIDoGQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02A0606A31A;
	Mon, 21 Dec 2026 15:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fyzIDoGQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9481F000D9;
	Mon, 21 Dec 2026 15:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868596;
	bh=jBcrYDaDwfLI/+3Qhqj4CKbgB8tgzuNCPIZ2IeZlXp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fyzIDoGQ9kPWgiFLBFTOdlIDW0N/K40dy6qu5OSMdeFNf5goD9ae0GlkzBUWLniy4
	 cZVBpU58nsSEgRWv7ysT5E1XdNm06MFEdDQVJiCHDJCtf8aurjQLvJUOSExooa2k4Q
	 pjedR3g+L+E7ZJ6BRjZyir90LnqonoWsWR+P3syU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 059/359] tcp: fix IPv4/IPv6 type confusion on receive
Date: Mon, 21 Dec 2026 16:49:19 +0100
Message-ID: <20261221155107.382856023@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Juan Agustin Niccolini <juanagusnicco@gmail.com>

commit e84bb99b8176a962ac79f64540e25c23efbb72e5 upstream.

tcp_v6_early_demux() attaches the found socket's cached input route
without checking its family. A v4-mapped socket caches an IPv4 route
and is hashed by its IPv4 tuple, so an IPv6 packet from ::ffff:R to
::ffff:L whose IPv6 hash collides with that hash gets the rtable and is
passed to ip_local_deliver(). Later packets in the same receive list to
that destination inherit the route through the route hint, so IPv4 code
parses IPv6 headers chosen by the sender.

A follower that IPv4 sees as the final ACK of an IPv4 handshake on a
dual-stack listener creates an IPv6 child that ends up holding an IPv4
route. Its next transmit reads rt6i_idev past the object and increments
a per-CPU counter through the value read:

  BUG: KASAN: slab-out-of-bounds in ip6_xmit+0x141/0x1020
  Read of size 8 at addr ff110000127e36d0 by task python3/265

Two followers that IPv4 reassembles into a datagram shorter than the
IPv6 transport offset make skb->len wrap: an ICMP port unreachable then
quotes 511 bytes from past the received frame to an address the sender
chooses. Others reach BUG() in __skb_pull() or a NULL pointer
dereference in ipv6_dup_options().

The sender must be on the same link and find a colliding tuple. Without
the hash keys that is about 2^32 candidates, and a half-open ICMPv6
probe serves as an oracle that tests each one without completing a
connection. Once a colliding tuple is found, a sender can use it as
many times as they want.

A local user who can create a user namespace can skip the search: the
order of /proc/net/tcp, /proc/net/tcp6 and the tcp_metrics dump gives
away the keys of its own network namespace. That leak is out of the
scope of this fix.

tcp_v4_early_demux() can likewise attach an IPv6 route to an IPv4
packet when ip6_dst_check() ignores the cookie.

Without early demux, the same packets still reach tcp_v6_rcv() when
::ffff:L is routed locally, as with a transparent proxy's local ::/0
table or in a user's own network namespace. The established lookup then
hands them to the v4-mapped socket or its request: a backlogged segment
is processed by tcp_v4_do_rcv(), and an ACK completing an IPv4 request
takes the IPv6 branch of tcp_v6_syn_recv_sock().

Fix early demux like commit 5636e6732056 ("udp: do not use a
cross-family sk_rx_dst in early demux"): only use the cached route if
its family matches the packet. Drop TCP segments with a v4-mapped source
in tcp_v6_rcv(): tcp_v6_conn_request() already refuses them on a SYN,
so no IPv6 connection can have such a peer.

Fixes: 41063e9dd119 ("ipv4: Early TCP socket demux.")
Fixes: c7109986db3c ("ipv6: Early TCP socket demux")
Fixes: dcc32f4f183a ("ipv6: weaken the v4mapped source check")
Cc: stable@vger.kernel.org
Signed-off-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Link: https://patch.msgid.link/20261213065447.56333-1-juanagusnicco@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/ip_input.c  |    7 ++++++-
 net/ipv6/ip6_input.c |    5 ++++-
 net/ipv6/tcp_ipv6.c  |    6 ++++++
 3 files changed, 16 insertions(+), 2 deletions(-)

--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -354,8 +354,13 @@ static int tcp_v4_early_demux(struct sk_
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* IPv6 sockets carry LOOPBACK4_IPV6 as their IPv4
+			 * addresses, so one can be found here with an IPv6 dst.
+			 */
+			if (dst && dst->ops->family == AF_INET)
 				dst = dst_check(dst, 0);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -76,8 +76,11 @@ static void tcp_v6_early_demux(struct sk
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* An IPv6 socket can cache an IPv4 dst. */
+			if (dst && dst->ops->family == AF_INET6)
 				dst = dst_check(dst, sk->sk_rx_dst_cookie);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1777,6 +1777,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(s
 	th = (const struct tcphdr *)skb->data;
 	hdr = ipv6_hdr(skb);
 
+	if (unlikely(ipv6_addr_v4mapped(&hdr->saddr))) {
+		__IP6_INC_STATS(net, NULL, IPSTATS_MIB_INHDRERRORS);
+		drop_reason = SKB_DROP_REASON_IP_INHDR;
+		goto discard_it;
+	}
+
 lookup:
 	sk = __inet6_lookup_skb(skb, __tcp_hdrlen(th),
 				th->source, th->dest, inet6_iif(skb), sdif,


