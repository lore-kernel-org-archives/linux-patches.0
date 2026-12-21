Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869962;
	b=JZMqc63QqGb/cCOMxjKm5cxAJAGOBD1vKQiywnKd3X2ggHBfSLYrveGPF8PnuMRDD1Ad
	 Z/5wUmYCe/RJ2g4wX5+8DD1IyMy8Q8ZZvCA7GO+TzzpRuA7GDOBgMSh8gSXzw7WH0FjYv
	 zNEv4PKAhMDA5QcLSa2cVSgfLtmptgKfdTX/mpzVqtIgAsF/C3XO0TEttllucPDVWjfP2
	 A70uZKcVVM0hnVJkK7zyXQFF1ifledN443VJTG7l8JHaVuw/IIFQljqWp3TTMdda+qlH2
	 8qv9jrtGRZ1o9KgOQlkFGbp7kcrd5GfBT6cwXkatCvnizkwbkGUAsk1Y+8f0wXjWNOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869962;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0uwuQvLhRltC3yn7McxzSLlTX48BJMEbNIDcYVzsIVk=;
	b=lLu/VsKQqQN9ZqLW33iEJPDD/O5sjmeum9EJVnvI8vKjkOTyJngGW00YWw7zb8mePK+7
	 2LUiO+6Sr0lJjLQj1XV8qEY3M08LEF1GoLpleALNh66qt/EMCzhpIORS76HcTjww3skjc
	 2qZcMcGcKwuwm2qu+KQ55YQteW6SOe3K5kMQGS2hYrmjlgNyTZbrtcOw8q3wjh2f1BuKE
	 g5sOwOyT+C83ha5L388pnNUFQCaOyyFLJyiE6ouu9DsLkICseAaIXFWgeQzbBZYlrC35h
	 wtKklUyc3PA/TNy+IGivmCJAeUv8Q8rPmrgXUPBy3fjom9bkVzf2l19S+In068xd+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlNVPNLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59262606A31A;
	Mon, 21 Dec 2026 16:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlNVPNLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1961F000D9;
	Mon, 21 Dec 2026 16:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869962;
	bh=0uwuQvLhRltC3yn7McxzSLlTX48BJMEbNIDcYVzsIVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DlNVPNLXEwxWN5xfzTZ0a3tnjcdmM7Pkp2mn2y1tZd95cTcLzSoZUbpaL9xImcMgC
	 zGBREpWpr4/QFf95HkcUfWTdlRGS40suH+QzBpnE8Y5KxLy6t+ifo5ULF8WhYTA5za
	 maf1lytEBlKKcfwqVIk/F7mPuMJuedzQlTOdRXEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 246/336] tcp: Dont allow changing l3mdev between bind() and listen().
Date: Mon, 21 Dec 2026 16:53:07 +0100
Message-ID: <20261221155109.092499621@linuxfoundation.org>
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

[ Upstream commit 3626f6e1464838c66f61f3d731fe72a50c686a6c ]

syzbot reported the splat below. [0]

This can be triggered if SO_BINDTODEVICE or SO_BINDTOIFINDEX
is changed between bind() and listen().

  import os
  from socket import *
  s = socket()
  s.bind(('', 0))
  os.system('ip link add vrf1 type vrf table 1')
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
  s.listen()
  [  214.449820] WARNING: net/ipv4/inet_connection_sock.c:579 at inet_csk_get_port+0x7dc/0x7f0, CPU#55: python3/1118

Also, the same warning can be triggered in two other ways by
changing the effective l3mdev between bind() and listen():

  by changing master:

  os.system('ip link add dummy0 type dummy')
  os.system('ip link add vrf1 type vrf table 1')
  s = socket()
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'dummy0')
  s.bind(('', 0))
  os.system('ip link set dummy0 master vrf1')
  s.listen()
  [  333.460375] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#14: python3/1113

  by changing net.ipv4.tcp_l3mdev_accept:

  os.system('ip link add vrf1 type vrf table 1')
  os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=0')
  s = socket()
  s.setsockopt(SOL_SOCKET, SO_BINDTODEVICE, b'vrf1')
  s.bind(('', 0))
  os.system('sysctl -w net.ipv4.tcp_l3mdev_accept=1')
  s.listen()
  [  281.368280] WARNING: net/ipv4/inet_connection_sock.c:590 at inet_csk_get_port+0x10da/0x1440, CPU#37: python3/975

So, this cannot be prevented by simply forbidding SO_BINDTODEVICE
and SO_BINDTOIFINDEX after bind().

Once this happens, the newly allocated bhash/bhash2 buckets
are leaked, the socket bypasses the conflict check, and
reuseport grouping gets broken.

Since no one has hit this for 8 years, there is no such use cases.

Let's return an error in inet_csk_get_port() when the buggy
l3mdev change happens.

[0]:
inet_csk(sk)->icsk_bind_hash != tb
WARNING: net/ipv4/inet_connection_sock.c:580 at inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580, CPU#0: syz-executor329/5951
Modules linked in:
CPU: 0 UID: 0 PID: 5951 Comm: syz-executor329 Not tainted syzkaller #0 PREEMPT(full)
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 10/07/2026
RIP: 0010:inet_csk_get_port+0x14eb/0x1740 net/ipv4/inet_connection_sock.c:580
Code: fe ff ff e8 c7 29 7c f7 4c 8b 64 24 08 e9 01 f8 ff ff e8 b8 29 7c f7 c7 44 24 28 00 00 00 00 e9 c1 fb ff ff e8 a6 29 7c f7 90 <0f> 0b 90 e9 8a fc ff ff e8 98 29 7c f7 90 0f 0b 90 e9 a7 fc ff ff
RSP: 0018:ffffc9000351fc10 EFLAGS: 00010293
RAX: ffffffff8a4be6da RBX: ffff88807715ae00 RCX: ffff8880286f8000
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000000
RBP: ffffc900018184a8 R08: ffffffff8a4bf580 R09: 0000000000000000
R10: ffff88807715ae00 R11: fffffbfff22f4e90 R12: 1ffff1100f039286
R13: dffffc0000000000 R14: ffff8880781c8d00 R15: ffff8880781c9430
FS:  0000555577589400(0000) GS:ffff888123abf000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffea795aedc CR3: 000000007a876000 CR4: 00000000003526f0
Call Trace:
 <TASK>
 inet_csk_listen_start+0x17c/0x380 net/ipv4/inet_connection_sock.c:1358
 __inet_listen_sk+0x2d3/0x5c0 net/ipv4/af_inet.c:225
 inet_listen+0xa5/0x110 net/ipv4/af_inet.c:247
 __sys_listen_socket net/socket.c:1999 [inline]
 __sys_listen net/socket.c:2014 [inline]
 __do_sys_listen net/socket.c:2019 [inline]
 __se_sys_listen net/socket.c:2017 [inline]
 __x64_sys_listen+0x1c7/0x240 net/socket.c:2017
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x166/0x520 arch/x86/entry/syscall_64.c:84
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f978c41ca97
Code: 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48 83 c8 ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 b8 32 00 00 00 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 d8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007ffea795c108 EFLAGS: 00000202 ORIG_RAX: 0000000000000032
RAX: ffffffffffffffda RBX: 0000000000000003 RCX: 00007f978c41ca97
RDX: 0000000000000000 RSI: 0000000000000003 RDI: 0000000000000003
RBP: 00007f978c479224 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000202 R12: 00007ffea795c160
R13: 0000000000000002 R14: 00007f978c479240 R15: 0000000000000002
 </TASK>

Fixes: 3c82a21f4320 ("net: allow binding socket in a VRF when there's an unbound socket")
Reported-by: syzbot+9e2979f57ea95c9dd682@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6b193e69.032c4f57.1554a0.0000.GAE@google.com/
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261209114629.3120399-2-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_connection_sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index a8f33ac99fcdd..ec40841d3c74a 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -523,6 +523,9 @@ int inet_csk_get_port(struct sock *sk, unsigned short snum)
 	struct net *net = sock_net(sk);
 
 	l3mdev = inet_sk_bound_l3mdev(sk);
+	if (inet_csk(sk)->icsk_bind_hash &&
+	    inet_csk(sk)->icsk_bind_hash->l3mdev != l3mdev)
+		return -EINVAL;
 
 	if (!port) {
 		head = inet_csk_find_open_port(sk, &tb, &tb2, &head2, &port);
-- 
2.53.0



