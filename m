Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915112;
	b=3CFLkXlN2YmbKYLDOfo87RaMg/m2xgpuvOzY2oleQtjuDDugdUV7BQIPscRtzT62XnQJ
	 fFLS0TT/32n5s8Nn/MUoPnXcp0BLWQ25KDlvu6vyB3rvJWjPFLEv2Fchi04D4vaFYH8LO
	 M5Hu5Uyg5NEZx9L2K37Lxi5eQ6l/PAWj9avWAULAoo6MJXF8TbSOu6efp84lih8rU7QHW
	 BhooG6BscLB05baJOHwr5XjP57dLuSeQdTRAYLws1Bc06G1mCeOY+VzlYfMnUBdP9vCuT
	 BsTefDmh8m0PXF/mn0xiXxrvMG2QF90xxK/H0rntvptH5JWpzJqp0Sm3xGYxipuDXMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GNArXHc5K0McFG2s1Do6mV9CC/9lxH8kQQE3jg7joJI=;
	b=s7WMvk8G3hQyl5rGV8frtOfpLx6dSBjYiNvqpzkIO/Iyo25w6pile/TG+w4GPPGddilT
	 qJNypNmO0SUWKcazKSSWryfDb8NA5tobKfl1loArS5Gwxa0Q7kc1vqw8g/bcm061GFwqN
	 Baktdhp3o91EpHVa2jmp2uFULxsIMFnm7pOn8YSLnCW1jzXzR2yjxeltbSXnYJnwqSaFZ
	 iQiywhYCHPcKfeihuEV/ttCiSxL/NoUJZzknuyQUQ+Kibd88fxmMfQc7GdI4W1etn4pTH
	 URwZy3BJyKpuS1QpJdHBhl/jGB+OyEZIQqm9NwcgfSSbdUD+5Uk7MbJOqYcvsoruq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OcxNRnWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B6D606A31A;
	Thu, 10 Dec 2026 15:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OcxNRnWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A461F00936;
	Thu, 10 Dec 2026 15:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915112;
	bh=GNArXHc5K0McFG2s1Do6mV9CC/9lxH8kQQE3jg7joJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OcxNRnWCIzmXerJTUj/gOhVciePMd4cCZnnodtvwgTF04anKZMKKcqKUdNbwLRBvg
	 Gmc9RIsyIaAdGHhec4chHjUZDSVhj/mbqJdFfzsYybI1zSEoFWkU/MohU7uGcF+xrq
	 Ixyrg+fgQ+3T75GZpJulqn0UdoImayNj7bnVsRNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 506/592] ice: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:37 +0100
Message-ID: <20261210134045.067056752@linuxfoundation.org>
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
index 16b540258576b..c8ac9bb712939 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.c
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.c
@@ -2347,9 +2347,6 @@ ice_xmit_frame_ring(struct sk_buff *skb, struct ice_tx_ring *tx_ring)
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



