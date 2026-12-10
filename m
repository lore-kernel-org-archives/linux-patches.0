Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911760;
	b=EhFEZdT/S+C8VmCZExqP4AsrSAbg7T+c7MxtIxl6mqBC93w9lKzCn6o2bVgUfpYIxIQ4
	 DOz3M9+vXi9lsJZy0J2bw1mjPpXKMAjssYx0/OzWKLuWJ3L182K/fNoOb9+9PKo77vIkE
	 8+KJCAtr6F4tLOFkkTuTHlEWgiftebpzSZ9Xv4/hH1FKtuMtjYS9y31kc7ZDnDolOCfgp
	 IbYUP9qcG/rAQxpuA3/qYBgYswqiEsIeBhm0rQRYsZYfBt/qNSFIhVxhUqwZINiD7Aaur
	 N9zwrXIdbfyn2RHvFsp7O2JH0cvEW43f6ylcQvnyTZ7EYdDC8pOKr74KrbOwtSNirrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4ym+GyaJoq/6vEsVLwD4+xdtSYKNvCJNSitRyz7Su0=;
	b=3xqDqjK3goRfwmNbsup1J0agZCYOIkPcMTQaalAUeTrle2eokz1vcXMNCXUyXK7agPbN
	 kpAsqmMeWJsTf5nQ1kkGWDZRFZjfh97w4mxWJcEDyOdoZAaq2QjrIm8K3ZScbtIsAs3PU
	 4BOO3wi2g83tds2skMNVnRZXy7uXd+xFxauwvhPM9/+WMI2M1p6MWlEX4EcCwsYN3fbKg
	 maDzcEh4rdzLqWRZWtpKepAiNfthdoGLqB95Y6z002LVU3VSJK0m0pmnifdvj6YfkCuS5
	 MOf6iwp6RMa7azrIVV8jgxtACeeoUBvUI/HI3bQpEZCtkZoPgVEN2wtMEkcn/tDwjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YfwSj3GT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29C7606A325;
	Thu, 10 Dec 2026 14:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YfwSj3GT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2DDF1F0092B;
	Thu, 10 Dec 2026 14:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911760;
	bh=c4ym+GyaJoq/6vEsVLwD4+xdtSYKNvCJNSitRyz7Su0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfwSj3GTB0YtklXFVur74E/rPlrSrKnyjP2PqOPn5GYVoGhcN49E+xNsK7+N16XrV
	 QyMs9d15W9w03d7UMJgp0STl1w0f5B3TBFvnTilJ7kzG6OzsH9zi0Uhp8DJVKLCaH1
	 lbOTVpOgrBDGgqB6qSmoIquhfooo3Q+qej0meSeg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	TencentOS Corvus AI <corvus@tencent.com>,
	Jun Yang <junvyyang@tencent.com>,
	David Howells <dhowells@redhat.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 074/588] rxrpc: Fix kvec overflow when padding a path-MTU probe ACK
Date: Thu, 10 Dec 2026 14:32:26 +0100
Message-ID: <20261210134033.951997326@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Jun Yang <junvyyang@tencent.com>

commit 90ae4042bd9f35a9098d14b1a12a43df9b326e2b upstream.

rxrpc_send_ACK() pads a PMTUD PING ACK out to call->peer->pmtud_trial +
sizeof(struct rxrpc_wire_header) by appending one PAGE_SIZE zeropage kvec
per page.  The table it fills is call->local->kvec[], sized
1 + RXRPC_MAX_NR_JUMBO == 47 entries so that it can also hold a
maximum-size jumbo DATA packet.  rxrpc_alloc_ack() has already used three
entries, so only 44 zeropage entries fit, and the loop has no upper
bound: a probe larger than 44 * PAGE_SIZE writes past the end of the
rxrpc_local allocation.

pmtud_trial can be driven that large because rxrpc_assess_MTU_size()
takes the peer MTU straight from dst_mtu().  An IPv4 output XFRM policy
with an unresolvable ESP template makes xfrm_lookup_route() return a
blackhole dst; ipv4_blackhole_route() points it at the loopback device
and dst_blackhole_mtu() returns dst_dev(dst)->mtu without the
IP_MAX_MTU clamp that ip_dst_mtu_maybe_forward() applies to ordinary
IPv4 dsts.  With loopback's MTU raised inside a netns,
peer->pmtud_bad = if_mtu - hdrsize + 1 becomes huge and the probe search
in rxrpc_input_probe_for_pmtud() moves pmtud_trial far beyond 64K.

The XFRM policy only has to match the sport 7001 / dport 7000 that
rxrpc_assess_MTU_size() hardcodes, so it blackholes the route assessment
without affecting the call's own packets.  CAP_NET_ADMIN in a new netns
is enough, which an unprivileged user obtains with
unshare(CLONE_NEWUSER|CLONE_NEWNET).

Clamp the route MTU to the maximum size of an IP datagram in
rxrpc_assess_MTU_size(), which keeps pmtud_bad bounded, and skip the
probe altogether in rxrpc_send_ACK() if its padding would not fit the
kvec table.

BUG: KASAN: slab-out-of-bounds in rxrpc_send_ACK (net/rxrpc/output.c:333)
Write of size 8 at addr ffff8880312f3630 by task krxrpcio/0/10441

Call Trace:
 rxrpc_send_ACK (net/rxrpc/output.c:333)
 rxrpc_input_call_event (net/rxrpc/call_event.c:484)

Fixes: eeaedc5449d9 ("rxrpc: Implement path-MTU probing using padded PING ACKs (RFC8899)")
Cc: stable@kernel.org
Reported-by: TencentOS Corvus AI <corvus@tencent.com>
Signed-off-by: Jun Yang <junvyyang@tencent.com>
Acked-by: David Howells <dhowells@redhat.com>
Link: https://patch.msgid.link/20261125071652.56790-1-juny24602@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/rxrpc/output.c      |    4 ++++
 net/rxrpc/peer_object.c |    6 +++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

--- a/net/rxrpc/output.c
+++ b/net/rxrpc/output.c
@@ -329,6 +329,10 @@ void rxrpc_send_ACK(struct rxrpc_call *c
 
 		if (len > probe_mtu)
 			goto skip;
+		/* The zeropage padding must fit in the kvec table. */
+		if (probe_mtu - len >
+		    (ARRAY_SIZE(call->local->kvec) - nr_kv) * PAGE_SIZE)
+			goto skip;
 		while (len < probe_mtu) {
 			size_t part = umin(probe_mtu - len, PAGE_SIZE);
 
--- a/net/rxrpc/peer_object.c
+++ b/net/rxrpc/peer_object.c
@@ -156,6 +156,7 @@ void rxrpc_assess_MTU_size(struct rxrpc_
 	struct rtable *rt;
 	struct flowi fl;
 	struct flowi4 *fl4 = &fl.u.ip4;
+	unsigned int max_mtu;
 #ifdef CONFIG_AF_RXRPC_IPV6
 	struct flowi6 *fl6 = &fl.u.ip6;
 #endif
@@ -179,6 +180,7 @@ void rxrpc_assess_MTU_size(struct rxrpc_
 			return;
 		}
 		dst = &rt->dst;
+		max_mtu = IP_MAX_MTU;
 		break;
 
 #ifdef CONFIG_AF_RXRPC_IPV6
@@ -195,6 +197,7 @@ void rxrpc_assess_MTU_size(struct rxrpc_
 			_leave(" [route err %d]", dst->error);
 			return;
 		}
+		max_mtu = IP6_MAX_MTU;
 		break;
 #endif
 
@@ -202,7 +205,8 @@ void rxrpc_assess_MTU_size(struct rxrpc_
 		BUG();
 	}
 
-	peer->if_mtu = dst_mtu(dst);
+	/* A blackhole dst reports the device MTU with no IP_MAX_MTU clamp. */
+	peer->if_mtu = umin(dst_mtu(dst), max_mtu);
 	peer->hdrsize += dst->header_len + dst->trailer_len;
 	peer->tx_seg_max = dst->dev->gso_max_segs;
 	dst_release(dst);


