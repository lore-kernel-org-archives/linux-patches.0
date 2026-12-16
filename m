Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443136;
	b=5Y9VzwHqIweq8oFZugqcyE3Uh0iWVbR6MMd7sDiMJZtgLY3RFOrZZ9ouTpOfkzUzxaSG
	 rROZKhqo3pgB8zHmEbZE3sI3g4eTbCS6S7988+rXCwe/5lsOpHEE3fv2bUKlsnN3rSjqd
	 dDp6TOlPzeYIPDP72UVdLsbDG1wpkpIuG1r/PbpG1KYAU1H+gJyKYfvsiOh798fLysjz7
	 rNmwbQbLcvwJGs0SYdq23lDb9phWbNh+ZgCfpLuMXku9qrD5vzkr6Fs2g/ZN9ZqYDcVa8
	 MkNt/HSvDitqWnv2bx8cKrmRXZKkL/+pZoHlhd9A5OsUlgzQlXEGPHVyRN+9yBrnd2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gfv0mrB80EdX96F41INugnhnCpIC1kwgtv38/K032ys=;
	b=DuUms5+RxqEGwb4L2VlYF+vtRe1t3lSkHeP9no9ng067nrxa9vBY0wD9N4MLeWAON9ng
	 UHSr3cw5M6fQDboBbLBn3noQ7+TQ9RgJHYvrEewnKOyTaHXwNyVgElhTAdDbSIl14p0ma
	 urZ4y1gLUc22kCdS2l0ZLPbQIS/C0fw2RNR7cXUDeOwy0eIswM1Von46dNV2JwiAG6X7B
	 HMcoMZicspRqLXHqDEubDy1BSYWvNtE0Kv1SJBKn0BCOGDVv2XANaGU4zeu3W9sP3p4Jl
	 rG/tGk7BguDtb7+bjtY6fyItF8oe7PVqivGhg+vIUB4qOWQB2vL7Ho5IgJs108ScThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i4W8xsh9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0FE606A31D;
	Wed, 16 Dec 2026 17:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i4W8xsh9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27181F00936;
	Wed, 16 Dec 2026 17:45:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443136;
	bh=Gfv0mrB80EdX96F41INugnhnCpIC1kwgtv38/K032ys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i4W8xsh9tkCvfdJOaHheYCgPzdgUtETDv44RwJZVk/enkiRa5ONPMNjMBfjVSPFOZ
	 D4hYG9AAsR8MfthLeUexxfvs9u3lffK2AskTBrmOCmVjfWaSh0hY0aAC7+/O7PvMZE
	 8pwotXRfB0ZJjsk8WRSV0WyoYcpHZM0bjxxqASBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 245/631] tcp: bound the rto_min of a route in tcp_rto_min()
Date: Wed, 16 Dec 2026 15:47:01 +0100
Message-ID: <20261216145300.634840437@linuxfoundation.org>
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
index 2fb24682ed256..09bb958a35482 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -729,7 +729,8 @@ static inline u32 tcp_rto_min(struct sock *sk)
 	u32 rto_min = inet_csk(sk)->icsk_rto_min;
 
 	if (dst && dst_metric_locked(dst, RTAX_RTO_MIN))
-		rto_min = dst_metric_rtt(dst, RTAX_RTO_MIN);
+		rto_min = clamp(dst_metric_rtt(dst, RTAX_RTO_MIN),
+				1, TCP_RTO_MAX);
 	return rto_min;
 }
 
-- 
2.53.0



