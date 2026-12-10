Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916027;
	b=eMoOJMlcgjH1wk3I1n9Y0NXeQja0oFgAbVD9nywHFVAlWsGhjTxyMfHqg1Fv9FMV4OEA
	 w9v3MbebR8ehETqQCKIVd0CdxWCcFYhbNCzK0wHBSM3klLEjAYOkt0NTcndY2jkK2vnUA
	 eyLDwkDhNrLPQdGvenpXl+OdIgezJek/SqE7Ik2Af9ZrkIXuKgLf/35ooL8mm3UBJwhNb
	 FUC375YTQGsou5VGA8kvMZDBBeBsA0u6OPt6mPuDa0H5r3BKY/gNRujxpnX6hmdn7CvOu
	 lgZgdc48UbDayubSMpCrPzat1+oWduv7hvxnj/36a4DxDE5hpFipGJCBQNI1y0jScdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q8qzVhf3E9ghgDpA1zm3AiPZts4IZtUNCljipTMdepI=;
	b=CgQHpBMGjSvhpmLjSX+kgrFlSVo9dcpFUNmT8eVyzMaVjjkpYvZkEw2oLb/lDcis7ZNJ
	 PkuMxtFydomwoE4j59MkRGZK6lLErYQ3DWqZrVaGS39fcXWH+Uo4b8uBUdUgFURQ3mSn5
	 AC5LocvSYzM3poM60gQcyPzCGKAtgDjIvq5enPochNCg2e/vm+jRbJP+6G/879zRFxOm8
	 Oa/ZjQLPs8FfiknV7riVM01RQ7rwEN2CxR3CsUZxAboblUdUuffe9+6EeWll67p/SdxmX
	 26lpRJViu71A6nTxamWzfo2NleqAijivipxL2Dhc0Ah8qmmSl4BEdE2F2+gYzxBLthQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQonSwCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB8F606A31A;
	Thu, 10 Dec 2026 15:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rQonSwCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47A1A1F0092B;
	Thu, 10 Dec 2026 15:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916027;
	bh=q8qzVhf3E9ghgDpA1zm3AiPZts4IZtUNCljipTMdepI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rQonSwCbdg84k5jHbVMHyXUjKl0x9Dq3QW/C6O4QN0fyPkrAhR9aTayoTIB/Cq8D6
	 f7azGKtxCh3cuP+TEfjvwkWoqZsbI7PWYH9384zDPN9puB4B0VvJLDwwDBHP9R1olP
	 6JybYzcQVXEH2V8t11Omf7mE3DHbP3WKQJCJintc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 236/502] tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
Date: Thu, 10 Dec 2026 14:36:24 +0100
Message-ID: <20261210134029.471118616@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit fe72539089a585e6f65f9d6024096b559c0c716c ]

tcp_init_metrics() takes snd_cwnd_clamp from the cached TCP_METRIC_CWND
when that metric is locked, i.e. the route has "cwnd lock N".

tcpm_suck_dst() refreshes a cached entry in place. It writes tcpm_lock
first and only then updates TCP_METRIC_CWND from
dst_metric_raw(dst, RTAX_CWND). Readers only hold rcu_read_lock(), so
when an entry that had no cwnd metric (value 0) is refreshed from a
route with a locked cwnd we can have:

  CPU0                                 CPU1
  tcpm_suck_dst()                      tcp_init_metrics()
    WRITE_ONCE(tm->tcpm_lock, val)
                                         tcp_metric_locked(tm, TCP_METRIC_CWND)
                                           -> true
                                         tcp_metric_get(tm, TCP_METRIC_CWND)
                                           -> 0, not updated yet
                                         tp->snd_cwnd_clamp = 0
    tcp_metric_set(tm, TCP_METRIC_CWND,
                   dst_metric_raw(dst, RTAX_CWND))

So tcp_init_metrics() sets snd_cwnd_clamp to 0, which is what commit
363c8c79220d ("net: ipv4: add zero check for snd_cwnd_clamp") tried to
prevent.

With an mdelay() added after the tcpm_lock write to widen the window,
I can hit:

 WARNING: ./include/net/tcp.h:1580 at tcp_init_transfer+0xc16/0xd50
 Call Trace:
  <TASK>
  tcp_finish_connect+0xec/0x2f0
  tcp_rcv_state_process+0x8ae/0x3060
  tcp_v4_do_rcv+0xbe/0x580
  __release_sock+0x1a2/0x1d0
  release_sock+0x133/0x150
  inet_stream_connect+0x5d/0x80
  __sys_connect_file+0xad/0xf0
  __sys_connect+0xa8/0xe0
  __x64_sys_connect+0x42/0x60
  x64_sys_call+0x2554/0x27e0
  do_syscall_64+0xe4/0x470
  entry_SYSCALL_64_after_hwframe+0x76/0x7e
  </TASK>

Writing the value before the lock bit does not help, changing the route
the other way (from "cwnd lock N" to no cwnd) then gives the same 0,
since the lock bit and the value are read separately.

Commit 363c8c79220d ("net: ipv4: add zero check for snd_cwnd_clamp")
already rejects a locked cwnd of 0 from the route config, so a 0 here
can only come from a half updated entry. Just ignore it and keep the
current snd_cwnd_clamp, like we already do for TCP_METRIC_SSTHRESH.

Fixes: 51c5d0c4b169 ("tcp: Maintain dynamic metrics in local cache.")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261127045059.142247-1-jiayuan.chen@linux.dev
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_metrics.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index 13a73b1b7a61f..3d5a7d046a782 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -494,9 +494,11 @@ void tcp_init_metrics(struct sock *sk)
 		goto reset;
 	}
 
-	if (tcp_metric_locked(tm, TCP_METRIC_CWND))
-		tp->snd_cwnd_clamp = min(tcp_metric_get(tm, TCP_METRIC_CWND),
-					 TCP_MAX_SND_CWND);
+	if (tcp_metric_locked(tm, TCP_METRIC_CWND)) {
+		val = tcp_metric_get(tm, TCP_METRIC_CWND);
+		if (val)
+			tp->snd_cwnd_clamp = min(val, TCP_MAX_SND_CWND);
+	}
 
 	val = READ_ONCE(net->ipv4.sysctl_tcp_no_ssthresh_metrics_save) ?
 	      0 : tcp_metric_get(tm, TCP_METRIC_SSTHRESH);
-- 
2.53.0



