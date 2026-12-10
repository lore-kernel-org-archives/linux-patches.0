Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915118;
	b=nHFyGdZ8aS6kwmQX+VTh4I4P5MX9fGlGD7qm0f9fr4EAlpTg8rzCyeyUhp/i8aQu6bhe
	 Ljim8MC0Xp/4u1CA8ATBGordPPgKOTGBbMbLTctFXVk3Y+bX4g/EUVNF91tygdH2pjLCd
	 HIdgeYQCidSUTeytEDQF+nQiy0xRa4Xa9SAqPr4X0UD56k4T+Pc4cIyPGhZb56ZcX97zR
	 VQHWEw6GduwT37x2WvexjSLGuGwMSQTvt9KRzZ468Nxa8JUpUdWnBfTTCea0JZv1/PyXM
	 x9mlfxE9sSvLpyNNXGWBGM9HF+v+WS48iEW6IIgFZ9zglv1tkSmPQdNxIXGbFzmCbzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VKGjugv91iYV8ZaBK72le3VcbYlnhfBOIS6kLtW5cYc=;
	b=mbcRa2IBFbzABz2JQxfZ17gPCPd9oS8DqZi5HDjXkHW1Fs5ag/WOEV24JzCzfak3UaiA
	 w1JWU4GjOCtSNhd2Q5XkBDonLQTjItTYaPPn3TxIPAgeRTxRaJw1wQihGwOS37iQlXJM0
	 KWPfdBHKvRMAgHuBmSW1aIHq3K3X1OTk44RTj8a1b4HAH7dSBO2Iacd2KS6NDy03ONW8f
	 i5oWFJqtUsFZFKnj1fWpDHoB7DuSWuatcM5WpwJaNahndx5ZNuaDtfApyRvlDDNUJ0KaO
	 kir9NQCPm2ipCtwIoTTGgMNVBCSvUbBeHiBOnf78kqU8B3/XYQGseAiI2PjKfD69lfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U3CGSgz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D32606A31A;
	Thu, 10 Dec 2026 15:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U3CGSgz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69E371F0092B;
	Thu, 10 Dec 2026 15:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915117;
	bh=VKGjugv91iYV8ZaBK72le3VcbYlnhfBOIS6kLtW5cYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U3CGSgz+xXuQXzH1U8tHxJZx6JVzKYCscnLquRVaCtj2htCDg6+v4RDeO8frhgqUd
	 NJMJFaQPI22R6EiPot113FoB+uQl0taCCsffYe/GMTgHsKXdX98qdrrY7aJR+bTn2/
	 GiGCdkPQEDmR7cPPXuL+a5Ngzp+8/0hkRhblT0UM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 508/592] gve: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:39 +0100
Message-ID: <20261210134045.114128548@linuxfoundation.org>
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
index 62a6df009cda9..ca72ba71c61b8 100644
--- a/drivers/net/ethernet/google/gve/gve_tx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_tx_dqo.c
@@ -940,9 +940,6 @@ static int gve_try_tx_skb(struct gve_priv *priv, struct gve_tx_ring *tx,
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



