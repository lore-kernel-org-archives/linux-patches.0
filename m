Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917162;
	b=3VCWUVsaR6mQ0v88jZvpX1P/3nawXJpvnJhvum3lv+Z5TB7XYxHfZXjb2DIdtysgwemT
	 X1kspSPToc7lTW1Ag2jJ/Fz+RQ7XsclyaX5xklxX4dAGIN0pN99GrJVFpqLEEgDV07KhH
	 nlqWT2jibUCGslev82B+1FzKZBazKiqYCqoaA1PLO24od0ahuAsYR0Ly/7xlVkmjzRBcW
	 xqoJRa0NQALgGmi29ec7ZuAP+xVqf9ic8taLr5UPc4IrFLIVtjmfNNHWwdUTs8noskwni
	 F1kvleLcX/wTUuj6i2XT8L+hR+xslN8lryncFSzj4hxvNXyR1k8Tb7uEA0KTzILrYDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917162;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FdRa3hZWB6Bq0w8MtHSMOsxHEbOctjsDHHanl2faFQI=;
	b=0+kJuB8nrtvBTO2IMfh9cg/eXD0N+3T7l7TSDA3E12eX9oVfLD/o4qa3MDPgsmf6IGJM
	 OwnxIslGFqt8OthLosN7vKRScIzW27PSHzE14Pyhuu484K1GE5MdSoJ7r2FtSAhsI0f0F
	 GPUpFQI66tdZYKe0DL2xDFx14ICM0Q6XitfHTDWsWd7OZFm80OrGiHu2qVbGevvWntpzH
	 JS394UFIPt8uPSYxmzuWI8l4zZDQiSL/g4Ni4rdpvYRjAjpJsX2u6ghy0JkaTQ5v8oghC
	 E81zHZ+WWDqhMWbn//stgiZwurH9kTLmnvq1Tf8X1rct0wPzjM3TGHQTVL8mKfRDWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="T/0i8rxo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536AB606A31A;
	Thu, 10 Dec 2026 15:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T/0i8rxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95661F00A13;
	Thu, 10 Dec 2026 15:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917162;
	bh=FdRa3hZWB6Bq0w8MtHSMOsxHEbOctjsDHHanl2faFQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T/0i8rxohZT//idsdL0kUXiKesU3DtAuoKqdcCAaeW9wdO5JmcD4uUNtDsBqK7yrA
	 WvpI1+N0vzEW2vUEx+0rEHdDXQxmFxUbyM02VZ4WiQM6ZT+2nLXMDlK7bXrbIAvisa
	 /Q5bO4EXVkfw6Kd9x3AthRtZgcvuZXgRvUb6WKcs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 131/443] Bluetooth: hci_sync: Dont make a periodic advertising set connectable
Date: Thu, 10 Dec 2026 14:35:34 +0100
Message-ID: <20261210134023.525116681@linuxfoundation.org>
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
index c80466d49114d..55919747022af 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1494,10 +1494,12 @@ int hci_setup_ext_adv_instance_sync(struct hci_dev *hdev, u8 instance)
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



