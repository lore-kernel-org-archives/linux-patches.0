Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914995;
	b=wBRbdvBb94LHvChXWrEhhhu97E+pZeaGMBitF2z+KuOx7Ads+62gMxPen7Wq/x7knFCC
	 F9XgqzkQbJGbdK9rZCkmygamqFn1m+kWrX6EKAfPfU7LMX0Gb/ucg0g2LIZCxF/dQ1PIK
	 gXLP7IyZZ2xbD8/IaKFkoB81xnOM6UIWEG2LdwviNzt55YF027Z9aH42xAvCqRhG9r9tz
	 Q04ejWo0Qhzc8psW0mvvHHQ/+MeEbA40sMg7boJGE4J76qfVKHDp0h4CjpRvDiQsw2nrP
	 wyWBiT+PHQHsH/Hlch2lYDV7PbMhJg1X4av9Q3gqvLUAehIT4lmsL32QzOABr7nXHIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914995;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U5iq3yas6GxfO4DZlGE7eKgjxiDKyEpWZnN4zD3LFb8=;
	b=SVJOBUTjMER1KvsqfsYNbXT1q6Va7VJD2oAbq538jdaymBh5z2HWyVJfdTS95f1PeAkb
	 47srjkrqi/6AP1nS7p2d/Ujn3ETTJGkL2nWTJ/clOzeJT33A6A6sEyS/OXF14144ONLbK
	 B8aKQZZBU3XRpXE51oaq7kUEsdOmqgHBEG9f3wZgHLNO/BQIoIio6SbySfsmgsRYcilpl
	 cVVHv7BARHPRKIC4tXGt1xb2BV//MvxDrdoxUmwVNzLT7vH3rwzoDtjHZhMho+b7ajCu2
	 Ox0P5Phi1ZTeaPrz56BeAJCVzbuunvfzSgaI0E9sUN3/l5OC+eeZe1GwKi2670F6fyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZD+KIvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4B1606A31A;
	Thu, 10 Dec 2026 15:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZD+KIvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7881F0092B;
	Thu, 10 Dec 2026 15:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914995;
	bh=U5iq3yas6GxfO4DZlGE7eKgjxiDKyEpWZnN4zD3LFb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1ZD+KIvmFCaMeUeZMNDx9G9/bdOLfvjAMUSvxXdbSMzPymycpDY+O3nI29srlfTtv
	 Ci6G8wU7GYId78kAp3n5dL1lO1u8rQatflDdCvx6iTEn89i+NxXCeYZOnO83V5qnWG
	 beMGao1vojHFoIfdyDIXDucOK2mgu38EQezwRs8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 465/592] tcp: fix negative sk_forward_alloc after MSG_ZEROCOPY append
Date: Thu, 10 Dec 2026 14:38:56 +0100
Message-ID: <20261210134044.053647750@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit e50436deae925d1b95b01936e2499428c4782a6a ]

Our local syzbot reported the following warning:

  WARNING: ./include/linux/ucopysize.h:57 at tcp_sendmsg_locked+0x1e13/0x1f20
  Modules linked in:
  CPU: 3 UID: 0 PID: 377 Comm: syz.2.2248 Not tainted 7.4.0-rc2+ #398 PREEMPT
  RIP: 0010:tcp_sendmsg_locked+0x1e13/0x1f20
  Call Trace:
   <TASK>
   tcp_sendmsg+0x2c/0x50
   inet_sendmsg+0x62/0xb0
   __sys_sendto+0x2fe/0x350
   __x64_sys_sendto+0x7f/0xb0
   x64_sys_call+0x1375/0x27e0
   do_syscall_64+0xe4/0x470
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
   </TASK>

The problem is here:

  if (!skb_zcopy_pure(skb)) {
          copy = tcp_wmem_schedule(sk, copy);
          if (!copy)
                  goto wait_for_space;
  }

When MSG_ZEROCOPY data is appended to a skb that already holds copied
data, only the user length is scheduled, but the pinned pages are then
charged by their truesize:

 skb_zerocopy_iter_stream
   __zerocopy_sg_from_iter
    zerocopy_fill_skb_from_iter  //truesize += PAGE_ALIGN(copied + start)
    sk_mem_charge(sk, truesize)  //sk_forward_alloc goes negative

For example, sending 8 iovecs of 1 byte each schedules 8 bytes and
charges 32768 with 4K pages.

On a later sendmsg() without MSG_ZEROCOPY, if sk_wmem_schedule() fails
(e.g. tcp_mem hard limit is reached), tcp_wmem_schedule() returns
min(copy, sk->sk_forward_alloc), which is negative. The negative copy
is passed to skb_copy_to_page_nocache() and triggers the warning, and
sendmsg() fails with -EFAULT.

A few options were considered:

1) Schedule the truesize up front. It is not known before the pages
   are pinned, it depends on the iovec layout.
2) Do not append zerocopy data to a non pure skb. This splits a small
   header and its zerocopy payload into two skbs.
3) Schedule the missing part right after the pages are charged. They
   are already in the skb at this point, so this can not fail.

Go with 3).

Fixes: 849b425cd091 ("tcp: fix possible freeze in tx path under memory pressure")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261123122432.297135-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted context for the five-argument skb_zerocopy_iter_stream() call, which lacks the binding argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 691044b3a445e..1ea63d3c6ad15 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1252,6 +1252,8 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 			}
 
 			err = skb_zerocopy_iter_stream(sk, skb, msg, copy, uarg);
+			if (!skb_zcopy_pure(skb))
+				sk_forced_mem_schedule(sk, 0);
 			if (err == -EMSGSIZE || err == -EEXIST) {
 				tcp_mark_push(tp, skb);
 				goto new_segment;
-- 
2.53.0



