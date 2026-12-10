Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914318;
	b=buRLwa2kYf5+A1Tz/WGyNmyY/MW19I8UoCiNDJTrNZIrH9ou3Q7nQMlylHohw7qSSrmX
	 6gTaNy4yqf6wRhETA9SP7AYd+i+ybhD535jjKN/3ykzGGrEcGOWfGnNQQ4wAzm5x0mybj
	 50EqkNE/BvbJzwn/3n+HMSjBtOjZrqocnyyXp7s0/QpZKj4qybDkCqKfxaBSjShFOR1IA
	 7z77bJImDl6mo2ON2mHBpGlIKrXQONexGraV59+Co0YdOcmOtoxFvg7bu8Y4eEUBfiqhz
	 ZiJ3sebP5Gv24J7wEUTuIW38IyeMGvjk44XwjpuERjzEmC72ArXulJZhQIGhZo7rwCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zjryROEUIFrDBP9ppSTjjlyG5BkOltO3kV040hSsxEA=;
	b=2goXl4Z1EJq6ZSpMO/KuU3byJPCC9wfc32n5RJn6VXSZaMiSjlwn304mBHpZVkN7cRWi
	 DTzCUbTFXob1IqZ7ennQMFgnSj0r8vjVGcpAQM8Ild8yrXLyw0+rbUVp2g5QnPFPFLNR4
	 Tmt3KrxDblkRs5SmrAohZ5lMF0TnoOXdJAcOuynwSDGxNiLLrBxVbPgzSHmbAYIuSGzYo
	 GcCkARZgMnEOnBnVmaE48Qg5h6bynA2ALmBCYWaXR4811Uh9JTbVyZNw0WInV6v+ffndv
	 dxUMrnKceYvmUuVjflKxhfW2f+QhFSFVOZQa75iRl17rmH0Ry2xTjwGEjtEcLc0gMJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Depo/XQx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECFA606A31A;
	Thu, 10 Dec 2026 14:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Depo/XQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64D0F1F00A04;
	Thu, 10 Dec 2026 14:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914317;
	bh=zjryROEUIFrDBP9ppSTjjlyG5BkOltO3kV040hSsxEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Depo/XQxyIJ9pfKEXALXMd514RADc+W8RupFgliFFnqQGMIfGC5l+Z/hS7J0w1Q7H
	 gRaSN7dIfWL54gyJdafOp30f7EMF983FTTXYcd4xEgenEfYcwjV+p6AgDVLZTTXzyU
	 sAyZC+tzDZ7XpsR6k9KmeeOjio+XIuuwtVSBZa0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 186/592] xfrm: replay: Fix late packet handling with ESN crypto offload
Date: Thu, 10 Dec 2026 14:34:17 +0100
Message-ID: <20261210134037.224360023@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Cosmin Ratiu <cratiu@nvidia.com>

[ Upstream commit 923cfbb140b613ce102b1a62c63a42403a749c35 ]

xfrm_replay_seqhi() guesses seq_hi for a given ingress seq per RFC 4303
section A2.2. Packets with seq < bottom are interpreted as being ahead
and the function returns the next seq_hi. xfrm_replay_check_esn() redoes
the same computation and defers to the ICV check.

On SW crypto, such packets then fail the ICV check and are dropped,
unless they're actual packets ~2^32 in the future (very unlikely).

But on crypto offload, the ICV check already happened in HW and isn't
repeated. xfrm_replay_advance_esn() then increments replay_esn->seq_hi.

The problem becomes visible when the HW state is renewed (e.g. bond
failover or mlx5 mid-sequence ESN state update). The newly offloaded SA
carries the wrong seq_hi and completely breaks ingress since all future
packets fail ICV.

This was verified on b2b ConnectX NICs, with an 'iperf3 -P 2' test over
a pair of SAs over a bond device in active-backup mode.
After ~10s of traffic at ~10 Gbps, replay_esn->seq_hi was ~2.5M due to
the two streams sharing the ESN state.
Forcing a bond failover on both sides breaks traffic permanently.

Fix this by dropping packets up to 2^31 before the replay window for
crypto offload, since the SW seq_hi guess cannot be validated. Packets
up to 2^31 ahead are accepted as new, same as old code. A burst loss of
more than 2^31 packets now stalls the SA (previously up to 2^32-wsize).

SW crypto is unaffected.

Fixes: 50bd870a9e5c ("xfrm: Add ESN support for IPSec HW offload")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_replay.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_replay.c b/net/xfrm/xfrm_replay.c
index b8a55af7ca055..681bcb825bf4c 100644
--- a/net/xfrm/xfrm_replay.c
+++ b/net/xfrm/xfrm_replay.c
@@ -451,6 +451,7 @@ static int xfrm_replay_overflow_esn(struct xfrm_state *x, struct sk_buff *skb)
 static int xfrm_replay_check_esn(struct xfrm_state *x,
 				 struct sk_buff *skb, __be32 net_seq)
 {
+	struct xfrm_offload *xo = xfrm_offload(skb);
 	unsigned int bitnr, nr;
 	u32 diff;
 	struct xfrm_replay_state_esn *replay_esn = x->replay_esn;
@@ -469,7 +470,18 @@ static int xfrm_replay_check_esn(struct xfrm_state *x,
 
 	diff = top - seq;
 
-	if (likely(top >= wsize - 1)) {
+	if (xo && (xo->flags & CRYPTO_DONE)) {
+		/* The ICV was already verified by HW with its own seq_hi,
+		 * so the seq_hi guessed by xfrm_replay_seqhi() can't
+		 * be validated in SW.
+		 *
+		 * Treat seq up to 2^31 ahead of top as new, everything else as
+		 * behind: in-window ones go through the bitmap, the rest get
+		 * dropped.
+		 */
+		if (likely(diff >= BIT(31)))
+			return 0;
+	} else if (likely(top >= wsize - 1)) {
 		/* A. same subspace */
 		if (likely(seq > top) || seq < bottom)
 			return 0;
-- 
2.53.0



