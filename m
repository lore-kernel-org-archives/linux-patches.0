Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444848;
	b=dOwsG1FC5t0MBBHoDU7p1o2MLOqucThyYMTYWxMkIudxIzAnkrtuBmobPTScz9OXfxbh
	 3GY7VdOQJ9DxsxjWtI0jVzeJ1ukX3TSqVkDye5XlVsDBxmC+KUjKz8VBZoKh9WvbQuOva
	 TnnAkXAqrxloWI0EsQ2OguPYhdnPoHtX8h3UB9+PzwHhHR3Kng1onCI11B6VdN6nOha1+
	 vxvckLkhb/U+sHoTq/KdciZNviawITgAd/tX3aMTD9JdghfOWUaPetcbcSYd24pDRjHHl
	 LhV+ZU4896k5S5szo6qMmoNFwAx+9vaqSZIGQL1J7kq9ec4d4d43ABJM5ZmF43Q1Fvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444848;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tVqyMjQ6J4hHbg70DuoKHTBQs3BK7DVeUwrUODbsNgM=;
	b=s0PKaROjT37lycY9BZOVDe9MJxBMiwiWdhumJaeSsDogmxDHcUGixoZMnDr3/dce+R8C
	 UYkd/nTT88OwjVYE3fENUEktJBmr3j8xDrCUMJ9ExeUs2UYba8OXkDwyQUrJI36Oda7qI
	 1w9xL4dBFSk3DSkeUMUlECVxQ1azAKyI0jTip/ll5Z5TbrekRcP0ysuaNQGPKedn2W3N+
	 LuwXsnUZdaBFlCL7ZZSqJmefWoVtT/AfIsC4Xop8qaKVyd/q9xW6B9yWrBbCmcJ11WamF
	 nEBYaNWc3/FCR5cqLIl1jXDgdzLK+5mm2p6DQmFqV/aIQ+vZ1+vdu9iXFQ/Arhljg8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="r0vxo/1k";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171B9606A32D;
	Wed, 16 Dec 2026 18:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r0vxo/1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B2C1F00936;
	Wed, 16 Dec 2026 18:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444847;
	bh=tVqyMjQ6J4hHbg70DuoKHTBQs3BK7DVeUwrUODbsNgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r0vxo/1kL2v6qviEIWx0dZhSpByeIuW5hwmP5qoLR3mMWO5ZrIUITsDkWou6Ac9dg
	 gnBfx0n0dN4F0j1jZJ+Zg31so83TnONZzqiZexCxASWPfapyuuTD0+XFqhsQSXKshh
	 UGxqtxXdSD/i4jy33D0uSeYLfctynn8hauP8QfaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Probst <markus.probst@posteo.de>,
	Michael McAllister <me@michaelmcallister.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 209/540] Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev
Date: Wed, 16 Dec 2026 15:47:46 +0100
Message-ID: <20261216145251.961476991@linuxfoundation.org>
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

From: Michael McAllister <me@michaelmcallister.org>

[ Upstream commit c9eb955c4fe2c2611a57625767c4cc57ab8c7558 ]

hci_uart_register_device_priv() opens the port before calling mrvl_open(),
so Marvell opens it twice. Likewise, mrvl_close() closes it before the
transport closes it again during unregister or registration error cleanup.

Remove the extra calls and let hci_serdev own the port lifetime. This also
avoids failing probe when serdev rejects a second open with -EALREADY.

Fixes: be70e5e774a6 ("Bluetooth: hci_mrvl: Add serdev support")
Reported-by: Markus Probst <markus.probst@posteo.de>
Closes: https://lore.kernel.org/341e56b1ff7d8a5b109e26e30dfed61faa54d603.camel@posteo.de/
Signed-off-by: Michael McAllister <me@michaelmcallister.org>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/hci_mrvl.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/drivers/bluetooth/hci_mrvl.c b/drivers/bluetooth/hci_mrvl.c
index b986bdbe09b56..c0440588bb783 100644
--- a/drivers/bluetooth/hci_mrvl.c
+++ b/drivers/bluetooth/hci_mrvl.c
@@ -55,7 +55,6 @@ struct hci_mrvl_pkt {
 static int mrvl_open(struct hci_uart *hu)
 {
 	struct mrvl_data *mrvl;
-	int ret;
 
 	BT_DBG("hu %p", hu);
 
@@ -73,17 +72,7 @@ static int mrvl_open(struct hci_uart *hu)
 
 	hu->priv = mrvl;
 
-	if (hu->serdev) {
-		ret = serdev_device_open(hu->serdev);
-		if (ret)
-			goto err;
-	}
-
 	return 0;
-err:
-	kfree(mrvl);
-
-	return ret;
 }
 
 static int mrvl_close(struct hci_uart *hu)
@@ -92,9 +81,6 @@ static int mrvl_close(struct hci_uart *hu)
 
 	BT_DBG("hu %p", hu);
 
-	if (hu->serdev)
-		serdev_device_close(hu->serdev);
-
 	skb_queue_purge(&mrvl->txq);
 	skb_queue_purge(&mrvl->rawq);
 	kfree_skb(mrvl->rx_skb);
-- 
2.53.0



