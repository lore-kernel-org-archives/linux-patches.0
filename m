Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442968;
	b=w3GAzfzafKlL+/4MXE4o9wue++83xmwxq91JLJBq3MZBi37qsMlzyGxeAfWqBVGK1nH0
	 7lPhSmRRAtUObsBrB9W+RbitNv5ZJtFKaFjN1qO0d5/ctvu0qg934R+T2+BmpcH6WNBOP
	 ROmXAjWyND0RSghqsPVp6iQaz4dAVJaSm2wucee6EelkWUsJj+L2b+rO57lj7uKxfn9ak
	 wJDpAP2IEujLMpGNkhMJGEKnipyx26VBuCYMZPyyrS8m0ud3hYUUyMi/87cXxvsMxytPv
	 8kDyw3KlqVbJAPreNy1WefU/iFMDX0H5/w2tk7qIdJuUHOtU+SFdMxKWzu5wqW8su6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kCTTPbqZ5Hi6jvXCg9oRc3PiruhIEF4PLSZ97CEVxKg=;
	b=Gox5Ax6CXsktwRf6jwAaIfSk0Khhqn6Uopl+SoI6f+SV7Wt/HKaYlh7EIIUNOuVyasem
	 CbKDBBWFF5vbnIyLuyAXSbBPYWDxYPOTEa7wF5EY0E9xdjsKW7GZvNfvLqUJobDE3Lqc7
	 KRJ7i/55MoQm1SKGdYRiqopj8xwLQy01sz54pyeSg2/SPEyGWIz0dY0hXvARtIzEFrlW+
	 zInRuju4uaJlgzDgGVM4WPFzaFHUcArKZCx3F1JeZET+wf8GSqqytTm03pvqR8d0ylzt/
	 /gO4TkMWrb910zRp3aKmd1tDlguWdZYlXJF6Z+agIYP3AlFlL0hN21qDqSzN3ECmyqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SpG7z0hs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80206606A33A;
	Wed, 16 Dec 2026 17:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SpG7z0hs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C671F00936;
	Wed, 16 Dec 2026 17:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442968;
	bh=kCTTPbqZ5Hi6jvXCg9oRc3PiruhIEF4PLSZ97CEVxKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SpG7z0hskUP3svIBulUWuVqyumJry4dPOpi8YOASVEDne8w2byMq9bV8LiAfPd2+i
	 QNW6G1BduOjV16Pg2Zj4S9NerUgczteH2Z4aAHn4ibU+0QKjbmZ/ciifbNhOISPmQx
	 Ci+ShXZvuVJeVhFOaeySmkdx0RAsCuE+j4KGZY4Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Probst <markus.probst@posteo.de>,
	Michael McAllister <me@michaelmcallister.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 225/631] Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev
Date: Wed, 16 Dec 2026 15:46:41 +0100
Message-ID: <20261216145300.116604183@linuxfoundation.org>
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
index b4edaac2032e8..b8c51699e05a6 100644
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



