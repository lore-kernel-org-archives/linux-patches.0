Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913335;
	b=x2eWBA4ltKe0bDMT771bAEPsi8fXBWxVTUxhyUZWWFw3XYefyLPIDVGeuR3RUPRwInt3
	 QMjXYxmJq15LX4R3N6EmRFusrsj0eUwyxNCpHEQ7iJ3FIVSKTfu0MVcZhN1wHPtbnRHEY
	 pYM0Gb5R5Ji17BPQo4hnStajjIXh6Izj6FnRp63RJj+ZwQR0S4WLFciQC7AZB62c+7H/L
	 pwH5IyNnEQSBhH4sEPfEfX7OJoc6QNTXkD/4nnZ2ld2PWv6rDoy2PMDsab1fNlZRtULx1
	 NwPfCM7IRKZuNUWCNwi3llcaTZwX5EYMKR/ilTUvIrWuCgrVDhXzauPKMe7r9uCFchA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=osGWb0pvWTAtUwfE4Gtkw7KRa6Rvyh4YfnbUBaybtc4=;
	b=rasSP3z1KowfRTIbffHHoEQw5Gg1nSY8Z9t/bI+e/PNSzwNETT+qN8qzXUlzkOhdJxkJ
	 3YsbVo52Vs87Om47udI4HXY0s/eht92D3xoCOB8pODOcZO79Mi+mEFPyzJLQxRxdU+I8c
	 VlF6XiRCvPsjuKIiIkuWDPu8coPv6CE7UYHQ06OjI6Jyjyx0SsagbQCz5lrBGaIlWE126
	 drGdLisKnkkN524zhmmCHjUF1Gvh+45GRVAsF9TmUXjXq+mWRNUf0lA4AmsriwILnSMmx
	 7RdLyTwgqukV7yzJrGO7fMbeA6nS76EyoRzEZSpUWe8nLDaF9aF67rGE0KfYvblS9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="uTmKQBE/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3264606A31A;
	Thu, 10 Dec 2026 14:35:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uTmKQBE/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DCF1F00936;
	Thu, 10 Dec 2026 14:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913335;
	bh=osGWb0pvWTAtUwfE4Gtkw7KRa6Rvyh4YfnbUBaybtc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uTmKQBE/vlDOR5yqlMbXjtBuuUhnQ1sghRdNV/0uKBSBGs9xz62oCGvPR3wb3Yf3h
	 k6Yy/7caRZnYc5bcMRLCr/e8FT9AoJ7+D/MH1vPXdakPO90RFKbSvGzAxcBl4WpOIZ
	 mV7z7u8Ij2fnEz3dArRLU2rDQUdYVXRWYKE/pZ88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 460/588] gve: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:38:52 +0100
Message-ID: <20261210134043.619840548@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 275da93ce2b8fa2f82da1e8785d6f1930670ef88 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the gve TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-10-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_tx_dqo.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_tx_dqo.c b/drivers/net/ethernet/google/gve/gve_tx_dqo.c
index dad793c0a7c4b..bf63e4db9c08d 100644
--- a/drivers/net/ethernet/google/gve/gve_tx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_tx_dqo.c
@@ -1010,9 +1010,6 @@ static int gve_try_tx_skb(struct gve_priv *priv, struct gve_tx_ring *tx,
 	int num_buffer_descs;
 	int total_num_descs;
 
-	if (skb_is_gso(skb) && unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto drop;
-
 	if (tx->dqo.qpl) {
 		/* We do not need to verify the number of buffers used per
 		 * packet or per segment in case of TSO as with 2K size buffers
-- 
2.53.0



