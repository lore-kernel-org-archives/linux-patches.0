Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438396;
	b=A8QgcRtjoUeuE0FFkKCh2GzLK/eFyabzykcebrucSBeXuOdOCwZZF+3bWb+gQdjhntR8
	 G0QPnCWMFMu1+OGE5BzshT47HSNHpveHHMjogHb8zbWVzFpXdhM0+k+aqMnTWsvL0ECaf
	 UbGTVE8AOwg9Xk51ow5dgb7Ss7EKXmOlyjvJ6iWlsjk6noKTiAJIfUKJQncdYObAuJ/cK
	 +PlvtJEV5IjlVVgJ10GPlozP93iy5n5uW7Q0E/tLvfSyS4MZCNxoxczQcvm1v4JFh0k0K
	 twR8JsaA7kWm0bi11qWhfjScVCVW5PmphP8QB2GPIfQjIbkB2ZhpoJtHa4CdczKYy0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TYrGgDt8y8aSPbNPywMJQhk5vWLlUppZIfX8czn68V8=;
	b=lluCSs4wXaCDtfJRfqOXUTyRn0Z4YYtjrG1qMpntsrvkTKu9+1KJ19vlnjkDWNzJowSD
	 usqdl2MbzTZQ8w1LqDTUB0HYWu1rU2k8nrGK/xq+LrIs/dNccJnZxSVaUkWrtBCSNdB2C
	 j/Qvtd033TdHDouI1I3JJX18eDjZZJPsI1wYC9YVOmFEgWFN61mE0SVnan2vubEy5Blld
	 61ieSI95iW6iIzzEKormqbkXds8Gmf0e7xrEayDi3u90vGovqXCSaW/rNWmBlMifq1uyi
	 9bV1vRAvE9ii4YFcAO7cn3MjoWOmdepdBhhHzGLWt3KLxxBJafC5sGrmYwPI2UHgyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SReW+mKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3440606A32E;
	Wed, 16 Dec 2026 16:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SReW+mKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360BE1F00936;
	Wed, 16 Dec 2026 16:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438396;
	bh=TYrGgDt8y8aSPbNPywMJQhk5vWLlUppZIfX8czn68V8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SReW+mKheMLprDcPhHn5WgHOb/avEiZt+q1y6ZkzSCeBZSY9GRw9xZa7AAgJHahPa
	 2uU6e6Web2npTAd/fxuQxUwqHFr87xobHvSbPAv8oB/RK2bgxgkWlNOX47+XhJTubt
	 2MV1BOtsmvINS4CwoJf1felEc0nZ07/n0FQ9PUdk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 328/986] tcp: reject RTT samples from TSecr above 120 s
Date: Wed, 16 Dec 2026 15:43:07 +0100
Message-ID: <20261216145337.178867242@linuxfoundation.org>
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
index 8167735b255a7..f143ea3b8a826 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -875,15 +875,16 @@ static inline void tcp_rcv_rtt_measure(struct tcp_sock *tp)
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



