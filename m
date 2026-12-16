Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441224;
	b=OR3JFL/8BjLv4L75PAGjiQzlHowe87D3pfjmg1YlXnO2gbAivjgXte+9QTB/3qoR9EHc
	 4Houq/qheqq9ulc7zQ5ZzQ94bw7zR7uD+OLUD6G8f1Vst6eSMPbDt/qnyzQluzMHHelrk
	 v8bAJqwAcr87eUX4d1dAk06hnBEyp9elYv/KIFu+zdU1H6PZpWDYGePWh9sKRSjfiRjQK
	 JJbn/HDACO78w2JlQFvQOJPHOpL51kY1794k1vvTIyKHJZk3BdpLkiA5Vx9plOyQQRzpi
	 iVl2vhuraxNt6dIA/9MtKqAb9gixWQoOh87I7lnVuKun4xsPID1Ub/DNljT1Y+I821g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QoVUVs1+kdn/NFnQCzdOiCyqg46b8F8O7XrhKHKtGHg=;
	b=Uot1y72+9diYjf8jYj1kg2R5bl92AsxIu47FHR0oCCPDqlst3MJ/AULtJ9uoH8zBFIfg
	 9s0en4Mtnie8ZW/4Yk7hHtVLqPUrJ+WvSjYzKzqM9r3/bbuHk/3IRNs26Pkfr2d7eAZe9
	 G9ZsP6AviGlB/BM1soE2NZK9HK7N2xNmTEvc/gcsvcGAAmb5XrmrU58KV/3RN44vGXoYC
	 m49Hpc4d5kGAm7cKcVqW7D0dOBlyCczLTjV5uD8LV2JJDoVJJfkx6AId/HG6+/PbjFzeJ
	 H98h0lZG7chf1hanYKGcMzBcFw1xdCJsnaS1x6Dj+9ro6Y9S8c1jYyQ0HaY+hpv3Kvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hE9TqBaN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF888606A6AC;
	Wed, 16 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hE9TqBaN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00131F00936;
	Wed, 16 Dec 2026 17:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441224;
	bh=QoVUVs1+kdn/NFnQCzdOiCyqg46b8F8O7XrhKHKtGHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hE9TqBaN8XxRlXDoHdU2Ij3DFwV/RpYjnUheCQfjQ1O/0rl4/eaR198OmLrOV9mcJ
	 ENHHTzCzSjYZ742dmmbh5m8ju3s51qaMZbniTQrXjmZ9KP7/4SyQ5wGfx7ScUnevuD
	 mxPoMQv3nOj+M4Sqw7EnqpKc2cLbsI9MsSFIZ3ZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 310/747] tcp: bound the rto_min of a route in tcp_rto_min()
Date: Wed, 16 Dec 2026 15:46:20 +0100
Message-ID: <20261216145314.307559212@linuxfoundation.org>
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

[ Upstream commit 314b35c8173cb5726ae4c3dd401d982e16de9482 ]

For a route with a locked RTAX_RTO_MIN, tcp_rto_min() returns the metric
as it is, and that can be any 32-bit number of milliseconds. All other
ways to set the minimum RTO have a nonzero floor: the tcp_rto_min_us
sysctl, TCP_RTO_MIN_US and TCP_BPF_RTO_MIN.

Both ends of that range give us trouble.

With an rto_min of 0, tcp_init_metrics() can start a connection with an
RTO of 0, if the cached RTT is below one jiffy:

    icsk_rto = crtt + max(2 * crtt, tcp_rto_min(sk)) = 0

It sets icsk_rto itself, so the lower bound in __tcp_set_rto() does not
help here.

At the other end, tcp_rto_min_us() and the sum in __tcp_set_rto() are
u32 values in usec, so an rto_min of more than about 71 minutes does not
fit.

Clamp a locked rto_min to the range from one jiffy to TCP_RTO_MAX in
tcp_rto_min().

ip_metrics_convert() could reject these values instead, as it does for a
locked cwnd of 0. But a route with "rto_min lock 0" is accepted today
and mostly works, so that would break existing setups.

A route still shows the rto_min that it was given, while TCP uses one
jiffy or 120 s.

Found by LLM code inspection, and confirmed with LLM generated
reproducers on an unmodified kernel. Fixed by LLM, and tested with
the reproducers and existing kernel selftests.

Fixes: 05bb1fad1cde ("[TCP]: Allow minimum RTO to be configurable via routing metrics.")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118155144.18393-6-mason@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index 44fce87431633..6855450a64941 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -788,7 +788,8 @@ static inline u32 tcp_rto_min(const struct sock *sk)
 	u32 rto_min = inet_csk(sk)->icsk_rto_min;
 
 	if (dst && dst_metric_locked(dst, RTAX_RTO_MIN))
-		rto_min = dst_metric_rtt(dst, RTAX_RTO_MIN);
+		rto_min = clamp(dst_metric_rtt(dst, RTAX_RTO_MIN),
+				1, TCP_RTO_MAX);
 	return rto_min;
 }
 
-- 
2.53.0



