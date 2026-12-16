Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438302;
	b=GWepYLFEfkMsIYowSL/sWsZcE9yoDPbO0Srfqtp65uQYNU1OoVVDUqaK07jhIkSK4SBQ
	 90sMwyVBpLZNOynZlIyQI2LpEhEHw9BEVdosK7MxGvA5r42UNVC/MXu88i+4IwsHD8mKz
	 Vn5J3BDegfo5YIQl/Bazf5erbbf9CTpLjAnfC5+uDp9JlTQhyKKQxgO/fG1hnwPWXXr6d
	 eSogwZ9/aG4FoqdhlV/267Xw5lbUdCZe2PYePySJCGCw+exCdIr2vn2dXkEmQElJUCj/s
	 nV/bvA30gdywbBzEjrpyMODZl+k8oVQ6u2AOOUwdAPD6aKOBOAL/LwBuAnfSWnG8peg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C6jpi0jT44+jMx4qDtOHBMKGdbPMTm+vor9vJnw/tr8=;
	b=ow3gzmpwaPbPEO5sRoan2JA8pVcQvIPn8mV6R3flCpM+Gl7zMUsCCP5+XBQ5VUjLzKtw
	 uOrLCxMM+1gXgTjpb8gcjYjPY+BLyeOPp6q/VAcKl+NTscdKA0Djdhj+O7kpFtEki98W2
	 8S7p89LWRJ8XTMyjh78OTG4i8MtcArwb1JMrOi6qEnkATCnexEvDM5bgqGtZyus0El/68
	 viO0HV7G+snKsf0yvkiiPpjtcMfYKSjibD1AZwE2luTgI8mLzVOClOBfOgnfumQMn1ugq
	 HIyNsdAfOo6YX/rOpaE2oB1zf61ut2a2nmUFciF232fW27MDC6e5i1SfUnIotPgQ3zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZPvp3ymf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64539606A31D;
	Wed, 16 Dec 2026 16:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZPvp3ymf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC30D1F00936;
	Wed, 16 Dec 2026 16:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438302;
	bh=C6jpi0jT44+jMx4qDtOHBMKGdbPMTm+vor9vJnw/tr8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZPvp3ymfq/w5AbH5dCDZA9orUuQKcSAaFcW7/5Vtj5JkjU5OVXM9LjHe0VyLjDrfS
	 /YRvE6f8nniPdfeaRQ9Mh1NH4RlhMx+5iJDhl8f4gF19Cwf+bhv1lK8hIqtDgmDyC1
	 HI1iGO4n0r0ibsxEyRoAKNHC5WM2xl/mkiymQsi0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hex Lindqvist <hex@freenixos.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 294/986] Bluetooth: btintel: Dont log unsupported debug features as an error
Date: Wed, 16 Dec 2026 15:42:33 +0100
Message-ID: <20261216145336.372396234@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 86c3b319ae2a7..5f3dcb6f0478b 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1390,11 +1390,8 @@ static int btintel_read_debug_features(struct hci_dev *hdev,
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
@@ -1511,8 +1508,10 @@ int btintel_set_quality_report(struct hci_dev *hdev, bool enable)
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
@@ -1563,7 +1562,7 @@ static int btintel_register_devcoredump_support(struct hci_dev *hdev)
 
 	err = btintel_read_debug_features(hdev, &features);
 	if (err) {
-		bt_dev_info(hdev, "Error reading debug features");
+		bt_dev_dbg(hdev, "Reading supported features failed (%d)", err);
 		return err;
 	}
 
-- 
2.53.0



