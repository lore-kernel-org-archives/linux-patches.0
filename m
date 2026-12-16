Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438402;
	b=rhQJeOAr1jo3YBX6VEFyDjAN8ItZQBnrOxR1PQUUtdEoCrEh27X4N9QRASqegPiWCfvc
	 u92S6yB2GJSmOwrRovyV+zgd0Z1XK3ci1YLyQO++xs326Ns4C8pSgVzVzWVniREdYTZwT
	 MQXcmHCwdhJix2sxusTsFKdbVp+sXQvf923h46ek5fr/IuKKH7T3BFwmbw6hTogETQB28
	 mSRRIYCsNODwYyRFwUDSMKZLn12u+Ak+bVhEI2lFqcrzD6pB3EzgcEXsJbNKypoO2xfMU
	 XViA7+SO+ukZ/zVutzXU9fAi/9N/uRIDJNWys78FOLb96AcuyXsiaeYahqc/+PmKIuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IANYfuJQy9wMdxQh6R7gfR9qNfeQu2zr4G8aDZtQVq4=;
	b=HxEnOGm5zsHaTmNH1eleStcCBBTGRj7/OidEay1zYkKQ5H+BZpaBCHxaWohb4Mbw0+a5
	 DBaYER+s0OE1pK888d12wYj4Y8hv8iZq5XT1z53DBJ4aIGhScvh2VOUQG40xC2bEqZukt
	 GVBxeBkgvoVbMy2Xk9PUX1ttNKH2CN/Q94A0toVnPCEfxZ+8RiPYfHBZUnon7nPhaiZ/Z
	 5boUnRg0AtJLGTGPP4YsJofWiX6eEV5ZOpdKxotmv/0zhGDMtiM0FvgSI0cR4jiHtarr6
	 x78YBsC3ILiN0m9KUlrXDaNc3HWZUhR9TWEwJ+YYoSDRByAWtLvlhW2/hSKr3KaRC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQZ6e48P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B511606A333;
	Wed, 16 Dec 2026 16:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQZ6e48P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE0C1F01566;
	Wed, 16 Dec 2026 16:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438402;
	bh=IANYfuJQy9wMdxQh6R7gfR9qNfeQu2zr4G8aDZtQVq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQZ6e48PF8nURGEnein3UV8+mc51LcoMxj4KiiyyD1oISFulf5E+rOsG2/ah1+1Hl
	 mr/d0X4GAX7Uw1f6B/Lf/edekXv9oOPzr2/582Ffj1SWilUgGdl3555JV3q8VmUUS1
	 T83CIIcnY5Nt3Wa7g+E01lazGQ7vYn8+dcrHKCsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 330/986] tcp: bound the rto_min of a route in tcp_rto_min()
Date: Wed, 16 Dec 2026 15:43:09 +0100
Message-ID: <20261216145337.222669388@linuxfoundation.org>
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
index 4085e28f4273b..d5b48d6d53b39 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -870,7 +870,8 @@ static inline u32 tcp_rto_min(const struct sock *sk)
 	u32 rto_min = READ_ONCE(inet_csk(sk)->icsk_rto_min);
 
 	if (dst && dst_metric_locked(dst, RTAX_RTO_MIN))
-		rto_min = dst_metric_rtt(dst, RTAX_RTO_MIN);
+		rto_min = clamp(dst_metric_rtt(dst, RTAX_RTO_MIN),
+				1, TCP_RTO_MAX);
 	return rto_min;
 }
 
-- 
2.53.0



