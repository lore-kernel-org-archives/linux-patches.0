Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438399;
	b=kygoqvk8+r4yPpskJNom1f5UtqjBc5Udwpv77Dkyyj+jXyyFf5IvDx64Tjw0xi9drT5W
	 tyuOysZCZD0ypbWyhAWAzD3tFmXRAk3vCI1/HBWIFUCuVRrV9zGF9tGU/4AYXS8k/UOM3
	 GgjsftkloTxR8VjtvSztv8a3pGYa4837N5N+X0rrBpKcG0O4wZ12QwaBkHCuCzHBfJBKJ
	 o3ufNjO9BD2wf5AQ62IwN3d0MAdTVcb6gcDof1kTz/d6fhwT5DIGlvmFghUHxiLCM9gfs
	 umZL4RQTU1wBG2xxHbM5oIVPM0ICOW6jO5f+zuVCAzOjkyEBMD6UA7uI+AlA/2dvcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VG295H+G31rkjhow6iz8Az2Hl6KFwzHMODwjLVnpL28=;
	b=SdtN+tmdefGXxQQyOE7kLMoLPfFHoTAROOxQdJJ/DfJNIdUV0XAkZ0Qe4MncQYnTAqYI
	 T3/LoUUpE6p57DZR/KFHEnABujrYyPXc5S76UARTWAgk5A+PLYRC0Sc/wUGKzn/F3m26Q
	 yMmiCNKoZQt+hcfIucgxliK4qGdShUe7lgF8qelUmDG2YSSK1WMMdYAtrknjPDrP4UJlQ
	 PXeBL8TiYX6jE0rIefJE01iElsNh5VzmnFiW/zKhcwf75mpAHCBlqAeFgxbZjRQ9OOyjG
	 Ag8GqEUcY7oAogkM/WDKN7EfjXszNmhUrQZ3cu+9XqI6a+XAEPKQAr+0Lv/RoVfoudA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SUkHWFXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D7E606A331;
	Wed, 16 Dec 2026 16:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SUkHWFXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBB801F0156D;
	Wed, 16 Dec 2026 16:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438399;
	bh=VG295H+G31rkjhow6iz8Az2Hl6KFwzHMODwjLVnpL28=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SUkHWFXZkzqNxCSJt9xPSwfy5T1FA1fXnnOqPIQsXkGAH2azQqydpZRzgRMWqBQFI
	 g4zpe6nNbvOSiFVZq45SHuVP5XzBNjT6aXo8PpNl7DmWVc2r5j6VV11pEPVxOiibPj
	 rsgOGOWXETyQ0qJJPczqt4Vak2PNDwnjYoL2Ic2I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 329/986] tcp: clamp the samples in tcp_rcv_rtt_update()
Date: Wed, 16 Dec 2026 15:43:08 +0100
Message-ID: <20261216145337.201299559@linuxfoundation.org>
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
index f143ea3b8a826..7db20e6646e94 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -831,7 +831,11 @@ EXPORT_IPV6_MOD(tcp_initialize_rcv_mss);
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



