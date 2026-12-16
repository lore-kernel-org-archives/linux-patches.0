Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434796;
	b=cLbWw38kvXWzLH8/JteR3iJid7WGsr+dokLupnP0R/HAWjjuVjqJT/cO9lJ1ox8083N1
	 jqkKAo8Gb4n4UTd8W4by1k+JZt19+pl7XSIXGRwhLz5eiKF5+/JUa+1fS+X905IsXImto
	 P8QO2pRzkhbN9Pba8+SOmbtWOqlRaRKkpwSpEUKXVQv1XOJUTbHjCn5dOUD4N1Rno4+a8
	 tyajTov8uj8G6JKJVeUzsOQ7VspuKQseA1z41TQd59cQ7x9zFhXdYDetK/agynZr9BOIE
	 JwD3Sx5p8tu9NEygCGFQqIFB3cUtIVeQzcyTXcQGao+PQNg+xpqtGTsVoZ4AXXhPNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tB4Du9j0y9n74rcm6tdk1y9Ee1oEahSVo9WbRTCqoxk=;
	b=t3RFaowUGr2PrMlgUTWken1K5Wh7J9/2fZD6iUW7WJTU7QzwUXIr0JTlZrWJwAVSVuY9
	 uvVwckUihFrjElIlRyncEQmM1Bj44XI0YJMN9HrH1Z9+dgfg7P5ZllMmyC9wtXxZvC5ic
	 m+s/J4DZu8dAX8WlHpgx4RxbVfsUYM0Z1jjv1Nu8TW17HAXIPLLqSyzpiXZnqUV330ZNq
	 vLNT/QihBKdIzxyLnrsh6Diw/vLcc5A3csbeVlC5L5flEb7PECb/v6fbnbLXzMIyJ4jBt
	 NR1p/NU6Cdqwq+DijoL1UIWinm2OUEpHpvy/GekRUkF+Ye9uX0Syd8dB4VrYMyjFynA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0vQVD3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720B3606A320;
	Wed, 16 Dec 2026 15:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0vQVD3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67941F00936;
	Wed, 16 Dec 2026 15:26:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434796;
	bh=tB4Du9j0y9n74rcm6tdk1y9Ee1oEahSVo9WbRTCqoxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0vQVD3E/kAwAClS53QLKW9UgfcbC3692TEYM8v4gm9IO5OO2eL2Ka8wwS17C9T2O
	 E/SYOwERF37miEw3jidp6httfnTU0yPmfpKiHA4hPLtLmupBGxYpFLFTUEcjCLqaUw
	 +NRranu4xcGhsomX+eCdqKB+dF9kiUvHDd/ZbZ+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+24977a105aa177de@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0472/1124] udp: unlink GSO segments before per-segment receive
Date: Wed, 16 Dec 2026 15:43:33 +0100
Message-ID: <20261216145354.292368890@linuxfoundation.org>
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

From: Xiang Mei <xmei5@asu.edu>

commit a5b9826329a6c87b12eab6f5b1ac342f3f85240f upstream.

udp_queue_rcv_skb() and udpv6_queue_rcv_skb() split a GSO packet into
segments and pass them on one by one, but each segment still points to
the next one via skb->next.  If the receiver sends the skb back out (the
GTP echo responder does), the transmit path sends the whole chain, and
the loop then uses segments it no longer owns:

  Oops: general protection fault, ... address 0xdffffc0000000021: ...
  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:__xfrm_policy_check2.constprop.0 (./include/net/xfrm.h:1311)
  Call Trace:
   <IRQ>
   udpv6_queue_rcv_one_skb (./include/net/xfrm.h:1353 net/ipv6/udp.c:820)
   udpv6_queue_rcv_skb (net/ipv6/udp.c:899 net/ipv6/udp.c:885)
   udp6_unicast_rcv_skb (net/ipv6/udp.c:1037)
   ip6_protocol_deliver_rcu (net/ipv6/ip6_input.c:479)
   ip6_input_finish (net/ipv6/ip6_input.c:538)
   ip6_input (... net/ipv6/ip6_input.c:549)
   ipv6_rcv (... net/ipv6/ip6_input.c:351)
   __netif_receive_skb_one_core (net/core/dev.c:6451)
   process_backlog (net/core/dev.c:6564 net/core/dev.c:6915)
   __napi_poll (net/core/dev.c:8001)
   net_rx_action (net/core/dev.c:8064 net/core/dev.c:8221)
   handle_softirqs (kernel/softirq.c:669)
   do_softirq.part.0 (kernel/softirq.c:569)
   </IRQ>
   ...
   __local_bh_enable_ip (kernel/softirq.c:561 kernel/softirq.c:473)
   __dev_queue_xmit (... net/core/dev.c:5135)
   packet_sendmsg (net/packet/af_packet.c:3177 net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:800 net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2290 net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception in interrupt

Clear skb->next before passing each segment on, as the similar segment
loops in ip_finish_output_gso() and ip6_finish_output_gso_slowpath_drop()
already do.

Cc: stable@vger.kernel.org
Fixes: cf329aa42b66 ("udp: cope with UDP GRO packet misdirection")
Reported-by: co+24977a105aa177de@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Link: https://patch.msgid.link/20261129014848.3203646-1-xmei5@asu.edu
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/udp.c |    1 +
 net/ipv6/udp.c |    1 +
 2 files changed, 2 insertions(+)

--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -2475,6 +2475,7 @@ static int udp_queue_rcv_skb(struct sock
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, true);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -899,6 +899,7 @@ static int udpv6_queue_rcv_skb(struct so
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, false);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);


