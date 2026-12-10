Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912415;
	b=Llmi1aPzVeWjlbfZNFeTX25BVHrLpCGcapsmG9K2hf/DbvdqXiQRDcUT8YeAvDBSGjD6
	 6ncegFKAUh6O/LLjvJIrJSi1TQli9sSEuEnmgafaLRjS4zInhefQDc18aMtEELZbmD0SY
	 0zY27fj33O9JAgCEQpuTbaBPUBBsawgkhfIQ1Lktxtwj3mDS7B/Hubb3r2Odz6nNqlGh9
	 TQPJ06hwwPF3ODRAbttlB0dPLngDJHmWWjXoCvPWrGcTpChMwbrI2p5ldAVr0vwMO/86H
	 B7Y31oVZT7B8ERaJ7ZwCQy3EkrpsjnE1NJo7tjtt3DeyeD1rjJM/jyxp4XnoQ8/pTTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKO7Qiri3bx6Lwbpk+DCRnBXuZmjnZMxBXRFVYH+CZU=;
	b=4CKYsD0a1IpxaTnb7oiUBwy/QM6v65mbjF6RC+b6j7ZxAInrNgfDmcQ2/7aRmzuqPjGO
	 wYLITJ0kk1HyH7jLuKHm1oFe9IbRTHeMwSSrlEPZIpWNU1kkOnbid32ilyOOhWI5BpqTu
	 7Y/Cigaug1iGIcX4FlBGlDvBOhUVi/e5t5nqbuFw/IN1BhEiwswQ1BLa22gDd9OWPdR/s
	 tPoNmIUnOkLcmkW+Y8onCO5bcCuWwQ8u8bnWfw09mUXSfPGs3JrnIHIUiW7hdK+3Ccop7
	 4sjl9N351MdrneZf8u/0pw79NMkyD7tcr6XTTc+zMBhgfvcM8QTP2tFt0Bs7GXBcINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1IUGBKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C5606A331;
	Thu, 10 Dec 2026 14:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I1IUGBKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8431F00936;
	Thu, 10 Dec 2026 14:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912415;
	bh=zKO7Qiri3bx6Lwbpk+DCRnBXuZmjnZMxBXRFVYH+CZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I1IUGBKuVnoBOCedlohmY24PJYaLslXbsmdJyGNkPbj522V8KYkVm1H/63ZrZZwjY
	 812xVuIAmduOm1X+YnJ5MgCx0pbaSY7qO1XICeiMbA5LXSfZGPn6KbXiYIBPvyV/OZ
	 vAJZitOHcJI2JX/JH2beGoTwow3KNm4VcJeNNy2s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 305/588] tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
Date: Thu, 10 Dec 2026 14:36:17 +0100
Message-ID: <20261210134039.873298633@linuxfoundation.org>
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
index 5a83f09cdbd7d..e6ea4fa961182 100644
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



