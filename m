Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917730;
	b=Ez2dxVJ1+UEDaQ2RxW5SniAUqFdBhKUMr4bRY//bv02oQyFgC7LSNcuHuYEnSEj67lAZ
	 mmjmkJFNywY0NGf3Fcx216OBC7noDepYL5jJ7LyPxMg5Oewh+jDo1LCgHScT5ItFSW0+f
	 AebKxaW2cE35P0Pp4vvT6gJ53MI6dIzS7vcBKSzLeIMrkJ+VMBeWlbQeowugFhRRWe+X8
	 0KHeaAOFqpTQ1GxVroU5tvYRDQcjKFl/kQyx1uvOcEhHMo5yv/DCQgQrRT3uQfWxpIys/
	 WK2U61uWhViSoF02MsZ4hZfgoBlTZmyREmFdCHfZ1rGT7rEEWYmUReEidombdynEA2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gds0tL6fks6EvQyIfXQ2C4dBxwDrBISNDETPaYSyIzw=;
	b=2qfMAwb6y8uTst99D/YxbKyOih4kxtpViARhCG4mGlUqCfGEYnLrGnqcz8VPDgngbP6Q
	 OC0z7V/4pGf11GuxaDlMqjXGf3+DytRFev1xcNnM/Ogr9fI7ORpl3wC3sbJYQKuS+SCIM
	 yRcZ03S/UqfJgLe8XdUdIB1Hq/Ftp+Jggr1Yso3goO4agPyhWwKBPOXCdi9ccwyx8amw0
	 lBfH+E1ynT/tDfaLzRkqgZhp2CXzPy6AWlfTeoK+zgSvwtwtc0QbiEc3Og3zlsuVMJYgv
	 jyfXZpHLPrsk9nwefrNETSzUjDT3aCbrnskkNJ/F4IEQ+Ggc34Dz6QXRWhrdxqu/CJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cdc3QD7E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245FA606A31D;
	Thu, 10 Dec 2026 15:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cdc3QD7E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 343BF1F0092B;
	Thu, 10 Dec 2026 15:48:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917729;
	bh=gds0tL6fks6EvQyIfXQ2C4dBxwDrBISNDETPaYSyIzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cdc3QD7EHVF1UpPAFSYpyhvc5BU5cN3YZ30eVJkHkuOdFigwgsaJkxdcMGf2cincW
	 paaZBTOcZD7gUAM4f9onN11cbBFM33ppX8xrEF1lS3jj0jzj90vRZ+GgfBwPJPf49f
	 H97Sgb3SN7GlWqHjhN7yLeP6NAUgL0zNEzVDU8T8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 333/443] Bluetooth: L2CAP: Hold incoming data until encryption key size is known
Date: Thu, 10 Dec 2026 14:38:56 +0100
Message-ID: <20261210134028.959811184@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 5d005ded2cb14531c4d4ab5d02383407c75dbee6 ]

Once encryption is enabled on an ACL link, the encryption key size is
read from the controller, using hdev->min_enc_key_size in the meantime.
Data received before the reply is processed with that key size, so a
peer starting SMP over BR/EDR right after encryption, which it may do,
gets its Pairing Request rejected with "Encryption Key Size" whenever
the pending security level is FIPS, as that requires a 16 octet key:

  > HCI Event: Encryption Change (0x08) plen 4
  > ACL Data RX: Handle 1 flags 0x02 dlen 11
        BR/EDR SMP: Pairing Request (0x01) len 6
  @ MGMT Event: Authentication Failed (0x0011) plen 8
        Status: Authentication Failed (0x05)
  < HCI Command: Read Encryption Key Size (0x05|0x0008) plen 2
  > HCI Event: Command Complete (0x0e) plen 7
        Key size: 16
  < ACL Data TX: Handle 1 flags 0x00 dlen 6
        BR/EDR SMP: Pairing Failed (0x05) len 1
        Reason: Encryption key size (0x06)

Mark the connection with HCI_CONN_ENC_KEY_SIZE_PEND while the key size
is read and hold incoming L2CAP data back in pending_rx meanwhile,
processing it once the reply is handled.

Found with mgmt-tester "Pairing Acceptor - SMP over BR/EDR 2" under User
Mode Linux time travel, where the emulated peer always replies before
the key size is read.

Fixes: e3f6a257a73d ("Bluetooth: Use actual encryption key size for SMP over BR/EDR")
Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Adapted the shared helper's pending-flag logic to both direct key-size command sites using &conn->flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci_core.h |  1 +
 net/bluetooth/hci_event.c        |  7 +++++++
 net/bluetooth/l2cap_core.c       | 16 ++++++++++++++--
 3 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_core.h
index 1526cc7484104..1bb1c32e04052 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -948,6 +948,7 @@ enum {
 	HCI_CONN_SCANNING,
 	HCI_CONN_AUTH_FAILURE,
 	HCI_CONN_PER_ADV,
+	HCI_CONN_ENC_KEY_SIZE_PEND,
 };
 
 static inline bool hci_conn_ssp_enabled(struct hci_conn *conn)
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index dee18cbed98d9..d1e1d29ce2abd 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -740,6 +740,8 @@ static u8 hci_cc_read_enc_key_size(struct hci_dev *hdev, void *data,
 		goto done;
 	}
 
+	clear_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->flags);
+
 	/* While unexpected, the read_enc_key_size command may fail. The most
 	 * secure approach is to then assume the key size is 0 to force a
 	 * disconnection.
@@ -3241,8 +3243,10 @@ static void hci_conn_complete_evt(struct hci_dev *hdev, void *data,
 					conn->enc_key_size = HCI_LINK_KEY_SIZE;
 				} else {
 					cp.handle = cpu_to_le16(conn->handle);
+					set_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->flags);
 					if (hci_send_cmd(hdev, HCI_OP_READ_ENC_KEY_SIZE,
 							 sizeof(cp), &cp)) {
+						clear_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->flags);
 						bt_dev_err(hdev, "sending read key size failed");
 						conn->enc_key_size = HCI_LINK_KEY_SIZE;
 					}
@@ -3701,8 +3705,11 @@ static void hci_encrypt_change_evt(struct hci_dev *hdev, void *data,
 		}
 
 		cp.handle = cpu_to_le16(conn->handle);
+		/* L2CAP holds incoming data back until the key size is known */
+		set_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->flags);
 		if (hci_send_cmd(hdev, HCI_OP_READ_ENC_KEY_SIZE,
 				 sizeof(cp), &cp)) {
+			clear_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->flags);
 			bt_dev_err(hdev, "sending read key size failed");
 			conn->enc_key_size = HCI_LINK_KEY_SIZE;
 			goto notify;
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index ef389e0e212b3..09cc47fcfcc8a 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -7165,7 +7165,11 @@ static void l2cap_recv_frame(struct l2cap_conn *conn, struct sk_buff *skb)
 	u16 cid, len;
 	__le16 psm;
 
-	if (hcon->state != BT_CONNECTED) {
+	/* Also hold data back while the encryption key size is read, as
+	 * the security of the link, e.g. for SMP over BR/EDR, depends on it.
+	 */
+	if (hcon->state != BT_CONNECTED ||
+	    test_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &hcon->flags)) {
 		BT_DBG("queueing pending rx skb");
 		skb_queue_tail(&conn->pending_rx, skb);
 		return;
@@ -7228,7 +7232,11 @@ static void process_pending_rx(struct work_struct *work)
 
 	mutex_lock(&conn->lock);
 
-	while ((skb = skb_dequeue(&conn->pending_rx)))
+	/* l2cap_recv_frame() would queue it all again while the encryption
+	 * key size is read, l2cap_security_cfm() schedules this once known.
+	 */
+	while (!test_bit(HCI_CONN_ENC_KEY_SIZE_PEND, &conn->hcon->flags) &&
+	       (skb = skb_dequeue(&conn->pending_rx)))
 		l2cap_recv_frame(conn, skb);
 
 	mutex_unlock(&conn->lock);
@@ -7799,6 +7807,10 @@ static void l2cap_security_cfm(struct hci_conn *hcon, u8 status, u8 encrypt)
 	}
 
 	mutex_unlock(&conn->lock);
+
+	/* Process data held back while the encryption key size was read */
+	if (!skb_queue_empty(&conn->pending_rx))
+		queue_work(hcon->hdev->workqueue, &conn->pending_rx_work);
 }
 
 /* Append fragment into frame respecting the maximum len of rx_skb */
-- 
2.53.0



