Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441221;
	b=DF5XbDRCIerHhLHNqm3k8VejIKjkrf+xCL0l+qJRFwciS3QoJOBaR4hvjimfbQ8Z2LB9
	 PgLKul54H7s/32nkm9MdJ4hD1YT4oa//ullsg6/53XszaQdXRIv4aeLjoo0Nv9Qk22v5t
	 936WVgHtG+KHVoJCW6xJedvckGKyvNN6b5/ZRTTU+etttVgPgMZmPpO2bN9n3HsydUhfY
	 9i/082ToXiUKfiJ2QuJSbicyHalhIWznbaCtB7bgC7ohKCCp16qa9kA+A15qbLxuidT7B
	 AaFB3SNMj85S3MIJRU3ktgXqMyYO6nrI9Qto2MfsFNLXVRtLdhZ+k4YHch6yNPZd8kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P1PeE0ayKGSRwc0kelka2ILZDC998pW9UwGZrfIxDAI=;
	b=etm8+OcoIF/sKHNNML6m+0d5l0k4+V9aOwr92OGwv+++lyqacSn4fHJRCBf8SfDMBfUN
	 DG0ivzdamRERoH3Igd2n1qDFt8549k0u07neciSbR4Q//D1HZbRtCI8Vy64xfeH+Q9itB
	 Jzo5BQaiAGjGMBurolfuD+qwQAtpEtsLp7NqmXRaLaSGtcxzzpkmv9YridGbO61M3JBRg
	 Q0c8YyReF2ofpO0Z/jBsVJeZHz+OnVT4YkQUfW1YJRyk3EZLIuIz6iv5n4a2sac2ICU7R
	 xqUaNvouYOWf/XBFnpUOmrAg48U+F9+ANf0y45s5UsDok67Vbl/vX9T+gcyRAzy1X2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3Y+ebxn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77B7606A337;
	Wed, 16 Dec 2026 17:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L3Y+ebxn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9CE1F01562;
	Wed, 16 Dec 2026 17:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441221;
	bh=P1PeE0ayKGSRwc0kelka2ILZDC998pW9UwGZrfIxDAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L3Y+ebxnsx6yTbdQAs/D3tFNDT//AUYfDDNyMXXx5lykhLDpQNQnYHsvwThHpjm+l
	 YZPev+zL+d6immbx7A5uUlKWEBN9OamhTrwbqRMsi73j826iOsTmu6YU+orc1sLKLB
	 JQoWk0Jqmfb9N6zOPHruVGDLBrs8+wTcqo3S3GO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 309/747] tcp: dont let __tcp_set_rto() return 0
Date: Wed, 16 Dec 2026 15:46:19 +0100
Message-ID: <20261216145314.279452622@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 7e71c03f16877..44fce87431633 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -774,7 +774,9 @@ static inline void tcp_bound_rto(struct sock *sk)
 
 static inline u32 __tcp_set_rto(const struct tcp_sock *tp)
 {
-	return usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+	u32 rto = usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+
+	return max(rto, 1U);
 }
 
 u32 tcp_delack_max(const struct sock *sk);
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index a0e6563e82351..1ad95e2999087 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1008,8 +1008,9 @@ static void tcp_set_rto(struct sock *sk)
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



