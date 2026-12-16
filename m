Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444899;
	b=0xy+bX0k5UjIPvPY0jzsysiLNcEMo7Kjwu/ksu+hTCrr1UoLMkDN7Sw9Xri6/rP/o6uS
	 PPCxNGUYfHNoalj3NfzoDkf4xkLI4gpHMj9IqFJVgh7GEdNeCZXmrHG+xbcZHXGicM0ib
	 dBgeUpV5WI8C6RGupnIs1jgcvC5AYj7mPGdMkiedxPCztmvaMXNh1ExM1/NInyHj2wy/A
	 lXw9fMmyp50P2myCUGC2/Z6XUVueyfa0GFcDwYyOrDTQmL78FG1cVmuS6y3IiBuzkuZbv
	 +1j/YMC9ZaMNs3YNCuXws517beX/VuxpMR3zEwgti7wI7ljLj3kGR9+vtATjrAFkCgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9JYAmFtz4EoJqmcj1AeJ3KXLfkvm5XlVO2LQsNyVjsE=;
	b=iWm0YOQiA364eOkB5PxuGm39uiSt7fSpwB2Ckpoyr8gGY/0HRtgGn/ciL7xfMq0Kt/32
	 dQcUBFnpfCq+3Oq/fhGzRQq7FD7+vAFG5hFAgDMVZvPdD4yAR0r0Z/ftBHTabJFD+zEfq
	 55NZbrt8HkJ84Y+m+wWC+MNrzRXyAnws5z7C319sqzL4ZLgUpHmsKwsEr6ln4sZsLcW+z
	 h+sZx0k3yOVWFNXmMwucd0BiARm5telfbTYPaKDw6bgIG2EBmY/iYXrBFJixg8wHV9dnK
	 8B6DObTsiMiRhqi/VLjUTQdXtRq+HNic+oncB1pmJVelOL5dQZc+bdpxoccnzd8AyGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZtOXcBOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3476D606A338;
	Wed, 16 Dec 2026 18:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZtOXcBOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817E81F00936;
	Wed, 16 Dec 2026 18:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444899;
	bh=9JYAmFtz4EoJqmcj1AeJ3KXLfkvm5XlVO2LQsNyVjsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZtOXcBOwvNRBJaANx1OeYWVEAbPdVvQZOgV9prwA9ppMXqSuaM7B3k+hf805t4pDx
	 yVG9UVDN3W/AE2FDF9cWUQLl5qAfwsnC5kDdN7IzLty12WZfbZ0L3PBLwFblbjs2AF
	 VXdwgbJAvJN4CK1ivIro31xt7C0neQFXFF7eKzuo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+24977a105aa177de@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.1 270/540] udp: unlink GSO segments before per-segment receive
Date: Wed, 16 Dec 2026 15:48:47 +0100
Message-ID: <20261216145253.649651123@linuxfoundation.org>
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
@@ -2305,6 +2305,7 @@ static int udp_queue_rcv_skb(struct sock
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, true);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);
--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -870,6 +870,7 @@ static int udpv6_queue_rcv_skb(struct so
 	__skb_push(skb, -skb_mac_offset(skb));
 	segs = udp_rcv_segment(sk, skb, false);
 	skb_list_walk_safe(segs, skb, next) {
+		skb_mark_not_on_list(skb);
 		__skb_pull(skb, skb_transport_offset(skb));
 
 		udp_post_segment_fix_csum(skb);


