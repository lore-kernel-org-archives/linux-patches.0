Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386444;
	b=Bw6G35C2J6U/gNUn7gf8XmSm4+63WgyfhWMbMO9HEav9EzKzugqgRL3/C9Ao//v/kJXb
	 Mbt+xzne/UdYZtlNIM77Lg+n8Y4kvEV4UBL0hhkGD/ET0RbIdrJ0rCSTnrgNXhPRF4ZpA
	 R4MWyjnwjGxM97QIQWmeAFeLf5/jbEGCB6kYWAaKwHKVd62I9hhTf7MdlpxPznQLCpF9t
	 z4VQP2bnylUoioud2wK7YiyK/sOY0FGpemFCmNzOVUZzbOU+pTXUhYQuEZo3gS8IvlQaM
	 EsHH/TzMVK2M7RH/ZYlAp+VvVNwM6riKM6f4FL6CRzQFKtUmTVQ3qAqf6rinrR4KDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qPNTqtt0aG3/lVvDFBi+kALRLY4vy35PLoF09rNSyxo=;
	b=PgTZ26R5SaED/9Gp8mO6vJ3pu+kQf318Qopu5c0rwoBE6WwFteOD3DqGtEd4RaRQt2BM
	 wP6l9A66wjRoebO4QEaosCFtSBcPal6VCFtWr5BEYXrUcTkBm/Tfc8N7opAhDpOqfc9xd
	 FQi8Q3edYBUmZgqPNCy6EokIF0Z/eIH8dBKfeUWegxGeyTULFbSxLYTBtAIpt4GT5vmxL
	 bfYAfrUoJ/cCALLJHs2HEvDA6X0AT1jwr9EbYcm8RPXJTnfnIN7A4VG6L5DFEp40Tkxh8
	 hpG06zCqbQSL9q2UZUTzh7ecsTSS0wOZuW4seXRRJafRbwtQo3WPJ3mcnFEI0dAP3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2AqOFOLm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C291F606A322;
	Fri,  4 Dec 2026 12:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2AqOFOLm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DD8C1F000C2;
	Fri,  4 Dec 2026 12:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386444;
	bh=qPNTqtt0aG3/lVvDFBi+kALRLY4vy35PLoF09rNSyxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2AqOFOLm86kfSB57Ukjl3paStfdy5S5dt5N0Fyqd6gMppwG8dfSOu0VCQU64xFMKE
	 p3yfcYiR7T1/pOUxL/7ry9J9m429fZUmpgmPBH1MJpCo4dyttLN0nspfaOJUvW7lW1
	 Fbhi5iXzM12J0ALaJ7gmVUUC1Enk+YTNnIY6fnfQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0965/1167] tcp: Dont clear saddr before ->put_port().
Date: Fri,  4 Dec 2026 19:06:32 +0900
Message-ID: <20261204100727.328166721@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

[ Upstream commit 1ab3fb564f20b78615a6d88b8c90da292f29e227 ]

When CGROUP_INET4_POST_BIND or CGROUP_INET6_POST_BIND prog fails,
__inet_bind() / __inet6_bind() calls sk->sk_prot->put_port().

For TCP, __inet_put_port() calls inet_bhashfn_portaddr() to get
the corresponding bhash2 bucket.

inet_bhashfn_portaddr() requires saddr, but it is cleared before
__inet_put_port(), leading to bhash2 lock mismatch.

This triggers list corruption or use-after-free by a conccurent
thread touching the same bhash2 bucket, e.g. tcp_diag_dump()
with TCPF_BOUND_INACTIVE. [0]

Let's clear saddr after calling sk->sk_prot->put_port().

[0]:
BUG: KASAN: slab-use-after-free in tcp_diag_dump (net/ipv4/tcp_diag.c:415)
Read of size 8 at addr ffff88810ae0e7a0 by task a/1007

CPU: 10 UID: 0 PID: 1007 Comm: a Not tainted 7.4.0-rc3-00456-gd5b89d55a322 #295 PREEMPT(lazy)
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
Call Trace:
 <TASK>
 dump_stack_lvl (lib/dump_stack.c:120)
 print_address_description (mm/kasan/report.c:378)
 print_report (mm/kasan/report.c:482)
 kasan_report (mm/kasan/report.c:595)
 sock_recvmsg (net/socket.c:1154)
 __sys_recvfrom (net/socket.c:2333)
 __x64_sys_recvfrom (net/socket.c:2348 net/socket.c:2344 net/socket.c:2344)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
RIP: 0033:0x7f2f268f8e92
Code: 08 0f 85 91 41 ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 00 f3 0f 1e fa 55 bf 01 00
RSP: 002b:00007f2f26874d28 EFLAGS: 00000246 ORIG_RAX: 000000000000002d
RAX: ffffffffffffffda RBX: 00007f2f26879ce4 RCX: 00007f2f268f8e92
RDX: 0000000000004000 RSI: 00007f2f26874db0 RDI: 00000000000007d7
RBP: 00007f2f26874d50 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000021
R13: 00007ffcbb216e70 R14: 0000000000000000 R15: 00007ffcbb216f77
 </TASK>

Allocated by task 1009:
 kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
 __kasan_slab_alloc (mm/kasan/common.c:354 mm/kasan/common.c:380)
 kmem_cache_alloc_noprof (./include/linux/kasan.h:257 mm/slub.c:4720 mm/slub.c:5033 mm/slub.c:5047)
 inet_bind2_bucket_create (net/ipv4/inet_hashtables.c:162)
 inet_csk_get_port (net/ipv4/inet_connection_sock.c:573)
 __inet_bind (net/ipv4/af_inet.c:544)
 inet_bind_sk (net/ipv4/af_inet.c:470)
 __sys_bind (net/socket.c:1947 net/socket.c:1978)
 __x64_sys_bind (net/socket.c:1983 net/socket.c:1981 net/socket.c:1981)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Freed by task 1009:
 kasan_save_track (mm/kasan/common.c:57 mm/kasan/common.c:79)
 kasan_save_free_info (mm/kasan/generic.c:599)
 __kasan_slab_free (mm/kasan/common.c:267 mm/kasan/common.c:299)
 kmem_cache_free (./include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
 inet_put_port (net/ipv4/inet_hashtables.c:178)
 __inet_bind (net/ipv4/af_inet.c:554)
 inet_bind_sk (net/ipv4/af_inet.c:470)
 __sys_bind (net/socket.c:1947 net/socket.c:1978)
 __x64_sys_bind (net/socket.c:1983 net/socket.c:1981 net/socket.c:1981)
 do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
 entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

The buggy address belongs to the object at ffff88810ae0e780
 which belongs to the cache tcp_bind2_bucket of size 80

Fixes: 28044fc1d495 ("net: Add a bhash2 table hashed by port and address")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261121203537.341320-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/af_inet.c  | 2 +-
 net/ipv6/af_inet6.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/af_inet.c b/net/ipv4/af_inet.c
index 8d75cee4232d4..d299d9a485571 100644
--- a/net/ipv4/af_inet.c
+++ b/net/ipv4/af_inet.c
@@ -540,9 +540,9 @@ int __inet_bind(struct sock *sk, struct sockaddr *uaddr, int addr_len,
 		if (!(flags & BIND_FROM_BPF)) {
 			err = BPF_CGROUP_RUN_PROG_INET4_POST_BIND(sk);
 			if (err) {
-				inet->inet_saddr = inet->inet_rcv_saddr = 0;
 				if (sk->sk_prot->put_port)
 					sk->sk_prot->put_port(sk);
+				inet->inet_saddr = inet->inet_rcv_saddr = 0;
 				goto out_release_sock;
 			}
 		}
diff --git a/net/ipv6/af_inet6.c b/net/ipv6/af_inet6.c
index e329473df4e53..775b0a4cff360 100644
--- a/net/ipv6/af_inet6.c
+++ b/net/ipv6/af_inet6.c
@@ -411,10 +411,10 @@ static int __inet6_bind(struct sock *sk, struct sockaddr *uaddr, int addr_len,
 		if (!(flags & BIND_FROM_BPF)) {
 			err = BPF_CGROUP_RUN_PROG_INET6_POST_BIND(sk);
 			if (err) {
-				sk->sk_ipv6only = saved_ipv6only;
-				inet_reset_saddr(sk);
 				if (sk->sk_prot->put_port)
 					sk->sk_prot->put_port(sk);
+				sk->sk_ipv6only = saved_ipv6only;
+				inet_reset_saddr(sk);
 				goto out;
 			}
 		}
-- 
2.53.0



