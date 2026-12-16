Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444777;
	b=fwg9TtvHlWzVI/y2Sk81W18QfEs4WDCtYeQLjnOjEfjeyOcs6360Y04nuT6hR9Fsise9
	 Xs8BSsH5yvF5T6D2WtIoCpqJBtNX82cuFZvgoela8sKNxDbjfus1c3eYQ1HmlldhbFBQi
	 A2gRj/86WICEFzdsharMbv8NbpjOnfmFFRqGJTsh/alHUmaGmqY4oRzJkQnrkbVf1508K
	 P6F8SO/ZRk7avZNx8mrhRYadKgiMt2D8xdPPTvyT8HNq406WBMVZaK8mX+qS4+GpIUVaS
	 PQpnWKudJ74d6eab3ps1mpPhfy07MnMCvruV2bNjtAcNKj5bdJgkgFIQ9Rd8sFngDfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w6I2jQ7JAw3t1bSKH3WizrBIOl0As3okNqkMGB/aWjk=;
	b=hdx2v/OeUJ/V8pyLYKo+yD2uZmKMA44Uya/FklarYMMVE1dWo1l+CqDKlFC6st8630DC
	 XSD6geIXkeH5JHRFWwAweZCHq2wKLzM4QxeB6+gBk5xhMjnltXBk8tf00Z08qY+hgm5WX
	 4THvI6pXOv1a+9N115aVIwTfsMkBzXqAGEKDA4c7bRQ4BHBB6lXrnMLIWhPcT8t7dRZxa
	 KhhKpPr6MNQ1Ccq6D/ZQ+G23iIA6LvjTJQKeW9JZiLFJINoCPSGNGLGu/BLEN4XWjYVU8
	 4sL2h8EsdOh3I7iieFGVXUisTl/2a6utkwt5bm7zcqLYBBSfAne7h/oWGTXC7LgVCcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LMhdv3dI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F61606A337;
	Wed, 16 Dec 2026 18:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LMhdv3dI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1AF1F00936;
	Wed, 16 Dec 2026 18:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444776;
	bh=w6I2jQ7JAw3t1bSKH3WizrBIOl0As3okNqkMGB/aWjk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LMhdv3dIagqO7eg+PsVT6ov5Tt/PfmfNhstB8aQuCsRu8PCuEIYEiA5vAHN8Pyf6D
	 UaPLjUIrh4L68lQ2FNAwhWnxHjqbufERdMYrEfJcyjkgRTPTUWgGOrWMmX8ZXf1t0q
	 sDd361kxceHZi+Ur7UrtnHxhNmCk7D59xGt3ECFc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 227/540] tcp: dont let __tcp_set_rto() return 0
Date: Wed, 16 Dec 2026 15:48:04 +0100
Message-ID: <20261216145252.558719536@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 19782eac94b65..a68f68a0f6fbf 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -724,7 +724,9 @@ static inline void tcp_bound_rto(const struct sock *sk)
 
 static inline u32 __tcp_set_rto(const struct tcp_sock *tp)
 {
-	return usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+	u32 rto = usecs_to_jiffies((tp->srtt_us >> 3) + tp->rttvar_us);
+
+	return max(rto, 1U);
 }
 
 static inline void __tcp_fast_path_on(struct tcp_sock *tp, u32 snd_wnd)
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 45eeaf082ca84..a12b9d9373088 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -972,8 +972,9 @@ static void tcp_set_rto(struct sock *sk)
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



