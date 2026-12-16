Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433884;
	b=BiCxfEj/ZU44NbQq4jAlBWDKtilvfwdqD0HltnvclUoqiMEI887oTOzDnX2t5Mh+zcwt
	 sIAYSom5GsodGmXbsN5heGw4/wdFxJUDIzQNM1ZsdeszaIeYnsjPcW2Y83VYOBIQgRem1
	 6/j1ZVpTBxIqhLah2TC1X+kETZ2kC0a/moNZ1CZN4eoS+cpzgt5yt2c0DpaXSvRFGgMyb
	 BBtG1liKN9prQQVKFYin7TFO5IlFgZnyrzu0vDyhi4MYhLBHWYLUOVphNfWPCjzspPegH
	 8ld7C15CUtuxFZ8X4k6zYrTKiw2ajO6CGSqYHik+zSsswWhMpIPjiBtO1i/h1Q7Hv4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I84LyUbBfcGATcjjeVyMfnuiCd3TLG0RSxgMMzzqSGI=;
	b=TL496ThXSZ61/Hrrb7XQjkF2Q3FCU90TwSzMcMHEWaVfT7/TWthPVFkW8SaataUmVuKM
	 CrNHznEb4rvsiztGck6DpdLFGK1Hp+0TJk607HNaC51sUn698Q5gnAsI7BoMU3ANwtR7z
	 vqqcerO4NmABFFg85QFaUa3HfwMMj4DugfmxSHHhMVgeTvLot8TAyDCY2H4nQiR3GJbCw
	 xGo4kXqCKOhWNnT66FIIV56zMdN7GeS6gysEeSflktdKvoJji42LdDCestXzWx/hm+ts0
	 wOlrc1vtG1UKN0CByYdR3FVBJOhddXo8U8ZvNJdHU1qOKaDPXcs5qQB1pE6HHwOH/jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYaU+8mD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A757606A31D;
	Wed, 16 Dec 2026 15:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYaU+8mD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F5A1F00936;
	Wed, 16 Dec 2026 15:11:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433884;
	bh=I84LyUbBfcGATcjjeVyMfnuiCd3TLG0RSxgMMzzqSGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uYaU+8mDT8nsSyEdMhzAxNTR1WcWRVjaGM/N94CO4gTZvwmUxE7JBlk+/EhlL6Aw7
	 HRmcdkUByAqGsES5Ype1BPPiFIHujSk5ReWyxs5n5feHw/yomFtcE82ZrtC+33eRlY
	 /avNOf8Wicglo3/82YmbYWvrUnE+6f+s78iwqhKk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0355/1124] tcp: dont let __tcp_set_rto() return 0
Date: Wed, 16 Dec 2026 15:41:36 +0100
Message-ID: <20261216145351.317555757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 241cd5531124e..bc040942df9a4 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -878,7 +878,9 @@ static inline void tcp_bound_rto(struct sock *sk)
 
 static inline u32 __tcp_set_rto(const struct tcp_sock *tp)
 {
-	return usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+	u32 rto = usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+
+	return max(rto, 1U);
 }
 
 static inline unsigned long tcp_reqsk_timeout_sk(const struct sock *sk,
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 7de019ed140b8..e28cb6d2af9ee 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1194,8 +1194,9 @@ void tcp_set_rto(struct sock *sk)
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



