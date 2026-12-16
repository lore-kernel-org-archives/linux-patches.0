Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445141;
	b=SJCB9U6kHY42oCAvSvlnp7xmO5w7bBmU8m1Lgk+4TYjHXT8GmGJZwCGXwFzVTkzgxOmo
	 MO6ks0KrMMd18udJmrjRhup05xqLha++mlSt4i3egIUKXJVszeni+raR+Kpj+62zdeJFO
	 M3Hkur2DVBrMVxN/taTlg6ktYmbmG9Dgseuzk11d8Cff4qpStV10u5Ca9sAOmrK4KbqIw
	 q/dk5WJlguQdLB2GE4uUwgOR0RXNA+2cB7W/PCzgqsbcIPnorQZhItvHA0G/Nh8NUeioX
	 230gjRGphaKZD6Ehw0jrchUeL/s+5WcidtfLV3f6q3BRKOjUuqKILNCCGZHZe7PjgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHzKARlw8hsxD9OPJmLcJXNi7zuO7bQ2fjrkE7UWEu4=;
	b=ZrXKmGRwMl2X+0v/Fu8oElxHL6Afu7hrqbNNsxJkl+9N4UTE4IrPXEY6Fa29Rhc6ThCV
	 l+ztLw0K+DeSIne6zsZwvHk7mMEbSw2tjTO0vfpwrm9F/4tJ2kdajzbYkbLwveKy1Al2b
	 PVP5CxIUznU+6jEoNigQFkbiwJe8s+5d/dtuiPHBKtaii9GfFO3orkrzuVluW9G7IDKs3
	 F3t+WuddPF3XEgfuplxNn7GLFlVe7VaTQ8VSdRc58ZpD2uMRL7iZ8l+lmf3XNdUq8/3Ra
	 SC5t+gW9tPM/GME69Od4il+qHUbF6KDqF+qaAS9c8qslT4RnQj4JWLb8F4RQzVbqpVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cTbzvZJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11389606A31D;
	Wed, 16 Dec 2026 18:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cTbzvZJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FAA61F00936;
	Wed, 16 Dec 2026 18:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445140;
	bh=xHzKARlw8hsxD9OPJmLcJXNi7zuO7bQ2fjrkE7UWEu4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cTbzvZJ4h3J/vSIfc6f9jmayq5Y9+OF0PV7RJxK3Uz/epMIStVh3UB1CtGIdu6c/u
	 ktbO6j+aZeWJYOgrUJg22Pr0KDxz3xOJsus1q5tGDXqHTxtbvVGdPAaEwdDXSGT8uk
	 +f0wXLIMInYh4rM6Obu38hwUiP2Czhy4i7IZjWvE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 352/540] Bluetooth: hci_conn: Terminate a BIG before its periodic advertising
Date: Wed, 16 Dec 2026 15:50:09 +0100
Message-ID: <20261216145256.044200642@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

[ Upstream commit 8b55108e8ebf0c8b670035066afc42f70e9543e0 ]

terminate_big_sync() disables the periodic advertising of a broadcast
source and removes its advertising set first, and only then terminates
the BIG: the same order in which they are created rather than the
reverse. Every BIG has an associated periodic advertising train, which
carries its BIGInfo ([Vol 6] Part B, Section 4.4.6.9), and the BIG
exists until the controller reports HCI_LE_Terminate_BIG_Complete
([Vol 4] Part E, Section 7.8.105), so removing the set first leaves a
BIG without its train.

Steps to reproduce, with btmon running: open an ISO socket for a BIS
with BT_ISO_QOS and BT_ISO_BASE, connect() it, which creates a BIG
with that one BIS, and close() it 3 s later.

A Synaptics SYN43756 controller, with a 6.18.2 based vendor kernel,
answers LE Terminate BIG with a Command Status, then sends 2690 vendor
events instead of LE Terminate BIG Complete and answers no command
after that, in 5 of 5 runs:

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
          Status: Success (0x00)
  < HCI Command: LE Terminate Broadcast Isochronous Group (0x08|0x006a)
          BIG Handle: 0x01
  > HCI Event: Command Status (0x0f) plen 4
          Status: Success (0x00)
  > HCI Event: Vendor (0xff) plen 244

The Zephyr controller (on an nRF54L15), with a 7.3-rc2 based kernel,
does not remove the advertising set of a BIG, in 5 of 5 runs:

  < HCI Command: LE Remove Advertising Set (0x08|0x003c)
  > HCI Event: Command Complete (0x0e) plen 4
          Status: Command Disallowed (0x0c)
  < HCI Command: LE Terminate Broadcast Isochronous Group (0x08|0x006a)

  Bluetooth: hci1: Opcode 0x203c failed: -16

It terminates the BIG, but the advertising set stays in the controller
and as an advertising instance in the host.

Terminate the BIG first, and make hci_le_terminate_big_sync() wait for
HCI_LE_Terminate_BIG_Complete, as hci_disconnect_sync() waits for
HCI_Disconnection_Complete, before the advertising is disabled and
removed. A controller that does not send the event delays the teardown
by HCI_CMD_TIMEOUT, after which the advertising is disabled and removed
as before. hci_iso_term_big_sync(), which terminates a BIG created after
its BISes were closed, waits for the event too. The wait is in the
cmd_sync work, so the teardown of one BIG cannot interleave with the
creation of the next one on the same advertising set.

With that, both controllers send LE Terminate BIG Complete, and the
periodic advertising is disabled, the advertising disabled and the set
removed after it, all with Success, in 5 of 5 runs with each.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Signed-off-by: Michal Dzik <michal.dzik@streamunlimited.com>
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Used the existing connected-stream count check in place of the missing big_term flag. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci.h      |  2 ++
 include/net/bluetooth/hci_sync.h |  2 ++
 net/bluetooth/hci_conn.c         | 20 ++++++++++++--------
 net/bluetooth/hci_sync.c         | 11 ++++++++---
 4 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 909ae513be6c2..8d720efa701dc 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -2751,6 +2751,8 @@ struct hci_evt_le_create_big_complete {
 	__le16  bis_handle[];
 } __packed;
 
+#define HCI_EVT_LE_TERM_BIG_COMPLETE	0x1c
+
 #define HCI_EVT_LE_BIG_SYNC_ESTABILISHED 0x1d
 struct hci_evt_le_big_sync_estabilished {
 	__u8    status;
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index e12272de616ba..e4af4970e9268 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -112,6 +112,8 @@ int hci_start_per_adv_sync(struct hci_dev *hdev, u8 instance, u8 data_len,
 			   u8 *data, u32 flags, u16 min_interval,
 			   u16 max_interval, u16 sync_interval);
 
+int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance);
+
 int hci_remove_advertising_sync(struct hci_dev *hdev, struct sock *sk,
 				u8 instance, bool force);
 int hci_disable_advertising_sync(struct hci_dev *hdev);
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 327c73431fb96..17939531769c5 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -844,20 +844,24 @@ static void find_bis(struct hci_conn *conn, void *data)
 static int terminate_big_sync(struct hci_dev *hdev, void *data)
 {
 	struct iso_list_data *d = data;
+	int err = 0;
 
 	bt_dev_dbg(hdev, "big 0x%2.2x bis 0x%2.2x", d->big, d->bis);
 
-	hci_remove_ext_adv_instance_sync(hdev, d->bis, NULL);
-
-	/* Check if ISO connection is a BIS and terminate BIG if there are
-	 * no other connections using it.
+	/* Only terminate BIG if no other BIS is connected. Terminate it
+	 * before the periodic advertising that carries its BIGInfo, in the
+	 * reverse order of creating them: some controllers fail to terminate
+	 * a BIG whose advertising set has already been removed.
 	 */
 	hci_conn_hash_list_state(hdev, find_bis, ISO_LINK, BT_CONNECTED, d);
-	if (d->count)
-		return 0;
+	if (!d->count)
+		err = hci_le_terminate_big_sync(hdev, d->big,
+						HCI_ERROR_LOCAL_HOST_TERM);
+
+	hci_disable_per_advertising_sync(hdev, d->bis);
+	hci_remove_ext_adv_instance_sync(hdev, d->bis, NULL);
 
-	return hci_le_terminate_big_sync(hdev, d->big,
-					 HCI_ERROR_LOCAL_HOST_TERM);
+	return err;
 }
 
 static void terminate_big_destroy(struct hci_dev *hdev, void *data, int err)
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index fec8da2857664..b31e31b6cba2b 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1849,7 +1849,7 @@ int hci_start_ext_adv_sync(struct hci_dev *hdev, u8 instance)
 	return hci_enable_ext_advertising_sync(hdev, instance);
 }
 
-static int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
+int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 {
 	struct hci_cp_le_set_per_adv_enable cp;
 
@@ -2302,8 +2302,13 @@ int hci_le_terminate_big_sync(struct hci_dev *hdev, u8 handle, u8 reason)
 	cp.handle = handle;
 	cp.reason = reason;
 
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_TERM_BIG,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	/* Wait for HCI_LE_Terminate_BIG_Complete, so the periodic advertising
+	 * of the BIG is not disabled while the BIG is still being terminated.
+	 */
+	return __hci_cmd_sync_status_sk(hdev, HCI_OP_LE_TERM_BIG,
+					sizeof(cp), &cp,
+					HCI_EVT_LE_TERM_BIG_COMPLETE,
+					HCI_CMD_TIMEOUT, NULL);
 }
 
 int hci_schedule_adv_instance_sync(struct hci_dev *hdev, u8 instance,
-- 
2.53.0



