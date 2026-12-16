Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441807;
	b=GHPGLeegrMmnVFGe70Zvr7w96d8ciDcYVIXTr+r/HZu52qe43nsjt/hRRkpZCVYboGnM
	 PRr7JRzww9DEmQbh5Eh68FCaRtK+pjCMW3TmSke4n9dmoH1bn6xqTApKnYdF6OdTCfWAe
	 NhyIhH+lCjzpNULiEseUBj0FNSY4RQdtE/dBz9CvxijXnlnklT/PM26gRAOityQ5IPKaF
	 DDz62cesqOWdLrBCHrwID1gfKeQmQ+pRWtvJzyr143KYjjpwURofGevUCrwSkgvv2W4G6
	 f7SYoqb18Q33UABxKbSxFbAi6m4RXkzD8K324FvyUyzcw1xtlRWGqHgHXzM+CU/Qc8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bnfA4/bnyVteqdXj/pEzGJtoElPYppIlBCA7TnG8OW0=;
	b=gwsRFiXqTwByO9wUxYks0kLohUIFW4Z+wWyDmETvKkuxPLcWax5A1xXUwPzlDTZo2f9E
	 +rFclnqfepdK3S3O5oBRs/NGhHWZnaiNzWl/hARiBVpZByw0rvv15lbYiiLdsn7H848gt
	 xwtIb/kB38GRguyTcYpLkIXlwvcdbOGzV1FwBbb7OlPescTvtxu1Sw3nXGS/26TTrPyZl
	 JlelGK0HPu0KLjTaBT61j6JEDTeGr3RMG16tjXITB3FnzNRJAjTLuzuCnJsToKK1x+WwL
	 fPoLwPVhHgKW5FgSgCY6UNbUcTU8r94VbxAwDVVwdNnFUq4RyBoVoayKKJpix8Odd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+xNQ6HH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAF2606A31D;
	Wed, 16 Dec 2026 17:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n+xNQ6HH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0211F01562;
	Wed, 16 Dec 2026 17:23:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441807;
	bh=bnfA4/bnyVteqdXj/pEzGJtoElPYppIlBCA7TnG8OW0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n+xNQ6HHSfsjcmrTqS35RPsqjZ10AohKvV3mrm5PLkh/4mhaKd/Kjf4mfRUzhwxpJ
	 N7OBrQoB+LBPQsRNdaG3a97syu+kcJakaQytEA8VOfBhlj/fq4HvOeniLLQGfYiOtE
	 Yp4JDhNZk5UqKzbLSv4FlPn9Zu+wBBaFtW1i0PXw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ivy Lopez <skunkolee@gmail.com>,
	stable@kernel.org
Subject: [PATCH 6.12 557/747] usb: gadget: pch_udc: Disable VBUS work before removing the gadget
Date: Wed, 16 Dec 2026 15:50:27 +0100
Message-ID: <20261216145320.778303285@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit b5ffda46ae0d8713963dffdb1caac82275edc3d8 upstream.

The GPIO IRQ can queue irq_work_fall and irq_work_rise, and the PCI IRQ
can also queue irq_work_fall. Neither work is drained during removal, so
its callback can access the gadget driver or controller state after
teardown has started, or the device structure after it has been freed.

Disable and drain both works before unregistering the gadget. Disabling
also prevents the IRQ handlers from requeuing them while their IRQs are
still registered. Initialize both works unconditionally before requesting
the GPIO IRQ so removal can disable them even without a GPIO IRQ.

This issue was identified during our ongoing static-analysis research
while reviewing kernel code.

Fixes: dd63180b758d ("usb: gadget: pch_udc: Detecting VBUS through GPIO")
Fixes: 637b78eb31e0 ("usb: gadget: pch_udc: Detecting VBUS through GPIO with interrupt")
Cc: stable@kernel.org # 6.10+
Assisted-by: LLM
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Reviewed-by: Ivy Lopez <skunkolee@gmail.com>
Link: https://patch.msgid.link/CAGEsz8GQR2vJ8ddedaLg=Yq_RoeTxgoXTQ4-QS8mJpDXNn36qA@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/pch_udc.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/udc/pch_udc.c
+++ b/drivers/usb/gadget/udc/pch_udc.c
@@ -1373,6 +1373,8 @@ static int pch_vbus_gpio_init(struct pch
 
 	dev->vbus_gpio.port = NULL;
 	dev->vbus_gpio.intr = 0;
+	INIT_WORK(&dev->vbus_gpio.irq_work_fall, pch_vbus_gpio_work_fall);
+	INIT_WORK(&dev->vbus_gpio.irq_work_rise, pch_vbus_gpio_work_rise);
 
 	/* Retrieve the GPIO line from the USB gadget device */
 	gpiod = devm_gpiod_get_optional(d, NULL, GPIOD_IN);
@@ -1381,7 +1383,6 @@ static int pch_vbus_gpio_init(struct pch
 	gpiod_set_consumer_name(gpiod, "pch_vbus");
 
 	dev->vbus_gpio.port = gpiod;
-	INIT_WORK(&dev->vbus_gpio.irq_work_fall, pch_vbus_gpio_work_fall);
 
 	irq_num = gpiod_to_irq(gpiod);
 	if (irq_num > 0) {
@@ -1390,8 +1391,6 @@ static int pch_vbus_gpio_init(struct pch
 			"vbus_detect", dev);
 		if (!err) {
 			dev->vbus_gpio.intr = irq_num;
-			INIT_WORK(&dev->vbus_gpio.irq_work_rise,
-				pch_vbus_gpio_work_rise);
 		} else {
 			pr_err("%s: can't request irq %d, err: %d\n",
 				__func__, irq_num, err);
@@ -3012,6 +3011,9 @@ static void pch_udc_remove(struct pci_de
 {
 	struct pch_udc_dev	*dev = pci_get_drvdata(pdev);
 
+	disable_work_sync(&dev->vbus_gpio.irq_work_fall);
+	disable_work_sync(&dev->vbus_gpio.irq_work_rise);
+
 	usb_del_gadget_udc(&dev->gadget);
 
 	/* gadget driver must not be registered */


