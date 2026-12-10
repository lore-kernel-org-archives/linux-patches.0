Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916869;
	b=t42A87YqKpCOtybbr+Rs3YHRU895P416VIhlRMAejuut/t6RTGXMEGcwyZ0/XVV563Ib
	 DwmhqB26fW2r6l/kQgrAPe0lZpYIuKW4rpfWOfxdt5kcJki51830mCvY1Q4go38crtPtE
	 q5kJ5+j8cKDE8HqlkB6IFTtsPbFfuEWGdOf01lAr2oBFxXvE3cSyX4S7Sl8EEuNGhRHOG
	 DOJ5N6K6oxnH3KPggl/eLz+SsQAzxrbcu3o9QG7LjkgStYA/WbIlkE4bOINRau8PeliXF
	 OVn2urkGviJyKqsy+SgHg2SmDEbhIRt4tELcNFB2O2Uh4XfqQr8HDZD3J6hM9+ohxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BKcQqb/bWRKnu6zDpqWNg4NFu6Kja8aKoaCMmJRkHLQ=;
	b=aAKmv9FCl/blYlWJPhBszQW7dI0ZHv08d5iunga1N6R2TsTtRz+JXlWOt6F+zeVh4o3Z
	 2q3OFfzN4+gu6G6QoiMigbl9ZyVrOQdpG91IX280VXu9Pij2GloDVkn0OIgm2KI14CYIq
	 PI6WySsWZGaYGa6fFTic09KCcY43Dp/ei0GUHv8YQg3TJSLvAZE31FACGLhjJq9Z72Z7G
	 eeSMoiKfGc41bRgoF85Y1MRxYyrI9oKmpu43f5UD+NgawSk9tDQ8u+f5lwR5u8DsOvv+6
	 rrkYpSgNFL4EWUW8KkLPyL44qZKXoYWD5hCfnfVl36HKuk8Dk0pra+QU2yeTUiq39QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y75Aq4QG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212F7606A32F;
	Thu, 10 Dec 2026 15:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y75Aq4QG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68D3A1F00936;
	Thu, 10 Dec 2026 15:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916868;
	bh=BKcQqb/bWRKnu6zDpqWNg4NFu6Kja8aKoaCMmJRkHLQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y75Aq4QGbc9LVb/oEDFhouIuxpp6tA0MwXzM3MX5LgZydd8B+pHyNYfefgySNjHBK
	 Rcj6RDisWmVzCkmsvGG7rgGg6wzqua5Ni3UeaP7jHcjK2ITkWecsst03WfIAhTImiW
	 LCDzt8PiWJO7DrbtyXd9go2kuONrcpKc0UnGx0kA=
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
Subject: [PATCH 6.1 029/443] i40e: fix freeing of TX rings on RX allocation failure
Date: Thu, 10 Dec 2026 14:33:52 +0100
Message-ID: <20261210134020.599523765@linuxfoundation.org>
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
index 1aed31bc2e8ae..e83601d04dd76 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -2249,7 +2249,7 @@ static int i40e_set_ringparam(struct net_device *netdev,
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



