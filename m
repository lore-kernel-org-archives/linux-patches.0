Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915820;
	b=V7CPDEMPBknGV2DhWOgK5aYNuSD5eRdcBgm+aAwXRNByS4QramHSHd239OkA4YSNd5xo
	 IPZz5p+7AY8adkPcWIH2XuRXbOgae2kjKUw5Dyb9g1CB8QfmhK2NvH5XZ4c+hNVtRxtmu
	 PC9FSyl8iIEekcpSUWJCmvuXFGIi3AsQ6jqxjAryAdOmXHbvDgJrZ62FINmqC19vYqsbP
	 DGaAvcgaNOwYgfRHH/Lg3V55wlZ+vvx+OFl4InDt5y0QOcGG6BhuWF+byXpd9km907Kzd
	 JRq9YZLsNTkGC4aJLCt3DuWv68Hakl31xwWa49bguTouQ9Oq2jKVJQ6Cn47PMD/rOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ebqkk5xA4xndrLqVPUrBemgcLe4J8InW4Qq9RVb9tts=;
	b=P+cTYSPeROwXIhCeiy/XZCIw9wcsprR9Ud7fRfpaD/zhn+OgexVYu4UaQqHepKUtcbCQ
	 aBjzYvwdwvPrQEYBzvVpH15rep5LCC+uBDob66VXQwmeJ1wxFliOZN+d9Av94EsJFjfr4
	 cX6wcdONGew8I77WBjwUOqVgCqgeblq2R3O9pNrCmydlQ5N5LYZE9AbRQqdPloyW+QUoZ
	 MRFW2dfZRQpRXNJbNAR/XDvyLy1jTESbtV2+TsGc3QPDuHdJ8jtDGJqQmO3DLu3vHs/kV
	 cQ0VYPZxgRvkkrkTrsPLynbbZLeJDRagkBbBNSKxboFvwPGwrsFRHMiKWh2sPCcu8WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TjhZu6Va;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B1E606A31D;
	Thu, 10 Dec 2026 15:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TjhZu6Va
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3913E1F00936;
	Thu, 10 Dec 2026 15:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915820;
	bh=Ebqkk5xA4xndrLqVPUrBemgcLe4J8InW4Qq9RVb9tts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjhZu6VaKU4n1xGwy8L61S0kMG+ZmF4DM/EFQ1hjxfg2eFfgwxTnQ5h17rL17HBZC
	 mohWVqV8hHvMUv13swjNmpneIb0vWvFMrr/hvFwx5zThcOXgwZBjxvPmh2UtLf30Da
	 NJNzciuJXGR+GijR7sp+oiZTED2bi5rZR6WyNEsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 166/502] Bluetooth: hci_sync: Dont make a periodic advertising set connectable
Date: Thu, 10 Dec 2026 14:35:14 +0100
Message-ID: <20261210134027.605564201@linuxfoundation.org>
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

From: Michal Dzik <michal.dzik@streamunlimited.com>

[ Upstream commit 592031ccf61e07ffbaae4c3d477f1ec9773b6909 ]

An advertising instance without MGMT_ADV_FLAG_CONNECTABLE follows the
global connectable setting, and so does the instance of a broadcast
source, which create_big_sync() starts with no flag but
MGMT_ADV_FLAG_SEC_2M. Whenever the adapter is connectable, e.g. while it
is discoverable, the set is configured as connectable extended
advertising, and the controller rejects enabling periodic advertising on
it with Command Disallowed ([Vol 4] Part E, Section 7.8.63), so the
broadcast source fails to start:

  Bluetooth: hci0: Opcode 0x2040 failed: -16
  Bluetooth: hci0: Unable to create BIG: -16

Don't let the global connectable setting make an instance with periodic
advertising connectable.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Signed-off-by: Michal Dzik <michal.dzik@streamunlimited.com>
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 829c154b735d2..1a0e2443b19f5 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1469,10 +1469,12 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
 	flags = hci_adv_instance_flags(hdev, instance);
 
 	/* If the "connectable" instance flag was not set, then choose between
-	 * ADV_IND and ADV_NONCONN_IND based on the global connectable setting.
+	 * ADV_IND and ADV_NONCONN_IND based on the global connectable setting,
+	 * unless the instance carries periodic advertising, which can only be
+	 * enabled on a non-connectable advertising set.
 	 */
 	connectable = (flags & MGMT_ADV_FLAG_CONNECTABLE) ||
-		      mgmt_get_connectable(hdev);
+		      (mgmt_get_connectable(hdev) && !(adv && adv->periodic));
 
 	if (!is_advertising_allowed(hdev, connectable)) {
 		if (instance)
-- 
2.53.0



