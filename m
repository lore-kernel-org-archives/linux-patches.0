Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914895;
	b=EruXBRDQmdfLFE5lFZ76+2jhHRUP2LpkxqEUrqhuf2EC26wsPjbLO9T6b/soQAf74b2j
	 TlKFN7xIRXhSmNo1Rh8yNC03zEDcfzfbRPqAdWZn1A/L1J90KjGARjr+tgAIe2b0onmuJ
	 ldVST03lIDCBKgkvRG5S8H+H+R3fE1m9QW7JjjL6NnrjIf6zR6yBf5u67TRSv9fZmAdPA
	 jrc6QYXCzdV9QuE0otxvl7NFkEyJN6PA0gIZwIdyAJ0B08CmcCvIpk0LpRk6ee5HI9RMY
	 cm9Ix+MLdikPch4wMnE0H3NgTcj6HKGx6bIOgjoA3B7gl0ipbIxVu9+GoHeK7E27UfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914895;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tOgOSPDb36YrOrButmy74AhHRXGfQtM2F1Xk7NEbMf8=;
	b=BaIs4qD7BfZxLAmVO7kJIAVFJYsl9Y3udrWoEOGw22ZfOJzjGl9tr2WWzP2bDFA6jvqQ
	 aOIqfWsd+5OvlKXjPSEXz38sHHFdThdEmPmKLvgDhaT/zDoHUac6+89tar5H5MKZXoWIJ
	 MRCY5s8M2vT6Nv6cWEFO71ObPYTPMhwGmemRWhuVnWAidGSPfNIZO7VTh/Jk2ySiTXde4
	 FwUEeDnfS2lF72V4cNqIRwXmteHJK9dh/Y/lFboxZlw9QqEdjIa0NpzxX4IFwnHLofDUx
	 u9SLBGOwUjXPV+9EgR2x8UkQGEAeSPND71gHu6uv5SaS55cNpjoLDrYK6YAIfIu3LMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KQOV2kFC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B302F606A32F;
	Thu, 10 Dec 2026 15:01:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KQOV2kFC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB3E1F00936;
	Thu, 10 Dec 2026 15:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914895;
	bh=tOgOSPDb36YrOrButmy74AhHRXGfQtM2F1Xk7NEbMf8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KQOV2kFClyhKYf1g1NARJQjR5ywamdcJFQJ0REuH8D7x693c9iBiDv7KKQS1cUWo1
	 FsW65Kmk200gbVASgT9GbcDX53yih3zZRB1z8OzrtRXL9IpndHFeLPkv/rDFMouth8
	 Zv6tGZaf8vdjlEfeZAWNtjaJD3syHak8Umqjc/Tw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cen Zhang <zzzccc427@gmail.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 428/592] Bluetooth: hci_sync: Use controller handles for periodic advertising
Date: Thu, 10 Dec 2026 14:38:19 +0100
Message-ID: <20261210134043.113077348@linuxfoundation.org>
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

From: Cen Zhang <zzzccc427@gmail.com>

[ Upstream commit a7d2c94ba2995b5fb766d5ec7086f5e6a2774745 ]

Management instance numbers and controller advertising handles differ on
controllers with a single set: instance 1 uses handle 0x00. Periodic
advertising data already sends adv->handle, but the parameters and
enable commands send the instance number. The completion handler also
treats the command's handle as an instance number:

  Request worker                    Controller / completion
  create instance 1 on handle 0
  send periodic parameters for 1
                                    Unknown Advertising Identifier

Snapshot the handle under hdev->lock for periodic parameters, enable and
disable. For instance 1 using handle 0, update periodic_enabled under
the mutex after the command succeeds. Its completion handler cannot
distinguish that instance from global advertising by the handle alone;
keep the software instance number in the request, as the existing
remove-set and random-address paths do. Use the same mapping for the
advertising set in periodic transfer and both BIG creation commands,
which obtain the instance number from the same broadcast QoS field as
hci_start_per_adv_sync(). Keep the instance number in software state,
and send no HCI command with the mutex held.

Fixes: eca0ae4aea66 ("Bluetooth: Add initial implementation of BIS connections")
Signed-off-by: Cen Zhang <zzzccc427@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
[ sashal: Omitted the upstream hunks for hci_le_past_set_info_sync() because the function is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_sync.c | 53 ++++++++++++++++++++++++++++++++++------
 1 file changed, 46 insertions(+), 7 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 7e69fd930809b..66aedd0a821bc 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -1809,11 +1809,15 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	struct hci_cp_le_set_per_adv_enable cp;
 	struct adv_info *adv;
 	bool enabled;
+	u8 handle = instance;
+	int err;
 
 	/* If periodic advertising already disabled there is nothing to do. */
 	hci_dev_lock(hdev);
 	adv = hci_find_adv_instance(hdev, instance);
 	enabled = adv && adv->periodic_enabled;
+	if (adv)
+		handle = adv->handle;
 	hci_dev_unlock(hdev);
 	if (!enabled)
 		return 0;
@@ -1821,16 +1825,30 @@ int hci_disable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	memset(&cp, 0, sizeof(cp));
 
 	cp.enable = 0x00;
-	cp.handle = instance;
+	cp.handle = handle;
 
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err || handle == instance)
+		return err;
+
+	/* Handle 0 is shared with global advertising, so the completion
+	 * cannot identify the software instance from the command alone.
+	 */
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	if (adv)
+		adv->periodic_enabled = false;
+	hci_dev_unlock(hdev);
+
+	return 0;
 }
 
 static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 				       u16 min_interval, u16 max_interval)
 {
 	struct hci_cp_le_set_per_adv_params cp;
+	struct adv_info *adv;
 
 	memset(&cp, 0, sizeof(cp));
 
@@ -1840,7 +1858,11 @@ static int hci_set_per_adv_params_sync(struct hci_dev *hdev, u8 instance,
 	if (!max_interval)
 		max_interval = DISCOV_LE_PER_ADV_INT_MAX;
 
-	cp.handle = instance;
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	cp.handle = adv ? adv->handle : instance;
+	hci_dev_unlock(hdev);
+
 	cp.min_interval = cpu_to_le16(min_interval);
 	cp.max_interval = cpu_to_le16(max_interval);
 	cp.periodic_properties = 0x0000;
@@ -1885,11 +1907,15 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	struct hci_cp_le_set_per_adv_enable cp;
 	struct adv_info *adv;
 	bool enabled;
+	u8 handle = instance;
+	int err;
 
 	/* If periodic advertising already enabled there is nothing to do. */
 	hci_dev_lock(hdev);
 	adv = hci_find_adv_instance(hdev, instance);
 	enabled = adv && adv->periodic_enabled;
+	if (adv)
+		handle = adv->handle;
 	hci_dev_unlock(hdev);
 	if (enabled)
 		return 0;
@@ -1897,10 +1923,23 @@ static int hci_enable_per_advertising_sync(struct hci_dev *hdev, u8 instance)
 	memset(&cp, 0, sizeof(cp));
 
 	cp.enable = 0x01;
-	cp.handle = instance;
+	cp.handle = handle;
 
-	return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
-				     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	err = __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PER_ADV_ENABLE,
+				    sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+	if (err || handle == instance)
+		return err;
+
+	/* Handle 0 is shared with global advertising, so the completion
+	 * cannot identify the software instance from the command alone.
+	 */
+	hci_dev_lock(hdev);
+	adv = hci_find_adv_instance(hdev, instance);
+	if (adv)
+		adv->periodic_enabled = true;
+	hci_dev_unlock(hdev);
+
+	return 0;
 }
 
 /* Checks if periodic advertising data contains a Basic Announcement and if it
-- 
2.53.0



