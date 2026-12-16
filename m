Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433749;
	b=0GWEiyuaoXGq7RtoPXRIAFOljT33D4uFNPlCOhvxstOJaCdI7owl4ZWichdMzn9ukO/A
	 XO6cvPnQaw1hgRK0QL3zLouor1wOvdgT54seK9vRQxod9cuI0f4sKgDVmys9kce17Inzj
	 U9Y59GSbchFPAmClDx0VdGoIXWelT4qsfJGDn+zKvOWkTQB0xVVrpqvrKij15YZgvlm9I
	 i4nrOolbbLN5/lgrFUEBGVfye6372rQ/wh8wMPCIm0RPr6s876k2uzM+kde0d/nmHm0to
	 UoDa5scCU1XarGfl5pjoqX7aq/qsk8Vss8LzS9/W7L7Y3qI6jmvtIoRstrvviK5P5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=os68jVETnz3Fb3VN2Mio707u/Haj+H6Ic9Y+KG0w28s=;
	b=Gu6CeFefDuvbYXH/JlJB6RwIkgPDWcoBX0O+LStGCZbDcytjGQvGUxoQ1ARr/A0WFTeD
	 nxnCQ9R7Y66SE52gZyDIKP/wa+4rCkP+3G56HJxwsRNyb8ee0AibKhiAjxDOElMqmt/t4
	 jVCn4JrPf52XwQGUFRCPbzMaiwoBw1HZz2IaEjFlrxB2ao7PO1THb3v0GvAxVMbs4Y/pa
	 ZtyzxxwFzJ7ALNEs24GnyD7atLB24wkE4kHkxBS//9K1lunxNae+SAqKjazYXDAlvPmFx
	 FGrLvcyxY/mmgOIXP+76OM+b+BWm0gIacg7WgiSKR5A263aRApgF4qwYwapdVyJ3jgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vJpfcrLQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD6B606A31D;
	Wed, 16 Dec 2026 15:09:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vJpfcrLQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8801F01565;
	Wed, 16 Dec 2026 15:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433748;
	bh=os68jVETnz3Fb3VN2Mio707u/Haj+H6Ic9Y+KG0w28s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vJpfcrLQDdcpkuj3uh7IDL2RSlkmw+UYSVAd8CCxrJER2CNbv9pN/2spa4R5/gA2O
	 3RGoNA7s9ERUa4SCw4TwBjt1wqbk67Rw1OAYqNFK8hJXj0YXdugsanulnK1LyOpSd5
	 LzM+pPbg4Gdn6wkIqLcv/Ue0Xn4zOV0NJ9DLh4ns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Probst <markus.probst@posteo.de>,
	Michael McAllister <me@michaelmcallister.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0314/1124] Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev
Date: Wed, 16 Dec 2026 15:40:55 +0100
Message-ID: <20261216145350.314567326@linuxfoundation.org>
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
index 5798a8db016ee..def19907c172e 100644
--- a/drivers/bluetooth/hci_mrvl.c
+++ b/drivers/bluetooth/hci_mrvl.c
@@ -57,7 +57,6 @@ struct hci_mrvl_pkt {
 static int mrvl_open(struct hci_uart *hu)
 {
 	struct mrvl_data *mrvl;
-	int ret;
 
 	BT_DBG("hu %p", hu);
 
@@ -75,17 +74,7 @@ static int mrvl_open(struct hci_uart *hu)
 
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
@@ -94,9 +83,6 @@ static int mrvl_close(struct hci_uart *hu)
 
 	BT_DBG("hu %p", hu);
 
-	if (hu->serdev)
-		serdev_device_close(hu->serdev);
-
 	skb_queue_purge(&mrvl->txq);
 	skb_queue_purge(&mrvl->rawq);
 	kfree_skb(mrvl->rx_skb);
-- 
2.53.0



