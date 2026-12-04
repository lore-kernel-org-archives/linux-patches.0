Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381906;
	b=lOxnGexXyIZx9OB3BuBRjkwghLWUJQnc8dQrTo4ZOK0j2lix2jM6V6YjZXJvwrvBqWLK
	 vFCyLNOD9nGrvctCYLnlM4hq4+xUY6aFvTejLgOjDAfPqtdr4oaFlqecTriDS5zUGoogM
	 e1x7ynfRmiLCrcqyoGQupsbHDPYNp8nRSmEGvKSa/hyPy/C67pM4TWq+G2hRQXtMmBZkR
	 lH0rQle4EVTaGM1M5Gnm6BRxpNBhuss2S3Si8C/4felOqBOPOniZ9XC3SCYMkvHiIklX4
	 qLbCePlhcdAGqrI+lpLKunzH2EP9TSgk7Kdw4tOqYlZLMaG9NXJadtj4rl7FllNosCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ASdFQVKpzJHDgvFEvLhBWkOe6gLEip3UzVt6I2foBrk=;
	b=ipPJ+W/t5qXgMlRx15QRarFqI57uSgPJPSMd/aPPHdU0uIwBjcsEihp3yeEkMHUUIevr
	 gK3yK2xOdStFtGx0+5VjTo2WqfXrU+Emy0jpCIYHrEQsovvGD4Uak5iipDuFcL/UUiMBk
	 Rcl3bfIfR1oKTMdUSMBxKkGCnoesThCYoEig/UjCWL8zLZ7GUOsDE8scK1avrCv/R9L5l
	 m2gxXSYJuIPC8YdytB6VauEZanXXjwuk6sNFL4ozbUakOpLuijG4rj5cUSKBt5tUi0YFu
	 DzG4/di0D+2Abx2Oo29ZRkPvYp7MeuoaVrc3bbjTk4b3O66CZT0H68kLiWWIPn/LMQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOuvoIqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F4B606A330;
	Fri,  4 Dec 2026 10:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nOuvoIqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F5631F000CE;
	Fri,  4 Dec 2026 10:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381906;
	bh=ASdFQVKpzJHDgvFEvLhBWkOe6gLEip3UzVt6I2foBrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nOuvoIqhuQZHM1MxKLmegOiWVex8yTUmBuQPUROiF9BNFPR/KLMBVDiIa/TzsuC2P
	 VV8aDYOBRJBnCeqZdZr26893MPD76nxE6+8NbWicitqW+ssskHWLxJ9QRuP1En5X1I
	 eFGKrItfYaWcNS4PmsugbJZNQiO4ILkiLFvX7cKI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 223/703] eth: fbnic: skip freed Tx rings in fbnic_get_ts_stats()
Date: Fri,  4 Dec 2026 19:02:02 +0900
Message-ID: <20261204100633.763781156@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index d67be9f1a575f..343e14d09561d 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_ethtool.c
@@ -1633,6 +1633,9 @@ static void fbnic_get_ts_stats(struct net_device *netdev,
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



