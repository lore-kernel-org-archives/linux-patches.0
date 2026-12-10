Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917133;
	b=J/pfcAY3IeENuJJF7gfHW9Z/zFjfbli15yviXjwtPNyMr0mxJwF78+0hwn9JEnAOpatk
	 1nhE6TZm+zchfi6gnfqmUoSXKcw6AMGIbF4RMm655tP1rBGfybCKSmCI8fw1x+ul5OtgF
	 0sGv64n4UkqzPtr2sB8AgGO+5gq0FYqIcms5/DsirEnwJdvAhMaJHBO8UonZjhmrWMviM
	 BFsL+GCVM3NJez7Oqnn+DV2+YHGlILEDGXoM7UOFzXQAPrF+RHx/h7Aypknvz/SOVi8Bm
	 vAlivFCGRHKZPUvua8z+X8B2S+YpzuQU9N0PteDvp7Fr6y/XVddvzZ0CzVgbRUhctQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jWqxhrh09Aub/hdvaU0VsFRo9y0+DtB4OJyFPOP6X10=;
	b=xz4xSG3TMJ0HdvjJnnuBW/VGlk15F3p8K9s63WObjPHQHKUQAxHXsrOa1RARHkXNeKxw
	 aDkxouYPM8ZtJ1pztPtfyBt4HdPhNiwNElUPOxyNV5XFnv+JwUdOwTJRrE0y6HV2i+MZ9
	 Q9LQWQgJxPNqnuHYTaqQXJ4UfKxv+mUW9dvLjW8wTGuGoXhwdDdbpgEaKHReWzcHQE5Q3
	 y1aMyfbf2rIPlIM6IHMs3sY2rgHIiAiWali9CBXQGoNazxrO3aRGWQjU86H7WoF8aYC3N
	 CfyY5Xnbz242uBueGiuPdCicInJnqAW4wZzhzeFlCrRTaijHPLtcvT+FBEd5clkr2Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ln045tLj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6650606A6AB;
	Thu, 10 Dec 2026 15:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ln045tLj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097EA1F00A17;
	Thu, 10 Dec 2026 15:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917133;
	bh=jWqxhrh09Aub/hdvaU0VsFRo9y0+DtB4OJyFPOP6X10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ln045tLjSh2V+V27+cxiuZWps3t86bJdfbvp8qBOwaN9mqzmPtyIEB5as46m64NIs
	 Dnq9JoEGW1g2S8/cCtqaNFRRYUfQlIVKYBH1cBSvvEM7qBD7TwIvPab0Z2m5AaVazJ
	 zTXXyObJr+qbQmTLWtn5LSZW4JewB0l7YRYIhpJY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 122/443] xfrm: replay: Fix late packet handling with ESN crypto offload
Date: Thu, 10 Dec 2026 14:35:25 +0100
Message-ID: <20261210134023.271746924@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index ad54fe0b89ada..b28c6dad625b5 100644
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



