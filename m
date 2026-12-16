Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433893;
	b=5DJl/aOU7LBB025Y1XDaGye15NSmpMSb3TZmtV92eO2kz8tNDkKTwhW7dqvaEQ7tb460
	 3CUQw8TCxQ/jSpB5LUb05QdcRMFRCi7pji4mTiieEaWBD2wjYHygJlAdN1NIgQC3IRp1B
	 GIFChG2oLM2LYgbw4UOOLWhiul2ya/SaR6vlOeISuCCXkflTwoK2qczzLcLwXz8q7rOLN
	 Gf8oFE3zei1x3kXsqrXeaD8tngtawpE/oIaAQAr5HiXG7QNfOG9y0G1sF59CAx4Kbvj5N
	 m+/u1pGJcJfPqSE4cJOdYfUalhosaAS+PKBhn57ygf/i088kGzDCPMI1lGlsKWdy8HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x2txu2jpkXRAgNNkcdcpDkMa90rJQMMCQKMSrVW9b7k=;
	b=b3M5t9hd3cNTEHJCoRTDsurszXFSrhGOZw8y3yGez9jVMVr3siOMpjSo6EzBL8g3Akqw
	 iDVWG7yy+num/tf6QxLOAGN1+MthQB/lcBNAZ6vbSQ9hRFO0J9r6+K7s39wev3Z5+2XSN
	 GkUKr+vLam/KgfdoQpj57uL5SSEOxJJUWt2yGRTg4nA6e1oRNcBv+BR3k6FcQvf49ywGZ
	 V1gt/4LXgeS45Q+hFaLEY9vAnGEmOKRigZSulYadnujvO4Ad9BTSBzhdY40VvOra5txDc
	 PAsRdADRs/InXak1HRq+DcetRn+BerOr6CeHEDvWJs7n5of5pgKA2ATiBcYKPDq+axw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tkI/MtNx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB24A606A31D;
	Wed, 16 Dec 2026 15:11:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tkI/MtNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FE311F00936;
	Wed, 16 Dec 2026 15:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433892;
	bh=x2txu2jpkXRAgNNkcdcpDkMa90rJQMMCQKMSrVW9b7k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tkI/MtNxcpObvkNVYYXC+8ray2rmGZNtLeD+9LUduG+maa905zA/ABB/uvBOj4rCn
	 27vWaPyTGPlDGr4WaIedyOvwiCYMb6hjVLRixCAd+08yN1qi0/SNoGK77nVIkOcSq8
	 ahK/+GfR0j2i1zSXs5zE0pXCHIMfh1M2YHwyJAwc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0358/1124] tcp: clamp the samples in tcp_rcv_rtt_update()
Date: Wed, 16 Dec 2026 15:41:39 +0100
Message-ID: <20261216145351.392853994@linuxfoundation.org>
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

[ Upstream commit f22d5042faa6b03df9586074e0322db60973933b ]

tcp_rcv_rtt_update() starts with sample << 3 in u32 arithmetic, so a
sample of 536.9 s or more wraps.

tcp_rcv_rtt_measure() can hand it one. Its sample is the time the sender
took to fill one receive window, and a low rate flow can take longer
than that. This caller only looks for a minimum, so the wrapped value is
kept whenever it is below the current estimate. A 540 s sample ends up
as an estimate of about 3.1 s.

Clamp the sample to TCP_RTT_MAX_US in tcp_rcv_rtt_update(), like
tcp_rtt_estimator() does on the send side. That covers both callers, and
the smoothed estimate now tops out at 8 * 120 s, which fits in a u32.

Found by code inspection (Eric Dumazet), who also suggested the fix.
Confirmed with an LLM generated reproducer on an unmodified kernel, and
tested with the reproducer and existing kernel selftests.

Fixes: 645f4c6f2ebd ("tcp: switch rcv_rtt_est and rcvq_space to high resolution timestamps")
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118155144.18393-5-mason@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_input.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index fb996c7488f12..9cbdbabbdf0f6 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -830,7 +830,11 @@ void tcp_initialize_rcv_mss(struct sock *sk)
 static void tcp_rcv_rtt_update(struct tcp_sock *tp, u32 sample, int win_dep)
 {
 	u32 new_sample, old_sample = tp->rcv_rtt_est.rtt_us;
-	long m = sample << 3;
+	long m;
+
+	/* Keep sample << 3 and the smoothed estimate within u32. */
+	sample = min(sample, TCP_RTT_MAX_US);
+	m = sample << 3;
 
 	if (old_sample == 0 || m < old_sample) {
 		new_sample = m;
-- 
2.53.0



