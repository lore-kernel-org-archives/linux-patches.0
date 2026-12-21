Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869518;
	b=ATR3jI/bglQKHHvTLPYiJ2mXxrl0ECi3zz97PUDQYIwSu7Fmo7/A4eyagSB4huzRwWbv
	 O2GHC1D1BsN75f2aYhFMeuae4P+7XFJzSQuKtbTPVtRXJnZwuhks3u5K1b6UreWDXOWi9
	 xZAickTpp7wupLET015ZcfARTVrIGU0Ib9IuXdUkX7oYH+De/8FulLTXFY//DxiDWGl/Z
	 uN4SsjW2crw2A0PNOUPMGiY/NVvSJdrS5bXFbwJ3ibI7xVGK24y4U5deXI55eqYYtCw0x
	 PqWPzMtKo2RIYrA4pJxT7WJEgPciF77enfSGwqxZcub3XknAGo5saAPKsDkXrC62AgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SF5dPjf88idcUW3Trcmg16r1xP+htNhf4e8vVF8wJ/w=;
	b=RBf3JbBL/tc4tWax8VZ8J5JKELQ3B394FQSmN+peFLJTe9dpCcKm2EWZs4XCmdUfY5FF
	 ZO8FzW+hkyVG7tsD9QPkGGabLch/ktiQDG6Q4ioTXGoH5w/o+GihQOFVH3dbu5M6rvovC
	 Lc70To3086boJTKCYNx9jYr+866doM5/xnH1+zGTzA2f8KSFB+IybucJUZRBXu3or+2/v
	 SCPDeHU/PMC7+nqIrDAP95FJKuqHI7h5ll7UpB8I5BwLo9LHo5/CbJwDTHFVlUXUSekUv
	 ijF880phGKjNdZKJAuvycOL2EryxEe3sDF2QimbS0wxEFNob3vr3NCf9ijoF/P42ecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xP9rQEZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76262606A339;
	Mon, 21 Dec 2026 16:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xP9rQEZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67441F000D9;
	Mon, 21 Dec 2026 16:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869518;
	bh=SF5dPjf88idcUW3Trcmg16r1xP+htNhf4e8vVF8wJ/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xP9rQEZ/eOHRds9m0gGytVeRVAvRxBpOiOPWOM+To2fYwG/7JKkkh4Gk6e6xMEB+e
	 5OrbzAFLCV4hCk8DbeRKFm+DkfdR/+lW2vZAIdUj7VJjh1PvEQRjBBNfx0Qb7gxN/I
	 tjdcQI51nLWiLEwSCB8+6XNz4er1DKkkA5zGq0AY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 031/336] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
Date: Mon, 21 Dec 2026 16:49:32 +0100
Message-ID: <20261221155104.044772159@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 5d46fbd62334e90251ba94cde5c0032f06f6750c upstream.

gpio_mpsse_set_bank() and gpio_mpsse_get_bank() pass stack-allocated
buffers to mpsse_write(), which hands them directly to usb_bulk_msg().
Performing USB DMA from the kernel stack triggers warnings and transfer
failures under CONFIG_VMAP_STACK.

Duplicate the caller buffer with kmemdup() in mpsse_write() so
usb_bulk_msg() always receives a DMA-safe heap buffer.

Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
Closes: https://sashiko.dev/#/bug/linux-0aa65a1f-4c07-4943-92c9-c25c317b1625
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-9-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-mpsse.c |   12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 
@@ -124,18 +125,19 @@ static int mpsse_bulk_xfer(struct usb_in
 static int mpsse_write(struct usb_interface *intf,
 		       u8 *buf, size_t len)
 {
-	int ret;
+	u8 *tx_buf __free(kfree) = kmemdup(buf, len, GFP_KERNEL);
 	struct bulk_desc desc;
 
+	if (!tx_buf)
+		return -ENOMEM;
+
 	desc.len_actual = 0;
 	desc.tx = true;
-	desc.data = buf;
+	desc.data = tx_buf;
 	desc.len = len;
 	desc.timeout = MPSSE_WRITE_TIMEOUT;
 
-	ret = mpsse_bulk_xfer(intf, &desc);
-
-	return ret;
+	return mpsse_bulk_xfer(intf, &desc);
 }
 
 static int mpsse_read(struct usb_interface *intf, u8 *buf, size_t len)


