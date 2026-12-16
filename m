Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433738;
	b=WnfG+g4p9EY/GKKRoW+7vhD8iV/MzBWL24KqSDwdSsg/69rQ2/J7/jU9J+eoZVjpca8K
	 3mm2K9GnTGGMS2+API8Syaaj94y7HSRKdy+/3eTYjJ3J55wMTfvW5Bv2M2Wsv7Tp8HL66
	 I92g2xov4LoDvqfhImUIXA6B5V1JLfjiiKSa3xGPQVDctR+Rlslyy4x/9K0W7DSu5Y0oR
	 D+mP7gNuzkq1W7LRQnftEJtRghVocpByvLoX77GhXl9F1vkIjYlbcjqqd2QU0nsD2v3qX
	 G6wsl6HFkqXT80HfAXH7atzK28z5i4n8CfGrp5mcPrPkr289keEU7akL/LsGNEGkxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9xxUu+3LmgpFMeBp7dAaQYyJxG0xXGH7NyJcP1ODOmA=;
	b=JoqQHGfasDpPiq/HQllWB3UbZDXFMdSypxaQbxwHrr/nP2355x8+snGvSuZpBRbkPvcZ
	 NWsQUfYYlcXr7lWOwlJPJ8b9a2aPgMx6/r3oQnP/NJ5qvVb6hMZmcsBRBdTRrmERpzgBL
	 cjpyJKz+fwgmKyYRyNqpfKRkUY10l23DInfHHopz0qKfEG0z06qMEQcfPAJU5diSCQ+9g
	 5aO5SaIrPST1S2sgXfgwmJxnfemNBGAwenjI/ZjEAjYXLkoE4ZEnurGTBM6Y32XslG0cK
	 cWog5EsAnunscL+CTT8EC861N1V/nBWRchDvgAc3aJZFn4piob8ZuMIbwxRJf3FChqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUx6SoZV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6E6606A321;
	Wed, 16 Dec 2026 15:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KUx6SoZV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0941F00936;
	Wed, 16 Dec 2026 15:08:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433737;
	bh=9xxUu+3LmgpFMeBp7dAaQYyJxG0xXGH7NyJcP1ODOmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KUx6SoZVJheFlcAZK7CDbnR7XBXM9JlMjz6GfCZU/rBFsm6B/ieqxpP62fnMEilo4
	 3Ymxt2RgFSVcF2k2f/WruvkKNi1SDFNkOuqQJIQRVkDn9V6oJrQPm0GXRHgCgIT87n
	 DRi2uN33k4Ni+Hhdi1rmvAgx1wzOqYk3bH59pGXU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hex Lindqvist <hex@freenixos.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0311/1124] Bluetooth: btintel: Dont log unsupported debug features as an error
Date: Wed, 16 Dec 2026 15:40:52 +0100
Message-ID: <20261216145350.241930902@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 85cbcfbea81a7..c0e91de8b83e7 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1460,11 +1460,8 @@ static int btintel_read_debug_features(struct hci_dev *hdev,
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
@@ -1581,8 +1578,10 @@ int btintel_set_quality_report(struct hci_dev *hdev, bool enable)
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
@@ -1633,7 +1632,7 @@ static int btintel_register_devcoredump_support(struct hci_dev *hdev)
 
 	err = btintel_read_debug_features(hdev, &features);
 	if (err) {
-		bt_dev_info(hdev, "Error reading debug features");
+		bt_dev_dbg(hdev, "Reading supported features failed (%d)", err);
 		return err;
 	}
 
-- 
2.53.0



