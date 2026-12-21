Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869967;
	b=uYC66T5R/Ts4irv65s2WbENfYb5ELI8wRQLotaTgjv2XWH2HIHxwtHujGlObuQJHzYHx
	 nJ16f+uBx27rII2yRZmCIY2IjrMVqFTE+srJ9xPYhrNG9NEEjjcRtnNtnBYHPNSPHYfxR
	 CDA05oirfwu3Ak4pGTtZVD6F8svWv+9pbsLzop4QLbwZd3MxMtauv43R7ie0/qyQ9o4YT
	 wd3Br3BY5RuyQR2dbw6huwdlnj1BRPvduExo8qfnDM/QWqobnaxdJFu+aRhOS1QE2PRkG
	 tcs7Ygb22Y8YB5mmMTTII8yFZY3Ztd6BGuhYtAueJPCxaWHWgAwNtfpUY6r9GXMU+zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N56huN971TL8LKpWarIkl4jAvY5SxAbJfb1tGi7LuLc=;
	b=fEf1ilTeXmC+zUkbGJCylfCl67dT6bBk/+ovtdC7goX+mPvw3ubwoPx/Xv+Uyxj/fK8o
	 UKksCSzokzqZVlZWweEchJf6ezqVs7anC5v2MIzkmZFE1Ww/kKjEPTNu9WDV7b4vxJeC1
	 qKzHwZ2VLMCTREmrerW71gjV4CbBdHC0SCQVgMdCchIzflLI1cbbVleU2hw1l8DYgtzH2
	 JtqnKg1iZY4sFw7CTVGLycXhW/dgYPTt55NO9qDsSQLHabQuSi6YirWaY6GXUOCnXrs2/
	 lyU0PRYGoHzrvuX7xAoab7tW9ZNk6SS6MFuNxsPcyLdGjNl4lva6zMMtvlG6gKhtZjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEr5XHzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65FB606A31A;
	Mon, 21 Dec 2026 16:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEr5XHzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A441F000D9;
	Mon, 21 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869967;
	bh=N56huN971TL8LKpWarIkl4jAvY5SxAbJfb1tGi7LuLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WEr5XHzrK4+fTAdWCrCftbwSbk2gIaCNU6lSokUUpISr58Id9K7eCecOJBxkte027
	 zRfJ3+UZPvIko+Orv7H5AISotpOBr3YNe0/5I84ulY+lm/laJzJ+cwmU6RltsWmC0f
	 DPq8gZTaRBwVPd6RRpSq6C88mMAxtljuFKmxiU7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Mina Almasry <almasrymina@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 248/336] tcp: Fix MTU probe with zerocopy or devmem skb.
Date: Mon, 21 Dec 2026 16:53:09 +0100
Message-ID: <20261221155109.137783040@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

[ Upstream commit 5ba85acbb5775fcb30fc9d4bb864355988ae241a ]

When tcp_mtu_probe() creates a new MTU probe, it allocates a
new skb with tcp_stream_alloc_skb() and clones payload to it
with tcp_clone_payload().

However, it does not clone uarg nor propagate skb->unreadable.
Also, tcp_clone_payload() compares skb_frag_page() when merging
adjacent frags, which returns NULL for every net_iov frag.

As a result, SO_EE_ORIGIN_ZEROCOPY notification could be sent
too early while the new skb references the data, devmem frags
from different net_iovs could be erroneously merged and corrupt
the payload, or devmem skb could be read wrongly (e.g. tcpdump),
triggering the splat below. [0]

Let's propagate uarg and skb->unreadable to MTU probe skb and
check skb_frag_netmem() in tcp_clone_payload().

Note that tcp_can_coalesce_send_queue_head() now refuses to
coalesce skbs with different skb_zcopy() pointers since the
MTU probe skb can hold only a single uarg.

[0]:
Oops: general protection fault, maybe for address 0xff414336b9cc4098: 0000 [#1] SMP NOPTI
CPU: 214 UID: 0 PID: 16013 Comm: repro_devmem_ud Tainted: G S      7.4.0-smp
Tainted: [S]=CPU_OUT_OF_SPEC
RIP: 0010:memcpy (arch/x86/lib/memcpy_64.S:37)
Code: cc cc cc cc cc cc cc cc cc cc cc cc cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90 f3 0f 1e fa 66 90 48 89 f8 48 89 d1 <f3> a4 c3 cc cc cc cc 90 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ff65efe9e57b74f8 EFLAGS: 00010206
RAX: ff414336b9cc4098 RBX: 0000000000000520 RCX: 00000000000004ca
RDX: 00000000000004ca RSI: 17fbf35600000000 RDI: ff414336b9cc4098
RBP: 000000000000003c R08: 00000000000004ca R09: ff414336b9cc4098
R10: 0000000000000562 R11: ffffffffac579060 R12: 00000000000004ca
R13: ff414336b9cc4098 R14: 0000000000000000 R15: 00000000000004ca
FS:  000000001aca7400(0000) GS:ff414375c8af2000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000000001acab000 CR3: 0000004106058001 CR4: 0000000000f71ef0
PKRU: 55555554
Call Trace:
 <TASK>
 skb_copy_bits (net/core/skbuff.c:3084)
 tpacket_rcv (net/packet/af_packet.c:2442)
 dev_queue_xmit_nit (net/core/dev.c:2680)
 dev_hard_start_xmit (net/core/dev.c:4066)
 sch_direct_xmit (net/sched/sch_generic.c:411)
 __dev_queue_xmit (net/core/dev.c:4421)
 ip6_finish_output2 (include/linux/netdevice.h:3485 include/net/neighbour.h:538 include/net/neighbour.h:552 net/ipv6/ip6_output.c:138)
 ip6_finish_output (net/ipv6/ip6_output.c:?)
 ip6_output (include/linux/netfilter.h:314)
 ip6_xmit (include/net/dst.h:472)
 inet6_csk_xmit (net/ipv6/inet6_connection_sock.c:121)
 __tcp_transmit_skb (net/ipv4/tcp_output.c:1773)
 tcp_write_xmit (net/ipv4/tcp_output.c:1790 net/ipv4/tcp_output.c:2863 net/ipv4/tcp_output.c:3048)
 __tcp_push_pending_frames (net/ipv4/tcp_output.c:3309)
 tcp_sendmsg_locked (net/ipv4/tcp.c:1430)
 tcp_sendmsg (net/ipv4/tcp.c:1467)
 __sock_sendmsg (net/socket.c:800)
 ____sys_sendmsg (net/socket.c:2713)
 ___sys_sendmsg (net/socket.c:2770)
 __x64_sys_sendmsg (net/socket.c:2802)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x44ce22
Code: 18 41 8b 93 08 03 00 00 59 5e 48 83 f8 fc 75 1a 83 e2 39 83 fa 08 75 12 e8 1b ff ff ff 0f 1f 00 49 89 ca 48 8b 44 24 20 0f 05 <48> 83 c4 18 c3 66 0f 1f 84 00 00 00 00 00 48 83 ec 10 ff 74 24 18
RSP: 002b:00007ffc4bc96850 EFLAGS: 00000202 ORIG_RAX: 000000000000002e
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 000000000044ce22
RDX: 0000000004000000 RSI: 00007ffc4bc96990 RDI: 0000000000000008
RBP: 00007ffc4bc96908 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000008
R13: 0000000000000005 R14: 0000000000003908 R15: 0000000000000004
 </TASK>

Fixes: bd61848900bf ("net: devmem: Implement TX path")
Fixes: 736013292e3c ("tcp: let tcp_mtu_probe() build headless packets")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Link: https://patch.msgid.link/20261209033521.2368394-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_output.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index afbb7475859db..7514dea5319c8 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2515,7 +2515,8 @@ static bool tcp_can_coalesce_send_queue_head(struct sock *sk, int len)
 		if (len <= skb->len)
 			break;
 
-		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next))
+		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next) ||
+		    skb_zcopy(skb) != skb_zcopy(next))
 			return false;
 
 		len -= skb->len;
@@ -2548,7 +2549,7 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 			len += todo;
 			skb_shinfo(to)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
 			if (lastfrag &&
-			    skb_frag_page(fragfrom) == skb_frag_page(lastfrag) &&
+			    skb_frag_netmem(fragfrom) == skb_frag_netmem(lastfrag) &&
 			    skb_frag_off(fragfrom) == skb_frag_off(lastfrag) +
 						      skb_frag_size(lastfrag)) {
 				skb_frag_size_add(lastfrag, todo);
@@ -2683,6 +2684,8 @@ static int tcp_mtu_probe(struct sock *sk)
 	sk_mem_charge(sk, nskb->truesize);
 
 	skb = tcp_send_head(sk);
+	nskb->unreadable = skb->unreadable;
+	skb_zcopy_set(nskb, skb_zcopy(skb), NULL);
 	skb_copy_decrypted(nskb, skb);
 	mptcp_skb_ext_copy(nskb, skb);
 
-- 
2.53.0



