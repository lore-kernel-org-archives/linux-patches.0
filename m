Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441062;
	b=wA9vKG6Jgyd88Wp4fJbwN2X8gaCzO9DRwaWZAYMr5kVfbczvyyE4R2G+w1+vi0FBT8qa
	 OXjTeAyfWl+ng8LvD66WVQ0a+ewI/Siy3GjuDotrUy9xy/gDWoHDq8TWqqPwEhN6jiKFF
	 FXqHCkJ8hKdJBvaWcuggbByJQHtdnXrDuwtoqnTOSRoQ0/MVsYyAfTNOgb4HxfCQP+IsO
	 AcYoKRWoZUEH1DDIC/Q2ZO8BjVQL9yQkupZw0LFltnSzAGiyexwMu7Niab3OSLTNVDx+P
	 s7rfqew1/E+W8B0PaBMDdMiqnreFJ112B6wBagDKaWxoAiOy50Vy+XU2JSogQ5vwTJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/NQUz6FS+2Y8aC9gAZdy91edxUQO8e/YYZH1CZD1kbI=;
	b=sg4m5DpEaiY5omxoce3J7V5Mp01DbtKz7PG/ycbbRdBr6ZifWIy6/H/RvYdG3kbXv4/g
	 NFRFECpaRTo+djUEM7uYh9UUvl5Yjxl5ExypcRURAvNIIXDmUNnU6KOg45keBNq8KB/y1
	 0j6imjcQouQCF4Q5/wWAtvpzt+t6ozTkmLZWCtNwzm+8voYUTIQBvV7E2uFV6hNBkVZQf
	 oc8NwvHMzNZLnt4Bvur0Y0yePiV+cOPLDkEC8EBUIAvjhCI35tHC5mv5KGlb1ikfLKmTU
	 mn3Ap0KRl5mEXuGEzWW/JVdX4STKeS4kKextoxqPM70A0pavnUw0FygGbaokPs7csaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LD+4q6Su;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D603606A322;
	Wed, 16 Dec 2026 17:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LD+4q6Su
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD861F00936;
	Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441062;
	bh=/NQUz6FS+2Y8aC9gAZdy91edxUQO8e/YYZH1CZD1kbI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LD+4q6SuXsdRTflMR96e1WxokMKNZRsNZr3Kmp2Pg4Efoj9NtiJioAb5J4xO0d/7u
	 6IocIzicMkC8jdEKyKMrDdrwEhjCaSKgTWzdEYm0SAyF6LZ2WWYTmUEtrvvKkyTdcg
	 KMxG8+dSX5CgQ29VmFLFGu2SU+y1h7FEdB89SUzM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Markus Probst <markus.probst@posteo.de>,
	Michael McAllister <me@michaelmcallister.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 290/747] Bluetooth: hci_mrvl: Leave the serdev port lifetime to hci_serdev
Date: Wed, 16 Dec 2026 15:46:00 +0100
Message-ID: <20261216145313.753749466@linuxfoundation.org>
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



