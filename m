Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441056;
	b=s2lDkbObnfPV1IPCypfZefsqwVZwUn3mOnHQe6AGgdr3Ws07BSMYkAyXZ/jFNukkMCrZ
	 HyZorG9es0ZsoQnNICpR56h1KpOAO+jUzCb4xtQcECZ2fVFqDnnEVobscj98duCrznBan
	 q/t18GxBPC/otMmpvnwL7RiaTfoDb6YJC+KE+aZ5nmRpT85eJ4sxYnoja1PzdolP/4aSf
	 /XoNZBqDe2r4bJ6eVfREd5+zDs8W3pUq+FaCIazlBpZG7CS9Lsy0fP56ylIUWCecwv1b0
	 t7SaJlhQoA41xRbHbuacH/L1pclTPniTzfEOHogrAQaDlmJkRzGYUgICuR7KkCneS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f+lTzdKEHLc6/8bxgg70b/nideRVzzkoR7Qeb0nm2JY=;
	b=zAXfWci+IxS3k4ry+BoKBi9UzIE1rLm5khdqkbWQwiLG6thOvlg50DMu8Qk5uHQBsSnK
	 g6KLULYyA4mYK1B8K04QfqHbpN9I5U8twZBx1mQ3Xe52PKVzQwFPiJp1fM95JVVUxJvT1
	 seZH5WVPtEboTdIRMC5CvD7NNB7szW+Snu40B+g0Ky5C1nSvXXxw45BqyFSZ0nT9SPrKM
	 FDyYoXZnQ4+wguAPRXFMIXhJMytOIYOTYY6evE+fjQzEdsa4tIilPCXsQTQGr6Jp4MUn6
	 VZHXj5pq5la1NnA//dsdSZXJZiF1Ylx6FYsh5a6uB67JKEdTh7+EUwnHEAN8oHR2GHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zz29F3Q0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3669606A689;
	Wed, 16 Dec 2026 17:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zz29F3Q0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2478D1F0156B;
	Wed, 16 Dec 2026 17:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441056;
	bh=f+lTzdKEHLc6/8bxgg70b/nideRVzzkoR7Qeb0nm2JY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zz29F3Q04q/wddcv0qALwPHCz909moFeVmUQl8tZOzULS3iOp9OYbqtt6ct3rn2Wf
	 KsVC75vpvv1r4B+l9j/7GqyJYRD1SFSppVRW3grqU+pi5ZAXpm1XDLEMXDMeCbcjeI
	 SJ2MVJLBBEi7TjN0gNdqkFMJWid9QiX/fciw8r/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hex Lindqvist <hex@freenixos.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 288/747] Bluetooth: btintel: Dont log unsupported debug features as an error
Date: Wed, 16 Dec 2026 15:45:58 +0100
Message-ID: <20261216145313.700419414@linuxfoundation.org>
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
index 7cbc9aaf85ce5..89546cc262bc3 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1382,11 +1382,8 @@ static int btintel_read_debug_features(struct hci_dev *hdev,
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
@@ -1503,8 +1500,10 @@ int btintel_set_quality_report(struct hci_dev *hdev, bool enable)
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
@@ -1555,7 +1554,7 @@ static int btintel_register_devcoredump_support(struct hci_dev *hdev)
 
 	err = btintel_read_debug_features(hdev, &features);
 	if (err) {
-		bt_dev_info(hdev, "Error reading debug features");
+		bt_dev_dbg(hdev, "Reading supported features failed (%d)", err);
 		return err;
 	}
 
-- 
2.53.0



