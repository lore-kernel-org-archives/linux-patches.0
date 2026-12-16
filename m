Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441838;
	b=RUpG/kqJXIsyAh9PLge3pjRcYoXqeWmlpnJd3bJF1hsg2+3nO0buXgVLqoD60iL+eICB
	 xiEgWIzEdO7erFUqwlODtLD+LbpTN+rHILQsgcHt69ElwusMUrME1aEY98dwx1Zm/y1ZL
	 898GSOAy8p0WJedmKYasZdsqR1MB5wdkFpvbcNCD2204Fa6pS2wnLJQo7ty2Imn9lEWxz
	 ciFSQ3Jd2TUJPn+m6A0HzPqRvz7CMzYiC6s14zW7eJVomaifLm6jPtwUohLn2qSZEPcqU
	 WOr8WkuBFlWXAq0Hc/+L/0Pg78CvgTcPuzJHP4m/jETrnwPTGPrVQXY/EgowbBbuNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1osueoOer1KmcWn9/zvIIJC8Akc4XN1hdNkmgECqQOQ=;
	b=qacvBhB66RM/+Tn8pa1e3RWnM1n0Uu+6gOjS/DtIVOBr1oHlDa1QCzXMfFjqd4fA1k57
	 bnePdVioBG3rjJlNeHUtaxviIz66hb+lVKtbaf7JKo1bOBBuZlfmOJdwo5dftNZ5RLlfe
	 TJ4qfLTCm7p/g+0y0gCZX4eFe6+pZQrHE27dGaAm8g/JsowpbCiElsdfWsYbWJXGQ/2Fw
	 V3Fywt2YGFZTSxI3aN0jWmOJqr7smc1UlLS0I2q3g+4hxTJD1MleGPVHOiR9A+U6d6ZME
	 w1ycG7G1yAwYQWoFWJa65c+mMMhk7iaOUVJn5CsniJiZ8jKsW3MxM96QxZ3WRyPgEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g3tzO+L0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF48606A31D;
	Wed, 16 Dec 2026 17:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g3tzO+L0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABA11F01562;
	Wed, 16 Dec 2026 17:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441837;
	bh=1osueoOer1KmcWn9/zvIIJC8Akc4XN1hdNkmgECqQOQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g3tzO+L0duV1Yo2UVmOoTH4k2VcTuvDBOFqmKdq8mOby4YHWFATNdXeHZh9POEdg4
	 QfIB56r950Rm1leBIlBoeVpHEMPBBk1zK1gjA4XuDIkny2qYCGI0vY0G5nwgAEM/6C
	 GW09n7y8M3LcxssTtbg6XDp7DsO5ypocDYKhSWE0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.12 567/747] usb: gadget: f_printer: Fix fsync waiting for active transfers
Date: Wed, 16 Dec 2026 15:50:37 +0100
Message-ID: <20261216145321.016404672@linuxfoundation.org>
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
@@ -736,7 +736,7 @@ printer_fsync(struct file *fd, loff_t st
 		return -ENODEV;
 	}
 
-	tx_list_empty = (likely(list_empty(&dev->tx_reqs)));
+	tx_list_empty = (likely(list_empty(&dev->tx_reqs_active)));
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	if (!tx_list_empty) {


