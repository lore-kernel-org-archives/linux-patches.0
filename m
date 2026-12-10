Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914279;
	b=f+rLHVVHGMfvjgXs9UeDaUPUwi/e/OjAol1txU3c4Tipck49Y14Gsi6/K40TPO/vSnbP
	 2x8NbtZAcDnUUtbTXufNuPwZ7NwW0O5xcO+PxgjY1d89Mdw6YCRuIl3MI06G/azYR9EZG
	 aqt435bEDt0XCw36xrvGVSt2P2avr3TrBP7SHmMKz2k6kq0S+zkNgCnLQnYmRV3O7coTf
	 /eL6FFMQzezrAY6/c1AD50zmwwdOJHhX39oaqx4FOIQboiH0JbICCgLp+TgNAiJKlZDHb
	 1gSSV8M6PuRjmcqdkuUCW2yo6bBYgMvIneHGqwDPHRv8ryDtVnA9EtDUqp5jyas1LGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GcrwxnAkMdMDdgKU6/hzrkBuH2rOsIq5rCiCECfoO80=;
	b=HdD7bNnrAERmkkpwSIqqZ4hp/e+VncoFHlxkCqSZ1BqRdw+sQIQSmgn2WuiHWt4xJJeP
	 RSTpri4QR1PtlFamw0FPhOjHpjUPSZak9wNezLtIhbpzZnOrhtSyoEEF8OshbeS/NbdPN
	 lvB9V/4dAtt+iidnBmqQmTyHKb+iu8iA0xiuTjDCxrHtSs5ybob7mwk6Epjk/z+Xf+Owc
	 zzRnlB3tcFPfz1vyFrcBGM8ZVvW/sTDc+iXBv/EGbdW57WQsJ9JoelzrzvF+b+jj+illw
	 9ybrTtJKf9zl1wWSEkJNi0lAkWrVU7+UgLcFSyejZwlM8bwFgQQ527rUYKQUwWKG3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gsxCiLcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C81606A31D;
	Thu, 10 Dec 2026 14:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gsxCiLcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F001F00A04;
	Thu, 10 Dec 2026 14:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914279;
	bh=GcrwxnAkMdMDdgKU6/hzrkBuH2rOsIq5rCiCECfoO80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gsxCiLcM+zmi+EEYnmgkcwVdd7cjET9TZUjCGq7t+DQ4Jm3Of2bvmlPmzQb+lv9Cn
	 Iqeaus/bfdFzvvESaag5B5oHdIJ06qMViiS6yHiOqMTmnJxHVchn0YccSP7uK37UYO
	 wjXOt8PuYuWh/5y8EAO2W5Eu1/4JrFWk133K7bls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Dzik <michal.dzik@streamunlimited.com>,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 210/592] Bluetooth: hci_conn: Terminate a BIG before its periodic advertising
Date: Thu, 10 Dec 2026 14:34:41 +0100
Message-ID: <20261210134037.806573682@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci.h |  2 ++
 net/bluetooth/hci_conn.c    | 17 +++++++++++------
 net/bluetooth/hci_sync.c    |  9 +++++++--
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index 4a3c99d1aabc1..47da33a5fa1d6 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -2831,6 +2831,8 @@ struct hci_evt_le_create_big_complete {
 	__le16  bis_handle[];
 } __packed;
 
+#define HCI_EVT_LE_TERM_BIG_COMPLETE	0x1c
+
 #define HCI_EVT_LE_BIG_SYNC_ESTABLISHED 0x1d
 struct hci_evt_le_big_sync_estabilished {
 	__u8    status;
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 10a7eedfe4a62..12c7ad5cbbdde 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -791,18 +791,23 @@ static void bis_list(struct hci_conn *conn, void *data)
 static int terminate_big_sync(struct hci_dev *hdev, void *data)
 {
 	struct iso_list_data *d = data;
+	int err = 0;
 
 	bt_dev_dbg(hdev, "big 0x%2.2x bis 0x%2.2x", d->big, d->bis);
 
+	/* Only terminate BIG if it has been created. Terminate it before the
+	 * periodic advertising that carries its BIGInfo, in the reverse order
+	 * of creating them: some controllers fail to terminate a BIG whose
+	 * advertising set has already been removed.
+	 */
+	if (d->big_term)
+		err = hci_le_terminate_big_sync(hdev, d->big,
+						HCI_ERROR_LOCAL_HOST_TERM);
+
 	hci_disable_per_advertising_sync(hdev, d->bis);
 	hci_remove_ext_adv_instance_sync(hdev, d->bis, NULL);
 
-	/* Only terminate BIG if it has been created */
-	if (!d->big_term)
-		return 0;
-
-	return hci_le_terminate_big_sync(hdev, d->big,
-					 HCI_ERROR_LOCAL_HOST_TERM);
+	return err;
 }
 
 static void terminate_big_destroy(struct hci_dev *hdev, void *data, int err)
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 19ecb568c2cb5..dbb0bc8e1bb91 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -2164,8 +2164,13 @@ int hci_le_terminate_big_sync(struct hci_dev *hdev, u8 handle, u8 reason)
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



