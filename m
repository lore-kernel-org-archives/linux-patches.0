Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914062;
	b=r3FL4HifuhUxp7CJlg7YV+2mbJYfuloSIgoHAjHfTVY3y8PO1gWmz/1z1VrliIB2zzZ2
	 48tt4bEKe5M7dwuEvVi6Tt6ShSasWpLYZTBfUX9qCB5m0aZu3KcB9sOOcG8MjiU+SqD0e
	 zTfwQ/YISBFY38YDSZFzO/jmNmNHAPwNbwyYjVAjkOaRjzzeLrE4f3+xjAhDLZHbFLhiy
	 Bj0sjVl+SIK8Wd2XF8RShRwTNFMSAw6QJfso9NY5udRyVXjHtsfsf3r/9pPwkLfi0qZYN
	 nMzFryLR/Rsys7vf15fpo06qpwE+h++pm29oDPuhu2ueMSyFOiQ5BWhyVl9Z4d5vnrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F+kGj/BvC7N5JhhZ8KY2Xc7lwgtnQ1JBPHrEmg0lRJ8=;
	b=YDIFx7//IRiKg94uCZsjAjZxOSTmxTB0IUUtMBVS20KHq5NeomSnl6rz/8jXuYE+2jod
	 0eOsMpu4leMisFP1mKxYBDIWLsh98Q8kwvs1LouXm0Tphv7xKeubUZ3dkvIIOKOj7WIPi
	 5ES4TAQ+8pwBvRLxWixZppBpyihzu3O0k1g8wANYLhO2qcA4m3mf0d1nN/kJ5Sd3IxbBm
	 sMTypYiib8SnUP0t3iJkI2i3O0hZRQ9duIGQQQvOkvOX9zfV1fX2mmnCzp2UyzgX2KHKf
	 irVKfT5EiFHJ7K6M+va/qeHMb2jptxM22dkGAZo7O7gX4qIkWNbxc4cIzXDg921rByw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XUo46dJg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22F1606A327;
	Thu, 10 Dec 2026 14:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XUo46dJg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A021F0092B;
	Thu, 10 Dec 2026 14:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914062;
	bh=F+kGj/BvC7N5JhhZ8KY2Xc7lwgtnQ1JBPHrEmg0lRJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XUo46dJg44CzOjkNFqb4oTTI2SUPk/lz6ZobnTg0LM4rgobAG6kXUBaqGmByuGeLI
	 D/HT8CdLq4+6etThuhQu9vErVSp/qxGQE58FhfJXNWAHsJkW+E+kczuiU//elWnT+l
	 8L/Fj5Cec1Khvv7VaSblx4P/1OhWLdM5x5LKHzr4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 133/592] tcp: do not pass a BPF reqsk to an MPTCP listener
Date: Thu, 10 Dec 2026 14:33:24 +0100
Message-ID: <20261210134035.818036735@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 84050f6a68923399b51c67bfb2275f6740fd3ddf upstream.

A slab-out-of-bounds write and a panic can occur if a tc BPF program
that validates SYN cookies assigns an ACK to a TCP listener, and the ACK
then goes to an MPTCP listener of the same SO_REUSEPORT group.

bpf_sk_assign_tcp_reqsk() attaches a plain TCP request sock to the skb,
and returns -EINVAL if the program passes in an MPTCP listener. But
inet_steal_sock() and inet6_steal_sock() select a listener again from
the SO_REUSEPORT group of the listener that was passed in, and the
result can be an MPTCP listener. cookie_bpf_check() then passes the
request sock to mptcp_subflow_init_cookie_req(), which writes to members
of the larger struct mptcp_subflow_request_sock, so the writes can land
in the next object of the slab.

The fix used here is to drop the segment in cookie_bpf_check() if the
listener is an MPTCP listener. The connection then fails, instead of
corrupting the memory.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a tc BPF program validating SYN cookies -- the one from the BPF
selftests -- and an SO_REUSEPORT group with a TCP listener and an MPTCP
one, the latter being selected. With KASAN, the original version of this
patch reported:

  BUG: KASAN: slab-out-of-bounds in mptcp_subflow_init_cookie_req
  Write of size 1 at addr ... by task python3
   mptcp_subflow_init_cookie_req
   cookie_bpf_check
   cookie_v4_check
   tcp_v4_do_rcv
   tcp_v4_rcv

Without debug options, and with request sockets of half-open connections
next to the corrupted one, the kernel panicked a second later, when the
timer of a request socket fired:

  BUG: kernel NULL pointer dereference, address: 000000000000058f
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP NOPTI
  CPU: 3 UID: 0 PID: 0 Comm: swapper/3 Not tainted 7.4.0-rc1+ #1 PREEMPT(lazy)
  RIP: 0010:tcp_syn_ack_timeout+0xd/0x30
  Call Trace:
   <IRQ>
   reqsk_timer_handler+0x22e/0x500
   call_timer_fn+0x2a/0x140
   __run_timers+0x1f7/0x280
   run_timer_softirq+0x49/0xf0
   handle_softirqs+0xfa/0x300
   __irq_exit_rcu+0xb5/0xf0
   sysvec_apic_timer_interrupt+0x73/0x80
   </IRQ>
  Kernel panic - not syncing: Fatal exception in interrupt

Fixes: e472f88891ab ("bpf: tcp: Support arbitrary SYN Cookie.")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, its
  symptoms, and that the connection then fails. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-10-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/syncookies.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/net/ipv4/syncookies.c
+++ b/net/ipv4/syncookies.c
@@ -304,7 +304,8 @@ struct request_sock *cookie_bpf_check(st
 	skb->sk = NULL;
 	skb->destructor = NULL;
 
-	if (cookie_tcp_reqsk_init(sk, skb, req)) {
+	/* reuseport can pick an MPTCP listener: req is too small for it */
+	if (sk_is_mptcp(sk) || cookie_tcp_reqsk_init(sk, skb, req)) {
 		reqsk_free(req);
 		req = NULL;
 	}


