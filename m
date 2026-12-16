Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438316;
	b=qpvM81XuTwWD+HXov9YO7mq5hJANLGtgrQRnRYPNao1ocalwa/OFn0O+msReOsbNG9Rt
	 l1O1e+/qECfxSKRhubYQ2YEGJuW6NouZqSHPBU15F6zh291KNk9UzL6YYsWryNPAMSf15
	 ZCOl2FASFagT/jcTXeQv2/Ko0L/D0+xErYU+FQjEoN4Za33IzIaubjTW4EDVpnKeTWsPQ
	 Veqij/zxvw8vZLA+YpSlUejD7g/CLOtPGK9ft5VWKzaZaRhauKzlp4ZJrKmmrA/GaA8fB
	 SN/jEGFC4TJ/xvawyRKvEB1j1aEOtuMsQK8XEIBSil1pX1KAG6I1ikCEQxYjB6EFeDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+1Us9bJhmqda8A5f+u+nFq0k59e/r5uTaFsVdm8uTg=;
	b=tj5pJdR1h9PBcNRfPA9FBIxjCv4RM2YJ9qNCj4dnCR13MCnnmgEuddQttIOmFcY5WSFT
	 SIQODMIvKAh6/rangEf2vqJfF2lADdwUI7RfJg/xN18+L3NAkxMkBzXn1oqKm7aLH/268
	 9apafUKJgn3CvTk4QUoK7oVRCcDMLE2ovSjyceggWBbnK/M6awPu3Yb35zvAqTbK834z6
	 8SCiwP9SqDPkVnnI724MHWP/DM3R+Xfevt+Us03GVHagXo1oUjptbaYavxqxPipFLL4/A
	 Zx+y4/B2RAYMfpVGG+jddzxhjhwsxzVqiyboTOPUD34KQW2KSgPmtJKJ7VyqjfGaxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Dz4fNqw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88760606A324;
	Wed, 16 Dec 2026 16:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dz4fNqw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA461F00936;
	Wed, 16 Dec 2026 16:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438316;
	bh=B+1Us9bJhmqda8A5f+u+nFq0k59e/r5uTaFsVdm8uTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dz4fNqw/newpl68K7Wb8z+rVW2/v3I+SvCuPB8mR5UkZz3tlJxd7d9bg6dn9h8Oi8
	 mDUBjUOiPNYvsZ0rA8lJ2LsLc5dui5NCoSfoTATfPMLHVPDpV/P70f67GM0JxFCan1
	 RM5dUSsnIP4sMr/fMKKIcuKV70pMEoZkoEoE5Q0s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Probst <markus.probst@posteo.de>,
	Michael McAllister <me@michaelmcallister.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 298/986] Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev
Date: Wed, 16 Dec 2026 15:42:37 +0100
Message-ID: <20261216145336.460137013@linuxfoundation.org>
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
index c0db366502749..275c2d76c53b0 100644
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



