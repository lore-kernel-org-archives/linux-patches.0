Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435140;
	b=Z4Dag+BajVCFnDcnSWTsAH532W2jH6U8h/3l69Kuc/Ni1EyyTRNmvy3wIiaSsc3ICoPt
	 3kombWI/AsaKAjNbPpKM1dQz7jYYhoft/zYWekO4qP5y4qaGUgq1XL1Gsq4jmhepPZfnQ
	 D4AMH7IhrjeDCY+nZeSPXOBqWj0YmD4GOVkxSS9l5g78fKFOXzvXB5jqe/jYo0umGcjTv
	 gPEtkij8UMWxFFHwEvXhr1PiRw7S+FHIQOi91yzPUtFKBB0TsbiWyrfCZ2kvCJrUoEfXp
	 dEmeUhgSuxmOtgnEmWbzmiwWI0Dmn6ObwoNhujdEV7YHUSdkJc9KrKQBVLnOnmUl5QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RPsCiICR1xvQZ3fwh/qTxp9AMrKlvr6YPDDK9LJn8DA=;
	b=mNgBBY5/o0QTzqtKOOq9aGmyiUm2MNqFiMJKRmzYuhoaAbbyRPah9WjqIbp0hAZFmcus
	 apoBrgTNZKqFA149UYZcUBASoClP0PUEXAXxypA88l/t5s0usoEsJEfc0x7QqUZ6WuV8m
	 j7Rw++I0bCWE5MifOlCbbD28uugfCD/PeqL1CInGEDl4LxrPVoG2ZeY7BSkLENMcMT8kS
	 cqHTWq/q/RM3o3wktKUDa/kV/yCt/gpEwPXl5uAYTUeDiUi/LmNKwWrWL3lO8pK6rtO3P
	 AfHeX/srnr2R5kP+KtDHukCMBUzpwNdwmGlYAXj4M0+YpwFeU6IRMczr11xyE9YgDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XfQwCUXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E8C606A31D;
	Wed, 16 Dec 2026 15:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XfQwCUXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C93251F01562;
	Wed, 16 Dec 2026 15:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435140;
	bh=RPsCiICR1xvQZ3fwh/qTxp9AMrKlvr6YPDDK9LJn8DA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XfQwCUXJWmkBRH6mls1XioVBVgGnLgH6NbQvNP+S8q19Sbgjm9ZqGfMH745QuUPGh
	 Bsi97VaLEOygxIavKLtsx5t7DHd2i7fUUmTEPV6uWV9UMqdIbWo7ajN0p/O5GUmHNZ
	 SZNN9dSo6Tqv9aeL7zEEW7v/bXrvzkQ3qLKI/ZWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0594/1124] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed, 16 Dec 2026 15:45:35 +0100
Message-ID: <20261216145357.489404693@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit ad0efeeaea17057249a7fd126df141115fbcba2d upstream.

gpio_mpsse_disconnect() clears priv->intf and the interface drvdata,
but the GPIO callbacks keep dereferencing priv->intf.  A line request
issued while the device is being unplugged reaches
gpio_mpsse_set_bank() after priv->intf has been cleared, and
mpsse_bulk_xfer() calls usb_get_intfdata(NULL), which faults on
&intf->dev.driver_data.

Return -ENODEV when the interface or its drvdata is gone, and check
the same before mpsse_read() dereferences the private data.  This
covers both the direction input and direction output paths.

The checks on their own are not enough: a callback that has just read
a non-NULL priv->intf can still submit a transfer after disconnect()
returns.  Take io_mutex, which the callbacks already hold around all
bulk I/O, while clearing priv->intf and the interface drvdata, so an
in-flight transfer completes first and later callbacks observe the
cleared state.

Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Link: https://patch.msgid.link/20261206163150.3310-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-mpsse.c |   33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -105,11 +105,20 @@ static DEFINE_IDA(gpio_mpsse_ida);
 
 static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
 {
-	struct mpsse_priv *priv = usb_get_intfdata(intf);
-	struct usb_device *udev = priv->udev;
+	struct mpsse_priv *priv;
+	struct usb_device *udev;
 	unsigned int pipe;
 	int ret;
 
+	if (!intf)
+		return -ENODEV;
+
+	priv = usb_get_intfdata(intf);
+	if (!priv)
+		return -ENODEV;
+
+	udev = priv->udev;
+
 	if (desc->tx)
 		pipe = usb_sndbulkpipe(udev, priv->bulk_out->bEndpointAddress);
 	else
@@ -144,7 +153,14 @@ static int mpsse_read(struct usb_interfa
 {
 	int ret;
 	struct bulk_desc desc;
-	struct mpsse_priv *priv = usb_get_intfdata(intf);
+	struct mpsse_priv *priv;
+
+	if (!intf)
+		return -ENODEV;
+
+	priv = usb_get_intfdata(intf);
+	if (!priv)
+		return -ENODEV;
 
 	desc.len_actual = 0;
 	desc.tx = false;
@@ -735,8 +751,15 @@ static void gpio_mpsse_disconnect(struct
 	scoped_guard(mutex, &priv->irq_race)
 		gpio_mpsse_stop_all_except(priv, NULL);
 
-	priv->intf = NULL;
-	usb_set_intfdata(intf, NULL);
+	/*
+	 * The GPIO callbacks hold io_mutex around all bulk I/O, so taking
+	 * it here waits for a transfer that already passed the NULL check
+	 * and keeps new ones from submitting once the device is going away.
+	 */
+	scoped_guard(mutex, &priv->io_mutex) {
+		priv->intf = NULL;
+		usb_set_intfdata(intf, NULL);
+	}
 }
 
 static struct usb_driver gpio_mpsse_driver = {


