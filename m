Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910636;
	b=GTuYq3V5qIy4vzERQTJoGAkTFk0ZeBRI205tWheUmMKlxiyUuUGvaZA15ebF3Koc/+4d
	 TFjAxd3iv9L4oO1YlnvnBcwHQjGfqjXbBVKu58lNY5Zh0STZeDavOynI3MscYfs7Dn7OL
	 v7ldECNgr9mdcDNqsHxB7oPPxoZphEdOLMWxRMM1EwNi1KqFgv6nFeax5RWMiWdMKYKAL
	 yQp7GAw7Ion410N6FwiNocu6iau7MoEb1SHwbgcI3fd8EPraQEZWCXmi2Cz8IeqvotC/s
	 nnqjDtPY31t/6hDlQX88WWltBNxFZyBowVbUF18u4uu7+qpDratp+pTLAvwfeH/LCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7BvuBwtfEglCgucX//r3yT+QNiSN5Q9XzQr9VfJsNcM=;
	b=M/+pT9oqESpmzKRfiDcMeSFzhbtdVVB+7HygEn9Zxir2N0AP0yFi9ag/VQzjmHgPV3ll
	 6y1s2MSrSQW92lXRV4qrtaMW0agMppF7d2j9r55f7JcF3VbABbr45Q3vf1QzI2CfeRV/f
	 S60Ehw9+BW5WZuIeIhKakBrQJhMLKUn3Z5BKbP2fuzRjudNJVjhz2quC+zeRgK37i6QMU
	 5BAEXSg5pHATBJcHBli+XTodevH/Y4DkkBGRjg8QVSLd8nMQ+ZRh1d1TP8JNkHLgrx9/a
	 3OV8iwFbbGiKA9N/6yoGDxdxSbjbmt64z1s/kYkd+kRvUV4/Q3weycTnSg6TmiLwnEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pYXqa53+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44125606A31D;
	Thu, 10 Dec 2026 13:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pYXqa53+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983611F0092B;
	Thu, 10 Dec 2026 13:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910636;
	bh=7BvuBwtfEglCgucX//r3yT+QNiSN5Q9XzQr9VfJsNcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pYXqa53+29BkTkxXns9afJhqIst3sCZNkOb4XzPFm4yQNlXjZp67lrJsLQzVKaOYN
	 Hw1RNF6o1eU/4t5srE2gcOmvSIPfNJgp3tCaADlE4cV1s3BDuKSpTP4fTidNGOeynQ
	 5Xw2Mv940d191AjAGCFL3w1euK3oboViwFrDIae0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 183/509] Bluetooth: hci_sync: Dont make a periodic advertising set connectable
Date: Thu, 10 Dec 2026 14:35:30 +0100
Message-ID: <20261210134028.218170175@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 54ecb0a79f946..ea2019697f024 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1484,10 +1484,12 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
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



