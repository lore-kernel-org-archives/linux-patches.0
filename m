Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433887;
	b=nedyYTOBMs2eA7z3cEoaW2hWmP7mPGJSVmXA97KFGouMqKBn/78VabMNbIIlxdS/jdDg
	 iDrUzipFOFMSm1BIJrvxWIIPM8RaihRkE77azzcKYp8lzF7CiPbRrcBc4hyVzr3oUTZSP
	 Q2iFk8rvNajowSazXGHzQrhbepoq3OWA685HkIsK3ZujTAg/cJ2SSoSLysMVhVXKRjhvA
	 eSprObnE0LMV8camvA54opAnOfMtdy6EEYikKj26FUXv7tSh/iE0lGceoU4nDdE37ny3M
	 mJZo2Ys1JiWDX5t6VHramJeKe0N59tL/x/bzCXDP1PntNiZ8RMZBhVPJaZiXQgg1E0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=poeiJzIKPQimTz0aktmz4DrZM0Po6VVX9vXLaLFOFVM=;
	b=dND49GsRFdUHjjJb8HQhTn9qRxBG4Kc7SgZLhuDbqtmwFlcn4ebI/abKVp1nA2Ix5Yuu
	 t8fliYT45bWZBKsaiC8oExbQ0laGBRz2wAFZbI+mVBngv4VZ5gWAEbBuCnRQzUN1RbSqm
	 fBa4FtN4AzGOxivJ3Y8jU9A6i0sFc/ayMTgPOFFhwc5Jx7Cm86OAh7TT6Diiq5S7rd3oK
	 fvi+mITG72EWPFkM0HwQYDW+pwzcA88HaqldXOvuWzkhykJ8uCHHn8TZRrPFV0y2VyS7S
	 yfRfnTmNgaubsp6PHwqfJ+vmGW9GXj4NoPd5658tSmkS70+rsbdWrm7iMZ7pUrK9P2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RSaEGiAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5333E606A31D;
	Wed, 16 Dec 2026 15:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RSaEGiAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A678A1F00936;
	Wed, 16 Dec 2026 15:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433887;
	bh=poeiJzIKPQimTz0aktmz4DrZM0Po6VVX9vXLaLFOFVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RSaEGiAQfjI2QnkOv5CKCPaFs1pYplvH2YrWyax5VI8T4YKmdt37Kdx+AKO+IcTAE
	 62Cm5V0Noyraq+1nSyatPsElYkqhLyAK8YgxfiUVmEGWka2cU7mul9WFaPVlNe8QKY
	 TCMpOGvLnlRtWjFfeIVaPdd9Hkfg0xh671LkDGaU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0356/1124] tcp: clamp RTT samples in tcp_rtt_estimator()
Date: Wed, 16 Dec 2026 15:41:37 +0100
Message-ID: <20261216145351.344070286@linuxfoundation.org>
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

[ Upstream commit fa472d53d9b7aaff384d25f4ca86540d63815113 ]

tcp_rtt_estimator() keeps its state in u32 fields, in microseconds.
srtt_us holds 8 times the smoothed RTT, so it wraps at an RTT of
536.9 s. Samples can be larger than that:

- For an ACK of retransmitted data, the sample is the timestamp clock
  minus TSecr, and tcp_rtt_tsopt_us() accepts a sample of up to 2,147 s.

- For a SACK of a segment that was never retransmitted, the sample is
  the age of that segment.

Samples from TSecr could wrap these fields when they still held jiffies.
The age of a segment can wrap them since commit 740b0f1841f6 ("tcp:
switch rtt estimations to usec resolution"), which took the wrap of the
smoothed RTT from 2^29 jiffies to 2^29 us.

The fix used here is to clamp each sample to 120 s, the largest possible
RTO, in tcp_rtt_estimator(), where the samples of all sources meet.

The smoothed RTT now saturates at 120 s. A path with a larger real RTT
sees that in TCP_INFO, in the pacing rate and in the metrics cache. BPF
programs on the RTT callback get the clamped sample too.

Found by code inspection (Eric Dumazet), and confirmed with LLM
generated reproducers on an unmodified kernel. Fixed by LLM, and
tested with the reproducers and existing kernel selftests.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 740b0f1841f6 ("tcp: switch rtt estimations to usec resolution")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118155144.18393-3-mason@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h    | 7 +++++++
 net/ipv4/tcp_input.c | 5 ++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index bc040942df9a4..c817f0df9153f 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -164,6 +164,13 @@ static_assert((1 << ATO_BITS) > TCP_DELACK_MAX);
 
 #define TCP_TIMEOUT_MIN_US (2*USEC_PER_MSEC) /* Min TCP timeout in microsecs */
 
+/* Max RTT sample for tcp_rtt_estimator(). srtt_us holds 8 times the RTT, and
+ * mdev_us and rttvar_us up to 4 times its deviation, all in u32, like the sum
+ * in __tcp_set_rto(). A larger sample could not raise the RTO, which
+ * TCP_RTO_MAX bounds.
+ */
+#define TCP_RTT_MAX_US	(TCP_RTO_MAX_SEC * USEC_PER_SEC)
+
 #define TCP_TIMEOUT_INIT ((unsigned)(1*HZ))	/* RFC6298 2.1 initial RTO value	*/
 #define TCP_TIMEOUT_FALLBACK ((unsigned)(3*HZ))	/* RFC 1122 initial RTO value, now
 						 * used as a fallback RTO for the
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index e28cb6d2af9ee..b505fc89f5af9 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -1071,8 +1071,11 @@ static void tcp_event_data_recv(struct sock *sk, struct sk_buff *skb)
 static void tcp_rtt_estimator(struct sock *sk, long mrtt_us)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
-	long m = mrtt_us; /* RTT */
 	u32 srtt = tp->srtt_us;
+	long m; /* RTT */
+
+	mrtt_us = min(mrtt_us, TCP_RTT_MAX_US);
+	m = mrtt_us;
 
 	/*	The following amusing code comes from Jacobson's
 	 *	article in SIGCOMM '88.  Note that rtt and mdev
-- 
2.53.0



