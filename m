Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389611;
	b=oiS0Uq43jWF6ggI3hYOdvpx6clGI9Ftl6hXwI6MecJ9P7WzqiXzxEpm4KWEQjUUVGojN
	 9PQHM7CDspnd2mNTiPy2A14m1h0rKVAFHYsogduy0xuLackPGmwZfly75Bj3ooVAUYXt4
	 JXaYowcm7O13Km722Xsef0fpCrUiss9PcgE9rtOoKnHAd8E2rsoj1TAqt/u56wjKmRRox
	 nrYF6vHyST6qPIQVcuW6ijm45QtfHdWVIWJCLqM1RyuNv5HNumXvEkSO85eIcD6A0cuaK
	 0ao2pEOPCuuOKLD58lyXO/2LiqSq6V+rInM7h3EZED6d7MwxjL8/wgQT5LuHuo6PLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+qj7LhI1PE6RKvQpWbru9ozSpsTcXdVQQN6BuTxraE=;
	b=adlrE7HnKEY+YLK1AkBtB8kj9ZXvvmqmk13/JYSPdsAA7q2PYwAN0ycRY5c1iafSwNEJ
	 yWsr3a4/LBXmRnJtUHw8dJwJkAHZoKNixB9QYlz+6T0uh+1ZZG2+G6Wzpms0MzhmuKmlY
	 zNoscoxGJunQ1qmVHovTs3ORGWQbyhK/OxRrhiDK96OsJY0dnilPt82LsuBNOLTQg3Wz7
	 RgXdA7T+NsJQ1mzkmeiZkjq4Z77pzwn66+E1Po+ATfrI90+JaK11AnvuH1pXZxdi6f9PI
	 HzspcrqEQNPI1pLD9+NlKnLWz6FlT/4kRWeG40RwCiw6Jw7JSbXJTsVNNOa5eU3mO6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YMmmyPPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57779606A335;
	Fri,  4 Dec 2026 13:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YMmmyPPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0DF1F00931;
	Fri,  4 Dec 2026 13:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389610;
	bh=v+qj7LhI1PE6RKvQpWbru9ozSpsTcXdVQQN6BuTxraE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YMmmyPPEmHmBLn+RnkOrQgOc3rYdLs/HC5x9+f+HpAoChyvGY6PXZNKHG9MJsI7q2
	 HONBrOCyl/cyq1Qdg2db2FEikLUkC8ci9nWOaA3GRkOhwb8BGruKiV+mxUoe9kWacA
	 E/TFkUGkX/Y8lWM6yA2RvQ1YV8kuGJR1OXtorbb0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 1058/1059] eth: ixgbe: fix the wake condition
Date: Fri,  4 Dec 2026 19:09:49 +0900
Message-ID: <20261204100711.361002414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

commit f0d751973f739feb3742d4e5f4c0914e8b84e7c7 upstream.

Flip the netif_carrier_ok() condition in queue wake logic.
When I moved it to inside __netif_txq_completed_wake()
I missed negating it.

This made the condition ineffective and could probably
lead to crashes.

Fixes: 301f227fc860 ("net: piggy back on the memory barrier in bql when waking queues")
Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://lore.kernel.org/r/20230607010826.960226-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -1256,7 +1256,7 @@ static bool ixgbe_clean_tx_irq(struct ix
 	if (!__netif_txq_completed_wake(txq, total_packets, total_bytes,
 					ixgbe_desc_unused(tx_ring),
 					TX_WAKE_THRESHOLD,
-					netif_carrier_ok(tx_ring->netdev) &&
+					!netif_carrier_ok(tx_ring->netdev) ||
 					test_bit(__IXGBE_DOWN, &adapter->state)))
 		++tx_ring->tx_stats.restart_queue;
 


