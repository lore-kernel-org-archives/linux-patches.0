Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913330;
	b=cc31+tASKix2dab592CqVD8yRx7Vvzev1TxWI4R1li9zkgcRnrFQKrzga8kKhcGtqL2I
	 e3idmzmgjbQAzEXFMZ78yc55Zb6jakm3uzGVIYh1XDHkuEboZZcSFARNpWmYmTf1XhxOF
	 /0YX7XJ030W/oWTenmhopzn1gM9TDsVVQZwt/+ecNUt4jGRE/1uqgeNqXg+97yAVSQjuR
	 rCLjTsQuOnvgmn1teEhi9Ed4sYLLiY6JGsHBbyDie9gz1xV9KtPo+G/GIq5QgHQKeYfh/
	 R6rjeBqbbsa7VRG+HvoHsCc56qmzXWNx2rhAr3v+DULLdnx+nat6sNsvbw9Sn+MC8Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L3OTC+IlHw0d/Ow2D35sLHprfm7gby/KLODjPrV+0Hk=;
	b=urI7nNTMsHIR29e/f1VRY+i6aOTRDmKFljVKLUgVxuUC7i1bJ5GtjsKxqqLR5+dfQ4p4
	 znBk5L529G4TBZ4RjhCbgW/uYW2gLzq/Z3H/+hq2QkjfWfI2l6vAz+uO06qTfzdMyxE9D
	 qTNj1IrqQqvL9oHqkUV/TJWdUBPWtSSEDSeCvBUId+RHmOVD7zuQg2lI+I5QLFSoA2pI4
	 08TgiyYW9W6QHs7t1etVLYC56B95XCCI2mJ1HeTwirKqITlVoTM09k9sxgaZVPkG8pUpu
	 SABTgbI36PlIkpmRCydjDQFCYBsRexBWtphWleKPG5jG4/wrRy4DlwFvhYYXVSk+n0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9CtfEOF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1495606A31A;
	Thu, 10 Dec 2026 14:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9CtfEOF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E16F81F00936;
	Thu, 10 Dec 2026 14:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913330;
	bh=L3OTC+IlHw0d/Ow2D35sLHprfm7gby/KLODjPrV+0Hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q9CtfEOFTaF8QyIYPrIHspAo3RagD+Cyk9oRik7k4vaC8ubF6rVDgsMnG93XIQo36
	 W9bfBuwwTKameVvfVI0MuJR9O83uEYeUlsku81gvAmf5I/Pi4lzVV8exI2dNlAnuE1
	 kQfFSdK/lSFp4LWw68sEw+T+AFqv1ShC0jDc7WPQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 458/588] ice: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:38:50 +0100
Message-ID: <20261210134043.567567855@linuxfoundation.org>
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

[ Upstream commit 8b76102c5e00d1f090e0c31d17b060c76d8fa859 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the ice TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-8-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_txrx.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.c b/drivers/net/ethernet/intel/ice/ice_txrx.c
index 9752d61a0a5f1..6126db9351c0b 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -2115,9 +2115,6 @@ ice_xmit_frame_ring(struct sk_buff *skb, struct ice_tx_ring *tx_ring)
 	/* record the location of the first descriptor for this packet */
 	first = &tx_ring->tx_buf[tx_ring->next_to_use];
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto out_drop;
-
 	count = ice_xmit_desc_count(skb);
 	if (ice_chk_linearize(skb, count)) {
 		if (__skb_linearize(skb))
-- 
2.53.0



