Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868541;
	b=3EubdXm8ILTiqX2qj9GXHjLWuqj2D/apptyzOWuhtEwSaJWnuafMBMARfE8CZwCkxU34
	 MJZZp4EOaimdCYXHKjSCtxjAf7ZyUO/C6xzKtH1W0crpMj/fLoBpdukvUt5Hes6P2z8jk
	 HYLtX5d6u06usaI6gOGXTQncHDrhOoUFnPu0fnhfPeK+oKQmsB1ieRgUord0mdKolPu/d
	 aCE/eEYFnby81Ys0TjeaJGd2ZKAUkRhHNpysGZqpgEdl/YWRnAjVtwxjfPv4D0Z6TSt5d
	 5gCADDLBFU+UUMbs/Cxz8YCrezfKs5gs/i2TAZWiyPB/l4shgn2PEi1V3UKddUt51LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X4QV5JiD+I/WPsQkvANxyCI32BAovg/0xvMTzYfeB4w=;
	b=nuX5vYOBmb1xfPnEP5tiycTms5mA4Buf3dHqyVG3l77hSWSxvXrJAHAV9XJM3r4+3Etj
	 CkWVXovI2BV9PfG6pMLKx/zDrHvPrMcpzNHs6RxVlBHSrK6NELQ6PCiiwGS7q41slHrlU
	 ydvVRrT+Q+leXPWQl25A+rDAWp/UA1ax4OY3xncLKldKUU3MbLmotWuZQAUpCpBoDXDty
	 UiWAhV518BFieNTdyelZe7gSOlD++zvkikvZZ6N7qaqGHRiXcEyYYw66G8AmMiN5vF8N0
	 NTFV+tOKl5V8VUhMrdcpC7P+xXgQsqom2ACcM272iXbmyrBdN/XyzEz3pF4l0LmzpnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knuGlrVs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662FC606A31A;
	Mon, 21 Dec 2026 15:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=knuGlrVs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2571F000D9;
	Mon, 21 Dec 2026 15:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868541;
	bh=X4QV5JiD+I/WPsQkvANxyCI32BAovg/0xvMTzYfeB4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=knuGlrVstq9HAXMs36fPwMGbnTZcHjvIhWLkpyp0njtNTgUhV0PXg1IJHsc2GZmx3
	 PzINs0VmPYi5PeqqVTUcfYOrqKVcLG7sDP7be2+gd9I95EfmbPLpXZBGcnm0+x8EfL
	 dol3EtwgcLQq0fI/77jyD38/MmaPlQfgmJyy9E1s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 039/359] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
Date: Mon, 21 Dec 2026 16:48:59 +0100
Message-ID: <20261221155106.921864525@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
 
@@ -135,18 +136,19 @@ static int mpsse_bulk_xfer(struct usb_in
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


