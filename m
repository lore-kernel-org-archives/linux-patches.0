Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915826;
	b=rYEhZ5oUDLmDsjyFKxybmfoabuIWFYS0XNRE0Q0S8bzjhsFjyBTY3ZxQBISby/b9F2Ja
	 fpYe+n2+6IxPD9xlsfMMoinrE21AoER57eZyyHZqmrkHmBz/bnSPyCs5GyV4YVdYL9x8U
	 0GtNR6BfbrboFhnUWVUNi8K3FArdSfKWR2QEePsuVvCPROdl2/33jaCrMXZYqIMb1x76O
	 LGJyYN/hJkbWJdzLNj2Ejuj2qHjY601mGu/JGU0b4Q+wFrrFQAaodja+0gHmW2IntlrSb
	 nzeaMfC1Jo2sQ+7ClPjxMWG+0nhsjyfSG4JNgTlhp0Hue6vVu3uT/NHCqtsN+iTv0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6LpSgXqhcbSHXx8FNHmrwjl+BdlflEUTXNTjo8di3s0=;
	b=yzJMEe1FacP7Kxvryed8krzPWjnmzKr6uXXw2+WlkeloKxWeKeUzvfogVmB9/ZMBuDmJ
	 aUaXHUCuRRU6sxeF0PAgkCXlYU2yMz4mTV5TvJbBliX4/lsl+lkr9+JW42EhiJUsB6yrF
	 ii8UrbKUxYJlRrcCj8OMEavR8ouE+DFI/42E9uQTflNIpo075vJ1wGbFWD/ThouCm/4tk
	 tEYt2lMvqyBw/utx23I78T/1tBE3VDG84xEigT7bfkN/qJQ3zryTiFuqDWoFr9y6wBUO9
	 meiO06CszU1DELnLS3Kc5Vegklm1j7yVo3slBWtSvEHYeExJcG2Z52FBfDw3LjK+tHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMrnhBJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA01606A329;
	Thu, 10 Dec 2026 15:17:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMrnhBJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4EC91F0092B;
	Thu, 10 Dec 2026 15:17:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915826;
	bh=6LpSgXqhcbSHXx8FNHmrwjl+BdlflEUTXNTjo8di3s0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FMrnhBJz9D0QuHEnlGI70Aqdf1KZB5wfYuVeVJiWQ/DuicZA/ujy3+MIBxZn/niIj
	 uWGtprF16pMiVsI5xFVgWLNr0OHjU5Hjz2JqVn6VDI1EqYWQAVhKzCNK+jvtkgtxPb
	 dUX4YsTCc03PE17SlHtWs5U5S21q+UsYIyNGJQ58=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 168/502] Bluetooth: hci_sync: Write the default page timeout to the controller
Date: Thu, 10 Dec 2026 14:35:16 +0100
Message-ID: <20261210134027.656293413@linuxfoundation.org>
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

From: Simon Mikuda <simon.mikuda@streamunlimited.com>

[ Upstream commit 807f90650d22ab96dc8182f223fe99eaf75fb52f ]

MGMT Set Default System Configuration takes a page timeout (0x0007),
and Read Default System Configuration reports it back, but nothing
sends it to the controller: HCI_OP_WRITE_PG_TIMEOUT is defined and
never used. BlueZ's PageTimeout in main.conf therefore has no effect,
and the controller pages for its default 5.12 s. A page sent without a
clock offset can need longer than that, so connecting to a device fails
with a page timeout that a longer setting was meant to avoid.

Write the page timeout during BR/EDR init when one is set, as every
reset puts the controller back to its default, and write it at once
when it is set while the controller is up. Zero, its value until it is
set, leaves the controller's default.

Steps to reproduce:
1. Set PageTimeout = 16384 in the [BR] section of BlueZ's main.conf
   and restart bluetoothd.
2. btmon shows no HCI Write Page Timeout, and connecting to a device
   that is out of range still ends with Page Timeout after 5.12 s.

Fixes: 17896406ff35 ("Bluetooth: implement read/set default system parameters mgmt")
Signed-off-by: Simon Mikuda <simon.mikuda@streamunlimited.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/bluetooth/hci_sync.h |  1 +
 net/bluetooth/hci_sync.c         | 16 ++++++++++++++++
 net/bluetooth/mgmt_config.c      |  8 ++++++++
 3 files changed, 25 insertions(+)

diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_sync.h
index e155ab5aa9b4f..189f50a93a0df 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -129,6 +129,7 @@ int hci_read_tx_power_sync(struct hci_dev *hdev, __le16 handle, u8 type);
 int hci_write_sc_support_sync(struct hci_dev *hdev, u8 val);
 int hci_read_clock_sync(struct hci_dev *hdev, struct hci_cp_read_clock *cp);
 
+int hci_write_page_timeout_sync(struct hci_dev *hdev);
 int hci_write_fast_connectable_sync(struct hci_dev *hdev, bool enable);
 int hci_update_scan_sync(struct hci_dev *hdev);
 int hci_update_scan(struct hci_dev *hdev);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 8f9104b49b4bc..8c335d7a05cce 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3584,6 +3584,20 @@ static int hci_write_auth_enable_sync(struct hci_dev *hdev)
 				     HCI_CMD_TIMEOUT);
 }
 
+int hci_write_page_timeout_sync(struct hci_dev *hdev)
+{
+	__le16 timeout;
+
+	if (!hdev->def_page_timeout || !lmp_bredr_capable(hdev))
+		return 0;
+
+	timeout = cpu_to_le16(hdev->def_page_timeout);
+
+	return __hci_cmd_sync_status(hdev, HCI_OP_WRITE_PG_TIMEOUT,
+				     sizeof(timeout), &timeout,
+				     HCI_CMD_TIMEOUT);
+}
+
 int hci_write_fast_connectable_sync(struct hci_dev *hdev, bool enable)
 {
 	struct hci_cp_write_page_scan_activity cp;
@@ -4181,6 +4195,8 @@ static const struct hci_init_stage hci_init2[] = {
 	HCI_INIT(hci_read_local_ext_features_1_sync),
 	/* HCI_OP_WRITE_AUTH_ENABLE */
 	HCI_INIT(hci_write_auth_enable_sync),
+	/* HCI_OP_WRITE_PG_TIMEOUT */
+	HCI_INIT(hci_write_page_timeout_sync),
 	{}
 };
 
diff --git a/net/bluetooth/mgmt_config.c b/net/bluetooth/mgmt_config.c
index 5146a126660ed..f501db47c1acf 100644
--- a/net/bluetooth/mgmt_config.c
+++ b/net/bluetooth/mgmt_config.c
@@ -121,6 +121,11 @@ int read_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
 	return ret;
 }
 
+static int page_timeout_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_write_page_timeout_sync(hdev);
+}
+
 #define TO_TLV(x)		((struct mgmt_tlv *)(x))
 #define TLV_GET_LE16(tlv)	le16_to_cpu(*((__le16 *)(TO_TLV(tlv)->value)))
 #define TLV_GET_U8(tlv)		(*((__u8 *)(TO_TLV(tlv)->value)))
@@ -250,6 +255,9 @@ int set_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
 			break;
 		case 0x0007:
 			hdev->def_page_timeout = TLV_GET_LE16(buffer);
+			if (test_bit(HCI_UP, &hdev->flags))
+				hci_cmd_sync_queue(hdev, page_timeout_sync,
+						   NULL, NULL);
 			break;
 		case 0x0008:
 			hdev->sniff_min_interval = TLV_GET_LE16(buffer);
-- 
2.53.0



