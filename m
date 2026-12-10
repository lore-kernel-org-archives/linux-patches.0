Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910672;
	b=5gZr2B5ChQUAzbNZzphBzCpwC9+3QJrDQrEqKDchFB2G4uOlBGkX1d+tDWe3IDVhVAOm
	 +6Q/vxAt45JVsZjRkjaw8uqO86KrUuctcOt6H0FkEWhpKseeVOmhNQk4eA327G7/oQlcM
	 TwvSHq6LLZ/+4rkwIRHGpfFGTKuKjcvr9BL6XHO3s+mUzg581Nye7kGRyBVOPpkiKmnbM
	 la4/f39bL7lNud7xveSeLmNkksF/HMxaEIAGDCqwPAPIqgoLprq0mqnpHjVOiiyzZLiYK
	 aGxIRM5TiKoJpNQD0hLhvb4IJUa0d4Y8eNIv2gLPst10oGi0G6ZQ2o9TF9WJiyC4gpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oQgvcIk7HAiha2MYmopJQZE13+Qma38QQNaF4n2Cmbk=;
	b=hn7qQIu2/irZWStBVHwnRwvhat/3qWL/kcDGpGOvYUUm/LHhH6pfxt56aG+76NbswsR4
	 mMCdojIm3+oBw6MbbGk+wpRLNUXk651I+0oUq+bybMBV2Fda5Q3d4fd+bf4XBoc/VrN0l
	 qV4lRwaD/yRvdGh9pZrPHtmcaPicGQFCnvjl8hfWfzTCFb8sjN8G+lx82UOzrKdV5CTUJ
	 +9SlSpmYn5z4N9a+5bKX0AjsTkVukFAZy89O7ojl/UgZcj5GwgpxzGS1Jf/h9gpAIdjJo
	 qvS/OCxZagJntaerWtVlwKyvJALsXJpzfbIRLeUjib/MWKwYCMYNJoKaUo4za0BT14g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1OqcgeB6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938B5606A31D;
	Thu, 10 Dec 2026 13:51:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1OqcgeB6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A681F0092B;
	Thu, 10 Dec 2026 13:51:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910672;
	bh=oQgvcIk7HAiha2MYmopJQZE13+Qma38QQNaF4n2Cmbk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1OqcgeB6yQPKxLNRi6EoJNyj6O0OkIzJandT5NEXK6Om4Cl2SGnVCjqEYZXtApXkk
	 983FkieQ3+jdsQ2mipr2DhjKQ6xC3jc7EsOubNsMs2Ikw3fflZU+pUn1nJ7GzEBU8H
	 FtT6hNQ2aDXliKXxDL24063qbHcMRkn+vU0K9OnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 159/509] xfrm: replay: Fix late packet handling with ESN crypto offload
Date: Thu, 10 Dec 2026 14:35:06 +0100
Message-ID: <20261210134027.577323780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 9394953247ab9..37c0c299cb106 100644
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



