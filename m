Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915472;
	b=giOb/sDV2y6Juraf47KzH7Cv6bAPXBAoWifzWKdjs/LRHQyhr50Tai5kB56uo60ccnqt
	 wMhvOWucCq+eKGvwFlkCoWGLcZ7nfnc7o3RSF09cRRbA8xy8yF05PvEkTdrC0PM56R9L2
	 IQoQcJ30ZXYvM6TDRmVin+jWGaXwDc1qXXbkQp/qjQtI30tNyknToSvqTBHFzainaZ920
	 pRY5rDxfXjZXrORZdTOh9kBzBSw+aYJxPaCykj4eV7/Oga7Gv/qbodE6S3kock4C/prXq
	 ND/TgnndfBr3YC+OtgDp+jiDYrHrM9CP1qjtXNP73DK1Jg8JkqfkTuthLv/OMsABN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=skHcjxNNW5ElmOdbS7z6PvmTav/Ek/gYt69VEBpD9I0=;
	b=unbENP86gxY+g3uY/iXE1IZ3GH0pz9uvq7PGg5vA4XAr6Saq0a+F7N0kF8Ci46ctY1x5
	 Ancz83MF++qGVCLcU+AIlW7GtH7LDXbuM/TEx1P5phtH+Y97Z6PdfLLa63xfq99AQu+EG
	 qhUycidecS5jh9yMjnFaBPfW5ZYgk/ihXdYrbpWgo7ot0z8l+gRDWSVXfE/MALG8jpVGv
	 VIeaNi4sPZK0t27wU6YdF2PRLF6p8XzXcVMHjZLZJxGqAgIQyoc8coP59Y64rVYJ4bSA5
	 Q7CKngKl6UJ/nTFM+eK5hwebtdtFqOPLgCk8tHMBM8G798cNVWtJPfpvYuFo7IPuMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HspXHJiE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D54606A329;
	Thu, 10 Dec 2026 15:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HspXHJiE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6841F0092B;
	Thu, 10 Dec 2026 15:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915472;
	bh=skHcjxNNW5ElmOdbS7z6PvmTav/Ek/gYt69VEBpD9I0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HspXHJiEU9F2DKRh32GwkFUKzp7lVylDHjYJW6PgXCegM6w99xmTqtWOkbUdRHJL3
	 A1ZU+TCmqEHIwwQlY47WP7brq+9e1qHnTr8D5lb0dL2jv5TkpneinO5DqdqvhPGRar
	 WqPTMfVIFuNiK31C01cff3RFmWLJuu261OalRIzE=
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
Subject: [PATCH 6.6 045/502] i40e: fix freeing of TX rings on RX allocation failure
Date: Thu, 10 Dec 2026 14:33:13 +0100
Message-ID: <20261210134024.348638575@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 077d5daaedcca..b1f8ee07ee2f3 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -2264,7 +2264,7 @@ static int i40e_set_ringparam(struct net_device *netdev,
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



