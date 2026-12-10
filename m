Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913338;
	b=31Tz9j1O3SohzaRkmeaJJoUY6SbSslBaJg3Ss57Zwhs4MmaptD+9K4Bb/2DkFgFxBqxG
	 CWfD5HEKGN2hv3ACxFf+qPgfct58wJD+WnR7XLve2K66wCuSqTmbMlMQnx4fCoytPqUiu
	 jnWiU7gdBeS4MXwvcIOLgVQfH5QR38GQfqqs0mcVlxz8cWmNJwKd3tB/UG1BXzdBw/6p4
	 iE/YuaZUIcp2f/3eT23Y1yiVcUTHR83/s+LCMCA917ma27yA1zMCUGpqxvdezZ56qmV/e
	 oaqJQt200tPRxZUukVwBsQFY9YM21Q0wtsdy6s0+f79g1xUhtTwl72X75cifLjr0txw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sFYxM9v0rIRbcn8qTv1yrlGoYswH4S2oKx9zeTaLXL8=;
	b=ibzHIMmH2p0J64aGQMbTXNu6eufapQQyWx0DHHOism/m/CXBWUPrbAmigMgq8+A6J3zY
	 q0128znp6eTro3+BvhXtcCW8S23bDynccXCVrzBQufa6o6UXxDkW9JKs35vpvtDVJe6Yw
	 lcAkclemWgXF5Rfh0HIvazU9Cwl89Wk0xxUIKxD7ZpsseyEMuF0u5HhG0QNIfNsP8Ne2k
	 w+VM9sXJ+e6udy7ACt6kYXZv7DvgroeuWHEn5h0D2lT0lPHHXj2xFPuvZRoYpAkf9cubx
	 tL3SqOYr0guCtlBmlmthk59+NM+bHVbx+tKWzEfHj2u7peCtTuYBukr6Lm+6YfVpL/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ju79+38d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C138B606A31D;
	Thu, 10 Dec 2026 14:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ju79+38d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8001F0092B;
	Thu, 10 Dec 2026 14:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913338;
	bh=sFYxM9v0rIRbcn8qTv1yrlGoYswH4S2oKx9zeTaLXL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ju79+38dMmzrr2WYTJQPVJY4ywA0xQLOAkLnduTL9y+vzL2PIYFX3p7vZvyBv/AT9
	 scTlyUdXIGB+2L51K+/h3AASKysbvv0ZXzExiDYkLgNxf4tZDd7iwRzzD2rDdm37y7
	 EIOD7sRCk5f+CViwU3wV+NcA8uHYfsql7EqLuhkQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 461/588] net: mana: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:38:53 +0100
Message-ID: <20261210134043.642927944@linuxfoundation.org>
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

[ Upstream commit c0165fcb8d9f444817843964027ed191d85d66c4 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the mana TX path, that used to check and remove
HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-11-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index e7f1df8dd30cb..3e05e73cf4f4a 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -355,9 +355,6 @@ netdev_tx_t mana_start_xmit(struct sk_buff *skb, struct net_device *ndev)
 	if (skb_cow_head(skb, MANA_HEADROOM))
 		goto tx_drop_count;
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto tx_drop_count;
-
 	txq = &apc->tx_qp[txq_idx].txq;
 	gdma_sq = txq->gdma_sq;
 	cq = &apc->tx_qp[txq_idx].tx_cq;
-- 
2.53.0



