Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380308;
	b=IB3YVeoKDTT8fKYj+6GZGd9UqpE9LU2Ed1PKHZSbj6g63pzyn8doDxl0xkkoQYjVlukh
	 Z86yN7yxpT5ClEpQh+QjHZd/pHDHtTkz7GzkqXBFliLFXGnVIVxEKyPMIQ765JBEoaSyH
	 LttFujtc8okvBcmpaGyyfNKe6EFqbKozVqZnfbV7uJk3x0XS33qJDOWsDVV0oMwse6nlW
	 mp89ECpGMJTPVf3LZvwr/tQjqm4qY4ym8ldQUOioNPx+bxxq/DniSscfLBUGeejLwuCmL
	 R1lCSIDzabKy+MmAxf/RJa9Wa6Uwo7LH2/+ydF8N/5w1Aqe8PAeAXmroYbhsHXK7MGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NkvqufoyUpSlptvkjn+msNUfBu1cGXj57/jdEnJ8sEY=;
	b=jXNafLVexu+Tn9Ru71c93zenBVI1f6Px9TpqSTLEPpwM/UPlMv+Y/RKzXO0cJNYtdGGS
	 2BsZVKLvLDQcB5zXo5eGmIZtGvPQyZf8DZQns1jJ5+ApPQlL28BkBbmjTZt707UI7K/66
	 OdoSd3cPqT7zrGWz++xlIBUAfYiytw6AhdwH8qLXSljF4s0O3kfaBQx19g37z+w4k6kQC
	 wTMsnjpIPnKVr6gsabnEm2t4YbLnip0SGyQC4smN5YM4A/1c6kz5diNLwyMVVKtEpMpPY
	 hfTmSCebl5o+GI7gIK3NwcGaoi+NIvQ/msI+XO7zFLxi1ZGOHiU1685ascEVAHr/CHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Twl4C76X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A313606A322;
	Fri,  4 Dec 2026 10:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Twl4C76X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A56AD1F000CE;
	Fri,  4 Dec 2026 10:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380308;
	bh=NkvqufoyUpSlptvkjn+msNUfBu1cGXj57/jdEnJ8sEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Twl4C76XwR/0Psoi5SvXfwP2rJXIP9HkLLWo+kq4fRYG3k/Qy1gwOM/I4AgrN+raV
	 nRBwOV6Af5ZgmqTJXVkgvNLyOLHdMCb77zRx2KxxzoGgEXFL6W/AGEOuDs56DB3gXO
	 18O/LY8uT90rglYl9vw8UxOSJPNSQunSTBUAs12Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 180/742] eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()
Date: Fri,  4 Dec 2026 19:00:44 +0900
Message-ID: <20261204100639.863505364@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Dimitri Daskalakis <daskald@meta.com>

[ Upstream commit 729f807b58f6ed646b81cf7fd7939b2271daa33f ]

fbnic_stop() frees the NAPI vectors, which clears fbn->tx[] while
num_tx_queues is left unchanged. fbnic_get_ts_stats() walks fbn->tx[]
without checking for NULL, so asking for timestamping statistics while
the interface is down dereferences a NULL ring.

This was found by AI and reproduced on HW.

  # ip link set dev eth0 down; ethtool -I -T eth0
  BUG: kernel NULL pointer dereference, address: 0000000000000050
  RIP: 0010:fbnic_get_ts_stats+0x38/0x60
  Call Trace:
   tsinfo_prepare_data+0x82/0xb0
   ethnl_default_doit+0x213/0x470
   genl_family_rcv_msg_doit+0xdd/0x110
   ...

Fixes: 96f358f75d1a ("eth: fbnic: add ethtool timestamping statistics")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261117215416.1901246-4-dimitri.daskalakis1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
index cb4258bd20538..ae32b5d55d139 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
@@ -1728,6 +1728,9 @@ static void fbnic_get_ts_stats(struct net_device *netdev,
 	ts_stats->lost = fbn->tx_stats.twq.ts_lost;
 	for (i = 0; i < fbn->num_tx_queues; i++) {
 		ring = fbn->tx[i];
+		if (!ring)
+			continue;
+
 		do {
 			start = u64_stats_fetch_begin(&ring->stats.syncp);
 			ts_packets = ring->stats.twq.ts_packets;
-- 
2.53.0



