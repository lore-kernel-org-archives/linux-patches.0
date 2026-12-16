Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445352;
	b=H4kIbvenNZIt10+ifFh+AI7mJY7kIzONTb7CU/sBwLGVfd0ZEM2BE3ruExb2xnI6V4mM
	 rauhWeav4CwM9p/5vrakT6IsOV0j+w2U+fSc6yb3IHWok+bFw6pu/KRjHhISDQ+17WhWF
	 aEbg6P7pOwLr507kR1vapLd5XqBf20mIbEeaWkbm8VunVtz5fUI6xkdBxXYCIeM2rwP8/
	 kI9tfg/J46MZpxcoKndftBMGmj5viYwyRR8cFexhzp8oQgpkac3ntMeuRs8TN47mgUWLl
	 RfrRsahjZobD/VOz9nmqWFwFx7qxpLSvrYHxFsNOB2qEQWY5TTkRpaMKttoHYwDsTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kemgkOzD9oA8pAl9sSJNTOY5+7HGgaJ+W1V6cLD+3Uk=;
	b=1FiinyM1N2/qK53EFmsd3UxRyRfRidaxjGoRJ+uO0JnD2Qe2BBWbUjQsj10j2i6N0QWa
	 Te8mZveNsJM0OY5jA0/kQn6LgyrIy4fa/oYdtiDvcCqGvYnpMLwn2onqWJW3eZ0T7rbhX
	 +xlyC3RhznY4LCVLqWMKNdem8djI/FZskRbgTlHyC1+7sInDWXos09nNNk0DdWiotsJQR
	 wRWO3W+WSUPWumszsrX63yZ6jQcNnH6/6vJ403rr8lxWhikslm7047lsKFdfYyF9Riu0Z
	 Z31HjLgkMKVexyicYzU8bRwVp8Oah6mcdtbnyrTTIhYG6C0cQqi4eLbMlsNol4yclgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoIapOEp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887C6606A31D;
	Wed, 16 Dec 2026 18:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QoIapOEp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9BDD1F00936;
	Wed, 16 Dec 2026 18:22:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445352;
	bh=kemgkOzD9oA8pAl9sSJNTOY5+7HGgaJ+W1V6cLD+3Uk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QoIapOEpsRV268cBp8Zi1g1nDLRrS/7/R/2GAQbVaKdF5ki6G8zgFo8iMKs/2ISH5
	 YmE1UuCuIPXefrxH+zhqFlHaODlyjVdMQzobX6iL7FQLJ1D+33JrPzmzBo/y5kau0M
	 BpKqou8P8EhTIZpUyNfQZc7Y2rIG02HaYxLFmobA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.1 430/540] usb: gadget: f_printer: Fix fsync waiting for active transfers
Date: Wed, 16 Dec 2026 15:51:27 +0100
Message-ID: <20261216145258.177421487@linuxfoundation.org>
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

From: Xu Rao <raoxu@uniontech.com>

commit da946f52ce0f548db158e9863cdd2c1cca8fc218 upstream.

printer_fsync() checks the list of free TX requests before deciding
whether to wait for all data to be sent. Once a write queues a request,
it is removed from the free list and placed on tx_reqs_active, so the
free list can be empty while a USB transfer is still in progress.

This allows fsync() to return before the queued data has completed.
Check tx_reqs_active instead, matching the wait condition and the
completion callback that wakes tx_flush_wait.

Signed-off-by: Xu Rao <raoxu@uniontech.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/09D38BF2C904A309+20261110031832.219431-1-raoxu@uniontech.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_printer.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -733,7 +733,7 @@ printer_fsync(struct file *fd, loff_t st
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs)));
+	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (!tx_list_empty) {


