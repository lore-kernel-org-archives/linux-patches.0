Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443133;
	b=cE4zXT4g0RLOpDTEPkkdEThjTnKXjwagvlzPXKB2pBDnlOFKAzUrGJAWMR0b4VRKw8nY
	 k7Skf7SyiOHYJvnh9XQL3pY/DrwocMhrVi1HCdeAYSpyOkyBTquU7hclUe5I+qxyQxj3N
	 OCHYmGJQG67QjRmVAqTbvBv0nToYyc1EE3LGqz8VfxqMVc/x9pkBmqcW4XTg7PX/5t4cJ
	 WQUoaGT6zVWyfKOXX88tw69ToBSeBSR3iNB8T+QuSimetcHMU971K/K/2LeGVNruj4G/s
	 UmjL1gY8igJRe6jKfwrmbyK4leX/suFs5doSoKpj9U7utH6H20oxluybDGtb65U/wuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cq03ay5BskJBqDW06Lhtc5Fcr4bhMJEb9xpw9QJoPxY=;
	b=K3MEh70YKtHy0xvs127naes9UEP4Syl3uIT0p9U1kjCFOJ0b53myc8f79hnKdQcEvZ9P
	 HyErGZrbmK4/w3A9SsPS3vcybRGiAv5kdw/LcBQq+8Vs9LJxsF8HJaUVB97Xq7ZopnjUn
	 DCftRHIIGl94dKcYP6QXAdjOLyk6vsdOTTROG9eHmCI/nEBhH7bUdXdiTDBfC/mJUT8/g
	 5eFe0SgBS+7ccRn+qPEcaqdTXU4EuBS52s/8ddfwfJWRBAIeIYnz5G+ZzcPIMgAFv7mlb
	 Z6bjU0QDUn/Tcb+3Exf+OGRaGcjTUIWNrf+22+35bqMxszlnRLnVZmG81+dt/2yaGuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EMrYrIRK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8984606A31D;
	Wed, 16 Dec 2026 17:45:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EMrYrIRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231511F00936;
	Wed, 16 Dec 2026 17:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443133;
	bh=Cq03ay5BskJBqDW06Lhtc5Fcr4bhMJEb9xpw9QJoPxY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EMrYrIRKaX44lOrhoEdjZK/jOA3Q3koThPxrd7yYcc8SzJUO6W4tuDsmq9gUGaE3v
	 0jn/lcJa/dLjjYlMkSy2HBNj5HRDdHLnpgtzA5UjnzMT+FlKE0Sg4IAyVQ/Pw/EEWr
	 FSaYiOxJWl+0SW+P/jg2pzooeQrXmRu7v5+Rl4bo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 244/631] tcp: dont let __tcp_set_rto() return 0
Date: Wed, 16 Dec 2026 15:47:00 +0100
Message-ID: <20261216145300.609985046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 5d2a5ad0367725f2833bbfcec25aae1e69d71ba1 ]

tcp_retransmit_timer() backs off by doubling icsk_rto, so the backoff
only works if icsk_rto is nonzero.

__tcp_set_rto() adds srtt_us >> 3 and rttvar_us with no lower bound, and
relies on tcp_rtt_estimator() to keep rttvar_us at tcp_rto_min() or
above. But tcp_rto_min() returns 0 for a route with a locked
RTAX_RTO_MIN of 0. A first RTT sample of 0 usec, which usec TS allows,
then gives:

    srtt_us   = max(1U, 0 << 3)                      = 1
    rttvar_us = max(mdev_us, tcp_rto_min_us(sk))     = 0
    __tcp_set_rto() = usecs_to_jiffies((1 >> 3) + 0) = 0

Keep the result from 0, so that the backoff recovers from any state of
the RTT estimator.

Do it in __tcp_set_rto() and not in tcp_set_rto(), since
tcp_ld_RTO_revert() uses the same sum. The third caller, the linear
timeouts of thin streams in tcp_retransmit_timer(), already clamps the
result to tcp_rto_min().

Found by code inspection (Eric Dumazet), not reproduced. Fixed by LLM,
and tested with existing kernel selftests.

Fixes: 05bb1fad1cde ("[TCP]: Allow minimum RTO to be configurable via routing metrics.")
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Link: https://patch.msgid.link/20261118155144.18393-2-mason@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h    | 4 +++-
 net/ipv4/tcp_input.c | 5 +++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 4bb1439d68fa5..2fb24682ed256 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -715,7 +715,9 @@ static inline void tcp_bound_rto(const struct sock *sk)
 
 static inline u32 __tcp_set_rto(const struct tcp_sock *tp)
 {
-	return usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+	u32 rto = usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+
+	return max(rto, 1U);
 }
 
 u32 tcp_delack_max(const struct sock *sk);
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 2de273802b433..f8cea2444c291 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -990,8 +990,9 @@ static void tcp_set_rto(struct sock *sk)
 	 *    with correct one. It is exactly, which we pretend to do.
 	 */
 
-	/* NOTE: clamping at TCP_RTO_MIN is not required, current algo
-	 * guarantees that rto is higher.
+	/* NOTE: clamping at tcp_rto_min() is not required, tcp_rtt_estimator()
+	 * applies it to rttvar_us. But rto must never be 0, which exponential
+	 * backoff could not leave: __tcp_set_rto() takes care of that.
 	 */
 	tcp_bound_rto(sk);
 }
-- 
2.53.0



