Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442965;
	b=bw0NYrSEl/Y7tuY3ZlV8DSu50zlDRhDd1zBeqngUYVmDjbQ5lxY1yBi9TJEIfULYOJVH
	 CvknWwyzG/dxjx4yxGqhRgVzlUMIghElp2O0a09BZKo55orqrchpyqwBUMJbcKouKxmmT
	 P1dHdF5Hg/WZmYe0TZM4s/YV4fMtF+eKgB6stLFgSw2xTdroqxRyHhuVTnSd1bx2UnP+H
	 k6dXYPxFXbWsE5c3g/MrKDW5Mpk+pJCfZxQHlagYaQ4mZUeZaMqGaAdw1yTc+nEPWlWoW
	 m7KTCYMsqwlCfoZEUvwgRyYMKc9AK57UJS2VyP6lvlwJ9+uR7KGdSCC3gbolEj3FFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mm4emWxzzdYOv/JxzXKH2CMQwTJyCGPPOjnR+Ocd7Y=;
	b=x5JRA8TiOWhOGoOt7rSeZWLXtVQ8sG/+Vyrh+YuE6/oY6dPNMnkO1Y43gKxiAjYY6ENB
	 cweVfz9Do1sykf7DzA8XcBEoUaydphY5PB70issN924NlgqCbVN+jML3uuj5xykOfrr7K
	 f7/87MH+4aPW/VKvzdzJ/ZjULpFkbAtJqGQKi4IqHcqmed35xdm7/1q87J50IlBJILs5D
	 zbGmGPCSN/KKlSkfVyUG6MXLSCsMv28vllS0pelYmrUgTpqrcwr3eUMl7HSCwqAEssBc2
	 FNhMsr1p7r9QTUZ80TXuBYmEuduTvTUeFW+4+q8dBxpL7Vzc6Jh1A+P1UqjCeEJhtUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CdWFAmxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD127606A33C;
	Wed, 16 Dec 2026 17:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CdWFAmxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50E01F00936;
	Wed, 16 Dec 2026 17:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442965;
	bh=8mm4emWxzzdYOv/JxzXKH2CMQwTJyCGPPOjnR+Ocd7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CdWFAmxoAHVJj2RDa0tlWdWtB06LjuR68upNhknq8xS+E5ZV+QVSeTj06Cak0McH4
	 29CiIQ+oke2mT3QCa2lwS2075IbC5GTAHr9K+1k0Aa11BS5YebprqkONUydJYOf5u/
	 meHT12qs+6lpNJBsvMvOs2yegtvIqpv+U1NWc6mU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hex Lindqvist <hex@freenixos.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 224/631] Bluetooth: btintel: Dont log unsupported debug features as an error
Date: Wed, 16 Dec 2026 15:46:40 +0100
Message-ID: <20261216145300.076866376@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Hex Lindqvist <hex@freenixos.com>

[ Upstream commit b05fb50e255a3214683ee3f6a9433ea442c0ce04 ]

Since commit af395330abed ("Bluetooth: btintel: Add Intel devcoredump
support"), setup sends Read Supported Features (0xfca6) to decide
whether to register devcoredump. Older controllers such as the 8260
and 8265 reject it with Command Disallowed, so every probe logs:

  Bluetooth: hci0: Reading supported features failed (-16)
  Bluetooth: hci0: Error reading debug features

This is harmless: it happens after the firmware is loaded and only
means devcoredump is not registered.

Log the failure at debug level there, and keep the error in
btintel_set_quality_report(), where the user asked for the feature.

Tested on an 8265 (8087:0a2b): the messages are gone and Bluetooth
works as before.

AI was used to help write and test this patch.

Fixes: af395330abed ("Bluetooth: btintel: Add Intel devcoredump support")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=219387
Signed-off-by: Hex Lindqvist <hex@freenixos.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/btintel.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index a6a4c03dac395..6affdb98b6541 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1364,11 +1364,8 @@ static int btintel_read_debug_features(struct hci_dev *hdev,
 	 */
 	skb = __hci_cmd_sync(hdev, 0xfca6, sizeof(page_no), &page_no,
 			     HCI_INIT_TIMEOUT);
-	if (IS_ERR(skb)) {
-		bt_dev_err(hdev, "Reading supported features failed (%ld)",
-			   PTR_ERR(skb));
+	if (IS_ERR(skb))
 		return PTR_ERR(skb);
-	}
 
 	if (skb->len != (sizeof(features->page1) + 3)) {
 		bt_dev_err(hdev, "Supported features event size mismatch");
@@ -1485,8 +1482,10 @@ int btintel_set_quality_report(struct hci_dev *hdev, bool enable)
 	 * supported, need to load the additional DDC config to enable.
 	 */
 	err = btintel_read_debug_features(hdev, &features);
-	if (err)
+	if (err) {
+		bt_dev_err(hdev, "Reading supported features failed (%d)", err);
 		return err;
+	}
 
 	/* Set or reset the debug features. */
 	if (enable)
@@ -1537,7 +1536,7 @@ static int btintel_register_devcoredump_support(struct hci_dev *hdev)
 
 	err = btintel_read_debug_features(hdev, &features);
 	if (err) {
-		bt_dev_info(hdev, "Error reading debug features");
+		bt_dev_dbg(hdev, "Reading supported features failed (%d)", err);
 		return err;
 	}
 
-- 
2.53.0



