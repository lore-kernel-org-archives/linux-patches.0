Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438887;
	b=Q5j3IQXSBh0DsxhSnTyveMUDq/P4OtE/DTvxxEBiBA9lUka6BNXs/Kpc050qlAx0gXaS
	 3/+A0pdDuefmllJEO4g03N+wE28jTgq+wwAZ49DUPq9fBJvTvPvNZ0lnCIurG4tyghX46
	 qotxOWAONXSnW6q8k0S7Wy5RnwQgQ9rbAudQherhNjozjKlTNKgECwISU7bFdi+hFn9Ox
	 IiCD/3HThamFQUhdZaJD1NuYHlZPB/gestqDyYGo6pLjDGxTNH5XQr/xIwncqqD6UL+/1
	 Z7lFmYZmeFJIKPPgOpc8HuY6dvO6PnxiXc09UTcJj9HdO3jkQsOU+aQxXW4rgTfFntg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438887;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dbw87lpZnLwhhNAs+IUunOzHyp0nP9vBw7OqbHS2RnY=;
	b=xjsWx+itU4X2EIvHfIxGFqyP49GXAl6x3u2PIAaN89kb71yb2jtc+rj1nXOuqsNrwYWU
	 ci39SSXphvT+pHVdyrmn46al4wmiaNrsOe3MDbz8TtNz6FrL8hCQ7in9pCyI/xjE1Xif+
	 48ZzfLAxIOBbWQWlqJu6fCBcQtrXYeoYW/pD5F+V7BEkzf5yWLvINtPp0y0eqvvFdapbX
	 Q8Z6Wely+l6Zi53gwGP3jx6L+8jk8v9IJwDPWZo7EfvKliYChqXuBnpGbcXZDAcb4+xyE
	 2VLcu73HqGI31/4Y56ZG0FSejyVB6ItRfVEhkwxKKJLIpYyaOsLywriv80ewOGusEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z1uzkkkM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8295606A31D;
	Wed, 16 Dec 2026 16:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z1uzkkkM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06B1A1F01565;
	Wed, 16 Dec 2026 16:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438887;
	bh=Dbw87lpZnLwhhNAs+IUunOzHyp0nP9vBw7OqbHS2RnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z1uzkkkMchCwE3hQCJ3uTk4zYP7VEBa0Fg2984xoCTsO8sYXcGSWW4DZ6m6bXwUOr
	 Vh+YzodrFRm7DUpwrkudVmb1rqCt2uE6Tj0BkmF8D2MN8HQpNfIJ6009aC3AoobelB
	 9VhxWSj/ZcPDjn+4kZ7sCCTnHHurFFTWZhwUrnJU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 501/986] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed, 16 Dec 2026 15:46:00 +0100
Message-ID: <20261216145341.026579903@linuxfoundation.org>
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
@@ -94,11 +94,20 @@ static DEFINE_IDA(gpio_mpsse_ida);
 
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
@@ -133,7 +142,14 @@ static int mpsse_read(struct usb_interfa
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
@@ -736,8 +752,15 @@ static void gpio_mpsse_disconnect(struct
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


