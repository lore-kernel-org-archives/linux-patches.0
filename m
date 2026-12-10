Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913963;
	b=WCzgi5xU6FhWhUZAZU0M3ve5TWJVRMkioHBvBEiLiVp+4ZfhhPbudPADZhb7Oag5GY8O
	 16sARjqMPDxoLxW91bQLgnEnWYken6+MBwB3Xw/xn9o5Xm2AAizMvTaT0z4rIh3OoWtDD
	 XWK0NzFFyZqMNjTCL5zy+6GtQP6W8uMj11UBb3i9VOHa+rkCbmofh8I/zuughmNmMORNI
	 7IL9xAQi3YioWDSZwBDhCLNr798+pmXr46KlSBKQkmTprA49pHlGbrvnl6ZOOaX5LpMsH
	 nXINmZQW3opxoDBZXxjRuYQgo1udwIYNgKUnmEY45bHdIaBkQS9h0bshG37ECZg+YoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V0HjGusFsret/I0wGSgl6AaXIap4ppHRf+nhbzd26XY=;
	b=OKdJQqPAjWHkDejoD/mbc4y3Ypj47D6ug2+x6S91Z7izRUXiQ+h83V4eSu4f3rDeEeK2
	 CPhmnO5UIEx9ibugjKypeEJL6LYz8/cHvP3s5L2NGaqk7Q02ciy2owhJM9EMRYCzgdKI2
	 AvgK/ady79WtZSAiW5wH2JXBcmwbsPh39A/U1ln7jWyl0sXTvKP7/pkaEUQLZlwkqddPD
	 TcRHR1MMHt52xh4AoVmgMFiEMQGI6L60pfr00Wz95hPpTjG/hpM/mxtkjhuxVzIWRmba2
	 g8WVvuYBirn8hlgqFLhhSRqj+9cIh384c+ml6nBlYzimlj0P14rCW+wQsPesJIKVx7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MD7Tk0S6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EABE8606A327;
	Thu, 10 Dec 2026 14:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MD7Tk0S6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B86C1F00A04;
	Thu, 10 Dec 2026 14:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913962;
	bh=V0HjGusFsret/I0wGSgl6AaXIap4ppHRf+nhbzd26XY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MD7Tk0S6JdqSunji9Yoa14/y8kPgosEtcDPzMEyc8gBvz0xy82czB3Tp2f57Og6yt
	 YqiAjvMOoWuF83BQlSfDy+gl3SggyvjWKMF5seSkvBjQK6uowrpUykTxzISrpmdTdu
	 DpOxEx5nHMz/xmaheSrvnEncSCmTKDI10o1KTLWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filip Balluch <fballuch@redhat.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 060/592] i40e: fix freeing of TX rings on RX allocation failure
Date: Thu, 10 Dec 2026 14:32:11 +0100
Message-ID: <20261210134033.889127045@linuxfoundation.org>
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

From: Filip Balluch <fballuch@redhat.com>

[ Upstream commit 4957f668681a2e1e2dab4731d75a2c53c6017319 ]

When ethtool -G is used to change ring buffer sizes while the interface is
up, i40e_set_ringparam() allocates temporary TX and RX rings. If the RX
ring allocation fails, the error path at the free_tx label incorrectly
calls i40e_free_tx_resources(vsi->tx_rings[i]), freeing the live TX rings
instead of the temporary tx_rings[i].

Since the interface is still up, the next TX completion interrupt causes
i40e_clean_tx_irq() to dereference the freed ring descriptors, resulting in
a NULL pointer dereference in IRQ context and a kernel panic.

This can be reproduced on systems with Intel X710 NICs under memory
pressure, where the second port's DMA allocation fails after the first port
succeeds.

Fix by freeing the temporary tx_rings[i] in the error path instead of
the live vsi->tx_rings[i].

Fixes: 74608d17fe29 ("i40e: add support for XDP_TX action")
Signed-off-by: Filip Balluch <fballuch@redhat.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113004602.129864-3-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: e3916fa03f4d ("i40e: avoid resetting BQL state when freeing temporary Tx rings in set_ringparam")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 9a96f67fb648f..66f46d045badb 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -2247,7 +2247,7 @@ static int i40e_set_ringparam(struct net_device *netdev,
 	if (tx_rings) {
 		for (i = 0; i < tx_alloc_queue_pairs; i++) {
 			if (i40e_active_tx_ring_index(vsi, i))
-				i40e_free_tx_resources(vsi->tx_rings[i]);
+				i40e_free_tx_resources(&tx_rings[i]);
 		}
 		kfree(tx_rings);
 		tx_rings = NULL;
-- 
2.53.0



