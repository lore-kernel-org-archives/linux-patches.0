Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435667;
	b=hC5BGSchxJAfTfsCltaGPYS2I8WD+SxHs8Ce1t67QTC2PsWFfunO5SkMJy2xcSAMct3X
	 kuT1cVGiBqiLdqwatuP9qwETLp/RjjXghycOR3FHOzgPWwU2XcUL4IhzkYk6Akv2oeCQA
	 SmW0+P8TWeciLVyGhWnxlHQw7Xp6Xzx8zZhTCFh+b2P9K1zT/e3FNZCnfOov7+ltGKgPS
	 Z7TY1KGFmYMMUbPCkXR36nZmxIyOIvFbPIXTy+W9kcrGi5UsLdCR5uj8w60X96xuSG7mH
	 KkN8k3IMHKVRZRXfuBPq1s2SiXUM213vPwy4f1jd20Xka0nizTuJI48ky2bHOm2qaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a349iHNziqx59Cql6FdvInd3uZRqSMtNG6LrFk3gikg=;
	b=0PjbMPlPP034VCdkm6Jb6qD/7Xu77Q9wpDg3nFkb7MiFyyfNs+Sg0pOJ3RzE75ZxGlh7
	 2ZMePiKs1FMIoqGsLbSeIS0vr5Kyh37GiyTHCpWoz0uVoJ+fZsSgkw7ISOkc1Zi7vQdSw
	 I4aCd4zmVGajy8uLcQUeP+4980FVz1rCD7kGMvU8gQykzpkkf1On/axfJnyrf+EoGZymP
	 I+8cbL3vQBy3atfpe1tYpjOfNCOyr9urqTqVXh7BKDu4KWf5BMB6GxEx9ZWcTxM26vPPC
	 usgQ4c99w2nzn9Awx/IPiZjYg/89ZOmLpr8UeDI1qfYK1Utg085/9Ljo7Z/Q/fxNrLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OpuKe8sJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CBF606A320;
	Wed, 16 Dec 2026 15:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OpuKe8sJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EE41F00936;
	Wed, 16 Dec 2026 15:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435667;
	bh=a349iHNziqx59Cql6FdvInd3uZRqSMtNG6LrFk3gikg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OpuKe8sJzQFF035yvLim8hFWKKZsWpWITIsL481oAPxdeehOucZMP6N6z7dmLfBlL
	 n24uVPs1mPvxmbnqk5iC/TeZz4AUjlUWbExsUt9Cjle2mxZ+63qmWSkgg4bi6Oz40v
	 kXtjqOlCnARmFWT8KWAvTbI1EHnA7kR+z7jK9YgQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ivy Lopez <skunkolee@gmail.com>,
	stable@kernel.org
Subject: [PATCH 7.3 0743/1124] usb: gadget: pch_udc: Disable VBUS work before removing the gadget
Date: Wed, 16 Dec 2026 15:48:04 +0100
Message-ID: <20261216145401.396567102@linuxfoundation.org>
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
@@ -1372,6 +1372,8 @@ static int pch_vbus_gpio_init(struct pch
 
 	dev->vbus_gpio.port = NULL;
 	dev->vbus_gpio.intr = 0;
+	INIT_WORK(&dev->vbus_gpio.irq_work_fall, pch_vbus_gpio_work_fall);
+	INIT_WORK(&dev->vbus_gpio.irq_work_rise, pch_vbus_gpio_work_rise);
 
 	/* Retrieve the GPIO line from the USB gadget device */
 	gpiod = devm_gpiod_get_optional(d, NULL, GPIOD_IN);
@@ -1380,7 +1382,6 @@ static int pch_vbus_gpio_init(struct pch
 	gpiod_set_consumer_name(gpiod, "pch_vbus");
 
 	dev->vbus_gpio.port = gpiod;
-	INIT_WORK(&dev->vbus_gpio.irq_work_fall, pch_vbus_gpio_work_fall);
 
 	irq_num = gpiod_to_irq(gpiod);
 	if (irq_num > 0) {
@@ -1389,8 +1390,6 @@ static int pch_vbus_gpio_init(struct pch
 			"vbus_detect", dev);
 		if (!err) {
 			dev->vbus_gpio.intr = irq_num;
-			INIT_WORK(&dev->vbus_gpio.irq_work_rise,
-				pch_vbus_gpio_work_rise);
 		} else {
 			pr_err("%s: can't request irq %d, err: %d\n",
 				__func__, irq_num, err);
@@ -3011,6 +3010,9 @@ static void pch_udc_remove(struct pci_de
 {
 	struct pch_udc_dev	*dev = pci_get_drvdata(pdev);
 
+	disable_work_sync(&dev->vbus_gpio.irq_work_fall);
+	disable_work_sync(&dev->vbus_gpio.irq_work_rise);
+
 	usb_del_gadget_udc(&dev->gadget);
 
 	/* gadget driver must not be registered */


