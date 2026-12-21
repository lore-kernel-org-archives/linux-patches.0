Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869284;
	b=nOers1gwX7UrxqioNiUOVkJ6hLrqwKt7uTuJhKyH1xqR1cn9HoRBiOJHHi6rS0O9VgJp
	 5pAlvc/z3b8ua+qx9mzXmSQY/pOT4bXlw8/P54p2C2zAjPyUq640uB12rveCNH1Tgjgrt
	 aa/ynw6nyYxEEUbQDhfF7m8R/X4ofTVe04reISq1CWzuKRSlm2YjOTqzZ99LeRPU/hC22
	 DE7qyDD15u0Huc9KD2BJj94Ut7k4feehcB5dAECDk8bJjyT6v8GN6LCfikQht32lwCSRs
	 UKixlSQcrmyJFOJiEZOg4E+v6ENn2YA8Ano9BKz0Ac4njO0rzVEmFKrwd7BpSbBjONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AFVgLK1xkPzrbCQ60pocwkU4Cq3Nkza+FJgbNcMaVqw=;
	b=39jbqtrX3ANHm72qOXFy8qwDMbi/4MWmcs64Wqlq/NS9c8Cv1JehJgvPw5oXAqVoFYTv
	 ywybjsppHI4c7aZCH537wF6Jn9bRGqh5FhVRI366Q5xBDKV9O52+zTVHjYSRZfixAlTD/
	 hZPPUK2FptnYG3Oq25DZcpNwTGP+Bja2oDRuMM9rPGAP/nxYXi3SNbukZY/gA8yr7dAoY
	 JZBW2OC5Ne7kqhCSpSjIRfnSBQiOYvGsKiNVwfm3c7OkqvuByh2Aj9KcxXciaFZ4jynsX
	 EcTFFBv7WdAIa4esCZzRDIRvh6ry0quTbgJ2OOOqyOvAuLVDG/pvha6qtnBeLoxiAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RlJH7HOC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBFD9606A31A;
	Mon, 21 Dec 2026 16:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RlJH7HOC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38AE71F000DD;
	Mon, 21 Dec 2026 16:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869284;
	bh=AFVgLK1xkPzrbCQ60pocwkU4Cq3Nkza+FJgbNcMaVqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RlJH7HOC3SoH+ZZsej+uxVWbavyecW7vDSaBGasjgNBezR+x4MH8jWtN/WB/TbAhI
	 zivkePbmxmNGUTLz6U11IFW6JkLVJW5izQt42blhZBy7edLNnVutG+XZJA8es2h3Ch
	 qVB1+XaTNk1S44b7vflOtlnyOg3Pvtpn3g12ssIY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manas <manas@hacktron.ai>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 335/359] tcp: fix divide by zero in tcp_rcvbuf_grow()
Date: Mon, 21 Dec 2026 16:53:55 +0100
Message-ID: <20261221155113.805662213@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 484e57d2728ce26614e362891e2567e84245eab3 ]

Manas reported a divide error in tcp_rcvbuf_grow():

  Oops: divide error: 0000 [#1] SMP DEBUG_PAGEALLOC KASAN NOPTI
  RIP: 0010:tcp_rcv_space_adjust+0x352/0x9e0
  tcp_recvmsg_locked+0x1c72/0x2e70
  tcp_recvmsg+0x28f/0x780

tcp_rcvbuf_grow() divides by the previous tp->rcvq_space.space value,
which can be zero. tcp_init_buffer_space() initializes it to
min3(rcv_ssthresh, rcv_wnd, TCP_INIT_CWND * advmss), and rcv_wnd can be
zero at that point, for instance when TCP_REPAIR_WINDOW was used on a
socket in SYN_SENT state.

The first recvmsg() copying data after an RTT sample then crashes.
tcp_data_queue_ofo() calls tcp_rcvbuf_grow() too, so the same division
can be reached from softirq context.

When there is no previous sample, assume the sender doubles its rate,
instead of dividing by zero.

The report does not state how the issue was discovered. It came with
a C reproducer (connect() with the SYN-ACK held off by a socket filter,
TCP_REPAIR_ON, TCP_REPAIR_WINDOW with rcv_wnd == 0, TCP_REPAIR_OFF_NO_WP,
then send/read 48000 bytes) which needs CAP_NET_ADMIN in the netns and
no kernel modification. The reproducer kills an unpatched guest at the
first read() and runs to completion with this patch.

Fixes: c3916ad9320e ("tcp: smoother receiver autotuning")
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261216123615.208371-1-edumazet@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_input.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 9cbdbabbdf0f6..92d3dd1266393 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -940,9 +940,12 @@ void tcp_rcvbuf_grow(struct sock *sk, u32 newval)
 		 * but will avoid sk_rcvbuf inflation and poor cache use.
 		 */
 		grow = div_u64((u64)rcvwin * rtt_us, rtt_threshold);
-	} else {
+	} else if (likely(oldval)) {
 		/* slow start: allow the sender to double its rate. */
 		grow = div_u64(((u64)rcvwin << 1) * (newval - oldval), oldval);
+	} else {
+		/* No prior sample (zero initial window): assume doubling. */
+		grow = (u64)rcvwin << 1;
 	}
 	rcvwin += grow;
 
-- 
2.53.0



