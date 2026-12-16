Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438391;
	b=cK5TpgyeK9wjDvnGG6ONcTG710VpYxTByut78GE2Av05y+2cgW6bujamPLJNvvq+/Lru
	 A31ubjyit4spSNCqLSj99f50eSne6pEwr2ERLCBLmgzI9SlVgap+i/0/XaxL11KCO7KNR
	 MJzOV+4lXylmGxISgfP+BaZc93UwKqziliAEZiata5pUXN/kxfwp8AkYXWEjSYFGWUFQ6
	 J6dhn/OaBATTueEGTasHDCtSUtMwMvbBtuCwqqwHHtwPpPqw8BzMwUlGCQRf+b+dSJTED
	 j59b092gyqPbfhUJx7SFzNL4c7i+ETTV/IEGstytyiGnrYKlIF/zOKB03I6okWWm+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2RuE9e7LnHFcxY+SGgskwHgmQFnkYaSG0cmtBLqyjNc=;
	b=pSQrSmMdGycHBisI5pz5Dzzk7XP3p9KzdhaExumQ3Dbx6DK1KrJhRhDZJCwzZ6FzUZHL
	 5lbRWIGDScahDr76igAe94zV55xckD3IWuSGHpCabIrtrr6+gsBnk4+GTbJqw5SRVxZnR
	 Ok4uazF7DQIDUmRVsxNVNp0aBUCoGiYtDU/GuYYdH0veNpGQ10e08fM2kFFKGKsfqXbSA
	 OaSmGsM2pfvkLKCC2IX2eLJp6iRVCxB+oxWFRGdtfIkQK2y9Z71u/PWGPYzXDUyfBLC+N
	 f1IEzxU/zv/XhEBfpV553uMVjoQc6AqFZTLmTL20PlFi6fIp+9rwqVYhiwrV60YS81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUW5viql;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D38606A31D;
	Wed, 16 Dec 2026 16:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rUW5viql
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97671F00936;
	Wed, 16 Dec 2026 16:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438391;
	bh=2RuE9e7LnHFcxY+SGgskwHgmQFnkYaSG0cmtBLqyjNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rUW5viqltt0b14DSjO6L2rpxX0Q1iePypQMd7rivaDIwq1ESf7qFtlgd61paSnDK6
	 VItcDes8Y5jOxVZ862NOSzoxOJ1T78SbixSBGy5zEFI0iPIKvB6v1XgpRkOJN4Uc29
	 j0QeAbBwcqlOr01tuK7VT9AxRPl3sCVltLJVdp78=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 326/986] tcp: dont let __tcp_set_rto() return 0
Date: Wed, 16 Dec 2026 15:43:05 +0100
Message-ID: <20261216145337.134678860@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index 529e92ce23988..ad7637341e17b 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -835,7 +835,9 @@ static inline void tcp_bound_rto(struct sock *sk)
 
 static inline u32 __tcp_set_rto(const struct tcp_sock *tp)
 {
-	return usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+	u32 rto = usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+
+	return max(rto, 1U);
 }
 
 static inline unsigned long tcp_reqsk_timeout_sk(const struct sock *sk,
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 6f54305b9b853..985dc2f4c0ce5 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1179,8 +1179,9 @@ void tcp_set_rto(struct sock *sk)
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



