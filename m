Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433890;
	b=iopZl928c4WVzvE9nuWXWxT/U7VJUHy24qSvLr8v4ZQYiDFG0gcz02T8hMRFXgpqcDcG
	 AkA9B0EcKG5KqHCiXcR36P0CsD8HROMlHn9bFf58p4eJzi3XjMw/WWotV6rXVW7SVvYyQ
	 4m1228v0E4UEmZbhwKHouXXkGt2S6/lWB4lf88WdFLv+WCwo8AExbkULzKasWUDmT9ZTJ
	 rSnSDsUR45+8jgDJYv6vJrloKwjnkGezB0npY8AvTQUrrtqHVWEJ7MarCiTAMuVCLC4Ns
	 zUxFT8pzw+hCSjFuejpwi6QCcrxCI7sooOvWFNRbP542yxxhBldvs76m7HmtrM0VoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z2JeiMJFpJRHHPi3PezgDArx+ZBa9tKYB3ynMaI8Wms=;
	b=Yy14nwy7zgqBvc2EKK+LOJRvi6luHIu5+zVAhPvKGg0svzKSKqFybvHXmam+gKTqFjcu
	 x9RIXe00hyzQkrKA7gRC82amG3UTbhxDx0mDWoBHTtXneIgH/W+XWo43hrGlHUjlYn0SO
	 X6uwgDv6PLN1xep7eIOvLw+pCZoHczqW8NWKwKs8ZMZRCob7rFNTaP5BbS5mVH/X7K0DV
	 07eO17Q0/cPpvRucdRGZ6d1SJcqXMKye18+NOKIB8Ye7H3q2noJO1zrN93g1o4wAHhbtI
	 SQwRyPYf/rnRHNT+t1f/U9NLjD67Hm9hTPt3dfiJoWbxHLt1bJGfT/bx/hCBwf58WHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCN4SvxY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188D0606A31D;
	Wed, 16 Dec 2026 15:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oCN4SvxY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68FE81F00936;
	Wed, 16 Dec 2026 15:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433889;
	bh=z2JeiMJFpJRHHPi3PezgDArx+ZBa9tKYB3ynMaI8Wms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oCN4SvxYX2Qf3JKXWPgoslkw+NJjD70Gjiso04W8MQKWITXkjZg39uu73PSzlZLjY
	 FBybxmFKl/C1KrW8bhJXINcFqCO5q2ONyQdKXog66npomSYgAe/lmKmWtfGbCFPUY0
	 2qUoj0IuJYG2/q8mt+jiDBUuAW0IaM6Z2tORBUUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0357/1124] tcp: reject RTT samples from TSecr above 120 s
Date: Wed, 16 Dec 2026 15:41:38 +0100
Message-ID: <20261216145351.368643495@linuxfoundation.org>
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

[ Upstream commit 1b91d9c09aa703d19995412ad41f23b8886bc608 ]

tcp_rtt_tsopt_us() returns the timestamp clock minus TSecr as an RTT
sample, and accepts up to 2,147 s. If TSecr echoes an old timestamp,
the sample is the age of that timestamp, not an RTT.

tcp_ack_update_rtt() takes this sample for an ACK of retransmitted data.
tcp_rtt_estimator() clamps it to 120 s. The congestion control gets the
sample unclamped, in rs->rtt_us.

tcp_rcv_rtt_measure_ts() takes the same sample for the RTT estimate of
the receive side.

The fix used here is to reject a sample from TSecr above 120 s, for both
callers of tcp_rtt_tsopt_us().

An ACK of retransmitted data whose TSecr is more than 120 s old now
gives no RTT sample. So it no longer resets the backoff, as on a
connection without timestamps.

Found by LLM code inspection, and confirmed with LLM generated
reproducers on an unmodified kernel. Fixed by LLM, and tested with
the reproducers and existing kernel selftests.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118155144.18393-4-mason@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_input.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index b505fc89f5af9..fb996c7488f12 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -874,15 +874,16 @@ static inline void tcp_rcv_rtt_measure(struct tcp_sock *tp)
 	tp->rcv_rtt_est.time = tp->tcp_mstamp;
 }
 
+/* A sample from TSecr above TCP_RTT_MAX_US is bogus, not large. */
 static s32 tcp_rtt_tsopt_us(const struct tcp_sock *tp, u32 min_delta)
 {
 	u32 delta, delta_us;
 
 	delta = tcp_time_stamp_ts(tp) - tp->rx_opt.rcv_tsecr;
 	if (tp->tcp_usec_ts)
-		return delta;
+		return delta <= TCP_RTT_MAX_US ? delta : -1;
 
-	if (likely(delta < INT_MAX / (USEC_PER_SEC / TCP_TS_HZ))) {
+	if (likely(delta <= TCP_RTT_MAX_US / (USEC_PER_SEC / TCP_TS_HZ))) {
 		if (!delta)
 			delta = min_delta;
 		delta_us = delta * (USEC_PER_SEC / TCP_TS_HZ);
-- 
2.53.0



