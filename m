Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869663;
	b=TFInrhIxhLOnioFXxz5ojZR2RuVZEs6geRzYqz+za++z+A+uxyB5+m291f9PNn49ytpN
	 CrsZj+VW2CIzCIMYydsNchkxTocAbM85hhXX2dFOdpKZfZFnJGzS5WORcUtO4J8bShDrG
	 NtIIX/y5NMoTGaETYd2nhkT2qx1Rjn6F+k5zNXLVQNl27TYKscM790VAiKSFl5GwZuywP
	 aWA0jsCc9uN/OqZ7ir82+tq8DgmoWUGOSLos/Jb3CwErSwx8A6+t1C/B6dK8uzsLUmUIR
	 lAKqCw7/ZMYaWiNDzvrsA6ZgQy65nwxtJ7dep5iDRK5H3501He7gDWgocPXTcjg1yKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tKbzHFfjt3vVtkqCgKEZCG6tg6jsxuE3JWChLy3zrGk=;
	b=voOVUUNdOJOiMHI86lvsmK7Czeq3SN+uvYBpRiQDfbGG+bcZ1A3f1I5DfHUoXQYIHsPO
	 JynEQR0ifCAQTmO2qPmANH1yApAs/PYsoMh+3lXuOnzlpACf1b00gpAcxQf73HgYBUbKA
	 a604x72KYMwORQHUjnDL8GZGkOcPQ3HgW/JFytBUC+J687AVo+vr+4NMj5WBftFRenQcR
	 s9WhK4INZd+N7EgZkYiQG24mBkmQVPBvLuNAS7cDbsrbjdAa14suPDqgNWai+mb6I/bPp
	 BJMqKaSPg9fUcYMqvyalW7quIYiqYaryOXNe/aDUJkiQLZst24dI1daPW1kFHZh9iPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b02JqXXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC563606A31A;
	Mon, 21 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b02JqXXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7F21F000D9;
	Mon, 21 Dec 2026 16:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869662;
	bh=tKbzHFfjt3vVtkqCgKEZCG6tg6jsxuE3JWChLy3zrGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b02JqXXMfrFxCRu97TzG4r5XNst04YUbETgonPPrulW/aA9hmzD4Twl+SpsM2y86N
	 +8k9+f1vNWX934zZ/XjeCpUWjHWAHPoczDOz9XACmHA0TEjya2uImzkCx/wAcBM2am
	 +a/AmwQB6/6iVPbiNXPF5S2a4BAdiuj4ev6Zf12Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 081/336] tcp: Dont queue skb to listeners backlog.
Date: Mon, 21 Dec 2026 16:50:22 +0100
Message-ID: <20261221155105.212971965@linuxfoundation.org>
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

[ Upstream commit 5fa1d7b4f5290e2587b16436203b42f263ff5272 ]

When SYN processing races with shutdown() for a listener
transitioning to TCP_CLOSE followed by listen(), skb could be
put into the backlog and processed later.

Since the cited commit, tcp_add_backlog() calls tcp_cleanup_skb()
and strips skb_dst(skb) to avoid costly refcounting.

However, icsk->icsk_af_ops->conn_request() requires skb_dst()
for broadcast/multicast checks, triggering NULL ptr deref below. [0]

Let's drop skb for (ex-)listener in tcp_add_backlog().

Note that the listener is not designed to use backlog (e.g.
rcu_dereference() in tcp_v[46]_cookie_check()) so we cannot
drop skb in ->conn_request() by checking !skb_dst(skb).

We can remove RCU/BH protection around ->conn_request() later
in net-next, which was added by commit 449809a66c1d ("tcp/dccp:
block BH for SYN processing") and commit 1ad98e9d1bdf ("tcp/dccp:
fix lockdep issue when SYN is backlogged").

[0]:
Oops: general protection fault, probably for non-canonical address 0xdffffc000000001b: 0000 [#1] SMP KASAN NOPTI
KASAN: null-ptr-deref in range [0x00000000000000d8-0x00000000000000df]
CPU: 24 UID: 0 PID: 972 Comm: a Not tainted 7.4.0-rc5-00307-ge9d78fc6741a #11 PREEMPT(lazy)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
RIP: 0010:tcp_v6_conn_request (./include/net/ip6_route.h:276)
Code: 89 f8 48 c1 e8 03 42 80 3c 20 00 74 08 4c 89 ff e8 a3 bf b5 fd 4d 8b 3f 49 83 e7 fe 49 81 c7 d8 00 00 00 4c 89 f8 48 c1 e8 03 <42> 0f b6 04 20 84 c0 0f 85 ea 01 00 00 41 83 3f 00 78 4f 4c 8d b3
RSP: 0018:ffff88811320fcc0 EFLAGS: 00010206
RAX: 000000000000001b RBX: ffff8881145e1f80 RCX: dffffc0000000000
RDX: ffff8881105e2b64 RSI: ffff888110528368 RDI: ffff8881145e1f80
RBP: ffff8881145e1f92 R08: ffff8881145e2057 R09: 0000000000000000
R10: ffff8881145e2048 R11: ffffffff83ddfdd0 R12: dffffc0000000000
R13: ffff8881105e2a40 R14: ffff888110528368 R15: 00000000000000d8
FS:  00007f7edb9c16c0(0000) GS:ffff888193398000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007f7edb9c0f78 CR3: 000000010be3a002 CR4: 0000000000370ef0
Call Trace:
 <TASK>
 tcp_rcv_state_process (net/ipv4/tcp_input.c:7292)
 tcp_v6_do_rcv (net/ipv6/tcp_ipv6.c:1656)
 __release_sock (./include/net/sock.h:1195)
 release_sock (net/core/sock.c:3946)
 inet_listen (net/ipv4/af_inet.c:251)
 __x64_sys_listen (net/socket.c:2001)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x7f7edcac05eb
Code: 14 25 28 00 00 00 75 0c 48 81 c4 a0 00 00 00 5b 41 5c 5d c3 e8 56 b2 00 00 66 0f 1f 44 00 00 f3 0f 1e fa b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 8b 0d dd 77 0f 00 f7 d8 64 89 01 48
RSP: 002b:00007f7edb9c0de8 EFLAGS: 00000246 ORIG_RAX: 0000000000000032
RAX: ffffffffffffffda RBX: 00007f7edb9c1ce4 RCX: 00007f7edcac05eb
RDX: 000000000000002a RSI: 0000000000000080 RDI: 0000000000000006
RBP: 00007f7edb9c0e50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000021
R13: 00007ffcacd6f3a0 R14: 0000000000000000 R15: 00007ffcacd6f4a7
 </TASK>
Modules linked in:

Fixes: ade9628ed049 ("tcp: drop dst in tcp_add_backlog()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261205112906.1410872-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: tcp_add_backlog() returns bool here: set *reason and return true ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 3d0c176ac3f4f..2d91c02b0da9c 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -2090,6 +2090,12 @@ bool tcp_add_backlog(struct sock *sk, struct sk_buff *skb,
 
 	tcp_cleanup_skb(skb);
 
+	if (unlikely((1 << sk->sk_state) & (TCPF_LISTEN | TCPF_CLOSE))) {
+		bh_unlock_sock(sk);
+		*reason = SKB_DROP_REASON_TCP_CLOSE;
+		return true;
+	}
+
 	if (unlikely(tcp_checksum_complete(skb))) {
 		bh_unlock_sock(sk);
 		trace_tcp_bad_csum(skb);
-- 
2.53.0



