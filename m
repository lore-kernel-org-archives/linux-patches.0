Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441538;
	b=Ew8GJ4uhZ9ynZ83Td7K8iiOdM7ALz/O+Wuu4ty/S/dlSauL9BQtkpY/wPUUu5j0M1ztE
	 rAbGr6XJaJhQcseM/TB8gYQmQy/eyHaEwG53LR12FSBMkYeVTypBY0w1GzEckceeTnmEs
	 /AYuB7f+/1wfZpvWZl8qWukMendqUbAMUVhp/gQ62W0IejAfSaz/OB/CyTufaNU6QUE62
	 HWqXLkYDxnFNaglpC2/f9+oMmjt/XBBfJp9arOTrJk+xo+m2+mxKF/mJ2wAkvsUvxCq+n
	 cyIEzJt/YONRSC7D+SfRhEUYgHCXaSdNq4EmVye7gob5AnGcgcQN2ctqUjWTgmcih7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f5XuXQcQe83CWSii2ULfLiODxshSO3oMvVIpw6zB50o=;
	b=ghnn0I2cPqdwhCN4lZwIKxYfEpofhmFQdbEBpTIPs13joyRgVNqOMNbcxX+Y/X0N6jkD
	 OuaBrHMzs3/5WMi+eTpRb3JdrsuQJ83bleU26Bak50/wq+CJHiNKs84qRkFIZP0VP1t61
	 v4U+ReHQlHBEjYV55xtYFa1zSW1Vo7M2VZq24ezusWUEHMc3fJVrup3CKYFmtdYr7Q6gf
	 ngy/qbU7BGyu10nO0DmONOUg7gHXkzbkozT0+IErObrq4iCIr5GQ/cQdi59RE16mPdELv
	 gy70b/Ddg8YNvHOgtTnL7lIGmP/bndvGr8nGmqcSZ2AI/JCm6SoKQSbCRRh01uk/tVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vKcTcS7K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BE4606A31D;
	Wed, 16 Dec 2026 17:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vKcTcS7K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1708D1F00936;
	Wed, 16 Dec 2026 17:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441538;
	bh=f5XuXQcQe83CWSii2ULfLiODxshSO3oMvVIpw6zB50o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vKcTcS7KCIPzCj5Aa7XkBihxBE5GyYyIDn1IQNAwO+ieh+mZQvPesHQjioYBuQx8u
	 9w6lZNLoz9z7EvJH2jx383tb1ur9sXeqTYqyCgfKz+AvWkN4T7TS/NhZCYB/h8B4GK
	 APkIykT4BWoVcIRAtNWzizkcZE/VbjriYPQWvJog=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 459/747] Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound
Date: Wed, 16 Dec 2026 15:48:49 +0100
Message-ID: <20261216145318.489049613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit a803233ce7a020f8156bf7ebf44ca3b7babf34ad ]

When a broadcast source BIS is closed, bis_cleanup() calls
hci_le_terminate_big() unless another BIS of that BIG is in
BT_CONNECTED, BT_CONNECT or BT_OPEN. Until LE BIG Complete the BISes of
a BIG are in BT_BOUND, so one that is closed in that time does not see
the others, and the teardown is queued while they still wait to be
connected. The BIG is not marked as created yet, so it is not
terminated: terminate_big_sync() only disables the periodic advertising
and removes the advertising set the BIG is being created on.
hci_le_create_big_complete() then connects the BISes that are still
bound, in a BIG that has lost its advertising.

Steps to reproduce, with btmon running:

1. Open two ISO sockets for one BIG as BlueZ does: BT_ISO_QOS and
   BT_ISO_BASE on both, BT_DEFER_SETUP on the first, then connect()
   both, the second one non-blocking. That connect() sends LE Create
   BIG.
2. close() the second socket right after its connect().
3. Keep the first socket open for 12 s and scan for broadcast sources
   with another device in that time.

With the Zephyr controller (on an nRF54L15) and a 7.3-rc2 based kernel:

  < HCI Command: LE Create Broadcast Isochronous Group (0x08|0x0068)
  > HCI Event: Command Status (0x0f) plen 4
          Status: Success (0x00)
  < HCI Command: LE Set Periodic Advertising Enable (0x08|0x0040)
          Periodic advertising: Disabled (0x00)
  > HCI Event: Command Complete (0x0e) plen 4
          Status: Success (0x00)
  < HCI Command: LE Set Extended Advertising Enable (0x08|0x0039)
          Extended advertising: Disabled (0x00)
  > HCI Event: Command Complete (0x0e) plen 4
          Status: Success (0x00)
  < HCI Command: LE Remove Advertising Set (0x08|0x003c)
  > HCI Event: Command Complete (0x0e) plen 4
          Status: Command Disallowed (0x0c)
  > HCI Event: LE Meta Event (0x3e) plen 23
        LE Broadcast Isochronous Group Complete (0x1b)
          Status: Success (0x00)
          Connection Handle #0: 16
          Connection Handle #1: 17
  < HCI Command: LE Setup Isochronous Data Path (0x08|0x006e)
          Handle: 16
  > HCI Event: Command Complete (0x0e) plen 6
          Status: Success (0x00)

  Bluetooth: hci1: Opcode 0x203c failed: -16

The first socket becomes writable, and LE Terminate BIG is sent only
when it is closed, 11.8 s later. The scanning device did not find the
broadcast in 5 of 5 runs.

A Synaptics SYN43756 controller, with a 6.18.2 based vendor kernel,
answers LE Remove Advertising Set with Success. In 3 of 5 runs the BIS
was connected as above, and when its socket was closed the controller
answered LE Terminate BIG with a Command Status, then sent 2690 vendor
events instead of LE Terminate BIG Complete and answered no command
after that:

  < HCI Command: LE Terminate Broadcast Isochronous Group (0x08|0x006a)
          BIG Handle: 0x01
  > HCI Event: Command Status (0x0f) plen 4
          Status: Success (0x00)
  > HCI Event: Vendor (0xff) plen 244

In the other 2 runs the set was removed before LE BIG Complete, which
then never came, and the first socket was neither connected nor given
an error.

hci_le_create_big_complete() connects every BIS in BT_BOUND, so count
them as users of the BIG too. They were counted until the lookup of any
BIS of the BIG was replaced with lookups by state. With that, neither
controller gets an advertising command before the last BIS is closed,
and the scanning device found the broadcast in 5 of 5 runs with each.

Fixes: d36349ea73d8 ("Bluetooth: hci_conn: Fix running bis_cleanup for hci_conn->type PA_LINK")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Removed the unsupported HCI_ROLE_MASTER argument from hci_conn_hash_lookup_big_state(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index be814985acd9f..8c8b29857f7c8 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -946,6 +946,12 @@ static void bis_cleanup(struct hci_conn *conn)
 		if (bis)
 			return;
 
+		bis = hci_conn_hash_lookup_big_state(hdev,
+						     conn->iso_qos.bcast.big,
+						     BT_BOUND);
+		if (bis)
+			return;
+
 		hci_le_terminate_big(hdev, conn);
 	} else {
 		hci_le_big_terminate(hdev, conn);
-- 
2.53.0



