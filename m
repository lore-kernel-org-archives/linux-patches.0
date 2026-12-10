Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910675;
	b=OAqpAoAchxc/m1qwmrDFOFyhqVrEaXN2G2zeELMxJIEVhp7qpkdf47NuAqywiFffHCes
	 dVsnNEn7Q4uLuL/tSMoL4p5EclEMGOUe+l5VN9JTodeKDxbZ2vkib5Afih0sgSz9tRi3H
	 AzS4IzchP+Gtx6PwBDi9v1XMY+mnndyji21cmYXgy9PglDWX++GcndrZhOm10150hCuR2
	 k1/59Rf5TAISAyrXHtvfYSRnTNk1rhcTK0/qeYyHg+sVbvtQZDjPm2dJCq4eFi7Ta91ve
	 yJdKK3ECSPM91lQ9JVMzlZd6HgabrQiWl/XYhkatX7C8Z6LaY7NPCfa6slD+O2Ucy2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bAhw9NqELO4R65IeZ919RfmXZSSV5SJclCddLezsuVg=;
	b=gZ7qI+udHy+INQeAlYzFpWjybqFtBJxADh7LDb6Pbm9/DldyJkgW5yeecPy0agdHtrgk
	 arCsCdRKtv9CQH/KsXaCuSeJ/XRFOldRrwu++6+LCtAWXxYV8EQEXihLgGOoeCKTp16Bf
	 lVhUXYBhojbt3aXLpZfwtQVtSueXjJUkf9uobiN018CnCAhtQXNUUlXedpU1ogmacAgOM
	 QdZoz5O6e4iAPGdvnRbJjzMBFtxOxkWn4PLQVo+8W5UubKI65TgO7dWcvIO0flBxYfxgY
	 o6a+gKGwgNmVuBprFCwfiNxxunz0d+6TkbFW6RX+pRWI9eRF9I+uNY0c00vOjLISu1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WqNqIX4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C0B606A329;
	Thu, 10 Dec 2026 13:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WqNqIX4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2F061F0092B;
	Thu, 10 Dec 2026 13:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910675;
	bh=bAhw9NqELO4R65IeZ919RfmXZSSV5SJclCddLezsuVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WqNqIX4mmvT1cRKKIN9auM3lJ6WtQuFwvXj+PdDJEtl/494hMYWuhLwQS8d+Z0i8g
	 kOhOweMHZ8tsCqp8iUPKZGtTg0/Siylm0uV7Emaqykv4V2SBgQrAtJPcubVBdQwfwk
	 q5d7HQrn6cVfS7vS3dyg1mf8bLULKDR8R9nooHuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 195/509] Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound
Date: Thu, 10 Dec 2026 14:35:42 +0100
Message-ID: <20261210134028.540698123@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_conn.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 513505e456277..240431de093bc 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -957,6 +957,13 @@ static void bis_cleanup(struct hci_conn *conn)
 		if (bis)
 			return;
 
+		bis = hci_conn_hash_lookup_big_state(hdev,
+						     conn->iso_qos.bcast.big,
+						     BT_BOUND,
+						     HCI_ROLE_MASTER);
+		if (bis)
+			return;
+
 		hci_le_terminate_big(hdev, conn);
 	} else {
 		hci_le_big_terminate(hdev, conn);
-- 
2.53.0



