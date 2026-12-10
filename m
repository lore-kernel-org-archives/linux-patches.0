Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910647;
	b=HF+mC4fuah8Yi9G+sSNBjrM2oD338iOH+emxp0zjHHlcfypZLFeJuQmsIX6QOhqIf0Sw
	 fJ1KVTgzc+XkgfapowLgDvRoWAEO9LvSePQEFO+N92JWrppGMH1vuinFR+ReGsQ6bDMXw
	 pLwrUvSRun726i2f+5XN2aB+koZswxELD6naCdl03zS3ZLDOPYOdIm17SXmRXiuITYtMX
	 fvusRFLfJ866KeJaksKKHbmvfdDOTGeJzEpBa3mHh4WtdUD6FXcuwgOQNNSKLixxqGZxM
	 rx972OfS5fbbQwxJPa0Tc7G45HXFcmOXJN0+7g+X+8vCG3M/Swf3dV3UuzcUe6ZrOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OURZA7pGhuhL/QIc3gzGgTNStOHUCaq53t5E2LP17Wc=;
	b=c+9oifwhVQIzbT8dc+73vhGIyPONB2BRQmjX6E0/M30l+u7SEPfBRjhDa2sXU6aTvGG5
	 4DQa9oKh5EyUX9fJ+tp582JK6uorJyypmBXeJLDnLog6Qd/CkLetHJ29BMY8SNEB3NT0P
	 l9+hMY3yScEloBFyI8Q6W8KaXfzc3yYhHS4wBwexZQsHBQNAcwAQz2Zf3WmQcInl0GNs1
	 2t7nvQkUiaxegTfgcN9hzStweD8hN0gqH4x90ZhUBM34Gu0j09Teisx0Wwkb8ruLN4bo7
	 OEc7CDl98D79C261UotjbVd07gCT+I/sdFjFGnlz7paUMtQ6wb39AjL/ToRTNOdTruA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ju1qhVOA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803A9606A336;
	Thu, 10 Dec 2026 13:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ju1qhVOA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3501F0092B;
	Thu, 10 Dec 2026 13:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910647;
	bh=OURZA7pGhuhL/QIc3gzGgTNStOHUCaq53t5E2LP17Wc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ju1qhVOAu+l13hgIDNn5GFQDyczm8CM75uExg9a8HTvmJD3bifOLeo3+MVqHh+D8E
	 XGfdSaHyB7TAVXBFO26peLun+6Kyg5D82Y5Kx5fJz8e2jeVy6Gn5bX9pEVty7XLHIA
	 s9fAurOUp+U8g1vU3dK3aYriyZyoA0QqcjDr/XAc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Mikuda <simon.mikuda@streamunlimited.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 186/509] Bluetooth: hci_sync: Write the default page timeout to the controller
Date: Thu, 10 Dec 2026 14:35:33 +0100
Message-ID: <20261210134028.299960539@linuxfoundation.org>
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
index 59cb918d1405b..26333d27bd96b 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -132,6 +132,7 @@ int hci_read_tx_power_sync(struct hci_dev *hdev, __le16 handle, u8 type);
 int hci_write_sc_support_sync(struct hci_dev *hdev, u8 val);
 int hci_read_clock_sync(struct hci_dev *hdev, struct hci_cp_read_clock *cp);
 
+int hci_write_page_timeout_sync(struct hci_dev *hdev);
 int hci_write_fast_connectable_sync(struct hci_dev *hdev, bool enable);
 int hci_update_scan_sync(struct hci_dev *hdev);
 int hci_update_scan(struct hci_dev *hdev);
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index b5b71bb012fe7..50e265ed47b64 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -3857,6 +3857,20 @@ static int hci_write_auth_enable_sync(struct hci_dev *hdev)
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
@@ -4464,6 +4478,8 @@ static const struct hci_init_stage hci_init2[] = {
 	HCI_INIT(hci_read_local_ext_features_1_sync),
 	/* HCI_OP_WRITE_AUTH_ENABLE */
 	HCI_INIT(hci_write_auth_enable_sync),
+	/* HCI_OP_WRITE_PG_TIMEOUT */
+	HCI_INIT(hci_write_page_timeout_sync),
 	{}
 };
 
diff --git a/net/bluetooth/mgmt_config.c b/net/bluetooth/mgmt_config.c
index 834220072450f..1ed6a07abad04 100644
--- a/net/bluetooth/mgmt_config.c
+++ b/net/bluetooth/mgmt_config.c
@@ -135,6 +135,11 @@ int read_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
 	return ret;
 }
 
+static int page_timeout_sync(struct hci_dev *hdev, void *data)
+{
+	return hci_write_page_timeout_sync(hdev);
+}
+
 #define TO_TLV(x)		((struct mgmt_tlv *)(x))
 #define TLV_GET_LE32(tlv)	le32_to_cpu(*((__le32 *)(TO_TLV(tlv)->value)))
 #define TLV_GET_LE16(tlv)	le16_to_cpu(*((__le16 *)(TO_TLV(tlv)->value)))
@@ -268,6 +273,9 @@ int set_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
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



