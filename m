Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440128;
	b=X2rSLFwK4PdOVme1bMjRZDFrd1bEY77R4VbWCM4UKaoD0weZ2wrP5n6ki4JUyTUmaii+
	 IPfqJ4CYjuvLlMmy2mJvEUKvt8Q31CMqb9pfHBPqtRydq9LuIBEnT9IRqnBjGVCUsD6yd
	 Yy4QticX9nIwduQX0Cvmdile2a4g7IPT+KUsEo+zH7ZW8Zwr3ZTwD+JaGJXcUQhEve1i3
	 VUuN+CZoV5nF+ey2045XKhJg/rBJLBsREyW3zeYGIwXNQ30JLyCxx2nA6+ctCeNvqWjZZ
	 YSQXHZLnm0nvoGagqJBgutTo76vFWAmJNflVf0vH0bM4fkrcgudT4iV8QtFBe0txRCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zqadKuqO/883vjd5L7QNw5Jwo20ldREOIfpp0TI2ctM=;
	b=HvVNMcffYMxyPOGcZ2k3Uw3MP78sVQp9hyXBGPPpIdvRksmwc36I49hGylndVqoHt32l
	 34aaAg0DwOMOpbYwdSs4sT8KA82UsbY4i20PHlIa4oTCGRPaRyPcOwfJqbH8+gNNtjZP0
	 fSNwGuf1j+nBpTPI/l4BgxhYqLVCbvHh8XSj5EB2R5Uxe0qTDzsiOLtBWgCUSCtVeLjvz
	 Ct6Z9lE9CDa3MLaQE//THhURe+hQKcUa2LpFxzEwOi/Y+ALjBGnZts7IevvpiyicOYn1t
	 KpEy53UglmOhtn2PZLTUwJeF8V/sXlBZ4b/KbXRJ20lbv8GOE+8Yny/J8BjjR/Is6vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GEmCs5Fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD6E606A320;
	Wed, 16 Dec 2026 16:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GEmCs5Fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 318AD1F00936;
	Wed, 16 Dec 2026 16:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440128;
	bh=zqadKuqO/883vjd5L7QNw5Jwo20ldREOIfpp0TI2ctM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GEmCs5Fbiv6gcVbe8aZyKY0Z/OLDaR5u+Ta1Yf7/DOILuYgmRNFLUUCdFsQYZItE1
	 I4ysSuPtK1l6gXsTJto7BtTn4++GuC+7jlIiNDxJb8IUmoKBg2MkqP8WJ5GXXO7WNS
	 bizpTM39bg15w9eDOkkCFt84dWkshMTBjpVLxlI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pan Chuang <panchuang@vivo.com>,
	Sasha Levin <sashal@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>
Subject: [PATCH 6.18 942/986] usb: gadget: Remove redundant dev_err()
Date: Wed, 16 Dec 2026 15:53:21 +0100
Message-ID: <20261216145351.561808345@linuxfoundation.org>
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

From: Pan Chuang <panchuang@vivo.com>

[ Upstream commit c936c57e74a1bd6870c4e57d4545ca1a989999d7 ]

Since commit 55b48e23f5c4 ("genirq/devres: Add error handling in
devm_request_*_irq()"),
devm_request_irq() and devm_request_threaded_irq() automatically log
detailed error messages on failure. Remove the now-redundant
driver-specific dev_err() calls.

Signed-off-by: Pan Chuang <panchuang@vivo.com>
Reviewed-by: Herve Codina <herve.codina@bootlin.com> # renesas_usbf.c
Link: https://patch.msgid.link/20260731035448.252289-6-panchuang@vivo.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: e1af5eba00a4 ("usb: gadget: r8a66597: free the IRQ before deleting the timer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/udc/aspeed-vhub/core.c |    4 +---
 drivers/usb/gadget/udc/aspeed_udc.c       |    4 +---
 drivers/usb/gadget/udc/atmel_usba_udc.c   |    5 +----
 drivers/usb/gadget/udc/r8a66597-udc.c     |    4 +---
 drivers/usb/gadget/udc/renesas_usbf.c     |    8 ++------
 drivers/usb/gadget/udc/snps_udc_plat.c    |    4 +---
 drivers/usb/gadget/udc/tegra-xudc.c       |    5 +----
 7 files changed, 8 insertions(+), 26 deletions(-)

--- a/drivers/usb/gadget/udc/aspeed-vhub/core.c
+++ b/drivers/usb/gadget/udc/aspeed-vhub/core.c
@@ -369,10 +369,8 @@ static int ast_vhub_probe(struct platfor
 	}
 	rc = devm_request_irq(&pdev->dev, vhub->irq, ast_vhub_irq, 0,
 			      KBUILD_MODNAME, vhub);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to request interrupt\n");
+	if (rc)
 		goto err;
-	}
 
 	/*
 	 * Allocate DMA buffers for all EP0s in one chunk,
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1568,10 +1568,8 @@ static int ast_udc_probe(struct platform
 
 	rc = devm_request_irq(&pdev->dev, udc->irq, ast_udc_isr, 0,
 			      KBUILD_MODNAME, udc);
-	if (rc) {
-		dev_err(&pdev->dev, "Failed to request interrupt\n");
+	if (rc)
 		goto err_cleanup;
-	}
 
 	rc = usb_add_gadget_udc(&pdev->dev, &udc->gadget);
 	if (rc) {
--- a/drivers/usb/gadget/udc/atmel_usba_udc.c
+++ b/drivers/usb/gadget/udc/atmel_usba_udc.c
@@ -2332,11 +2332,8 @@ static int usba_udc_probe(struct platfor
 
 	ret = devm_request_irq(&pdev->dev, irq, usba_udc_irq, 0,
 				"atmel_usba_udc", udc);
-	if (ret) {
-		dev_err(&pdev->dev, "Cannot request irq %d (error %d)\n",
-			irq, ret);
+	if (ret)
 		return ret;
-	}
 	udc->irq = irq;
 
 	if (udc->vbus_pin) {
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1906,10 +1906,8 @@ static int r8a66597_probe(struct platfor
 
 	ret = devm_request_irq(dev, irq, r8a66597_irq, IRQF_SHARED,
 			       udc_name, r8a66597);
-	if (ret < 0) {
-		dev_err(dev, "request_irq error (%d)\n", ret);
+	if (ret < 0)
 		goto clean_up2;
-	}
 
 	INIT_LIST_HEAD(&r8a66597->gadget.ep_list);
 	r8a66597->gadget.ep0 = &r8a66597->ep[0].ep;
--- a/drivers/usb/gadget/udc/renesas_usbf.c
+++ b/drivers/usb/gadget/udc/renesas_usbf.c
@@ -3336,19 +3336,15 @@ static int usbf_probe(struct platform_de
 	if (irq < 0)
 		return irq;
 	ret = devm_request_irq(dev, irq, usbf_epc_irq, 0, "usbf-epc", udc);
-	if (ret) {
-		dev_err(dev, "cannot request irq %d err %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	irq = platform_get_irq(pdev, 1);
 	if (irq < 0)
 		return irq;
 	ret = devm_request_irq(dev, irq, usbf_ahb_epc_irq, 0, "usbf-ahb-epc", udc);
-	if (ret) {
-		dev_err(dev, "cannot request irq %d err %d\n", irq, ret);
+	if (ret)
 		return ret;
-	}
 
 	usbf_reg_bitset(udc, USBF_REG_AHBMCTR, USBF_SYS_WBURST_TYPE);
 
--- a/drivers/usb/gadget/udc/snps_udc_plat.c
+++ b/drivers/usb/gadget/udc/snps_udc_plat.c
@@ -192,10 +192,8 @@ static int udc_plat_probe(struct platfor
 
 	ret = devm_request_irq(dev, udc->irq, udc_irq, IRQF_SHARED,
 			       "snps-udc", udc);
-	if (ret < 0) {
-		dev_err(dev, "Request irq %d failed for UDC\n", udc->irq);
+	if (ret < 0)
 		goto exit_dma;
-	}
 
 	platform_set_drvdata(pdev, udc);
 	udc->chiprev = UDC_BCM_REV;
--- a/drivers/usb/gadget/udc/tegra-xudc.c
+++ b/drivers/usb/gadget/udc/tegra-xudc.c
@@ -3803,11 +3803,8 @@ static int tegra_xudc_probe(struct platf
 
 	err = devm_request_irq(&pdev->dev, xudc->irq, tegra_xudc_irq, 0,
 			       dev_name(&pdev->dev), xudc);
-	if (err < 0) {
-		dev_err(xudc->dev, "failed to claim IRQ#%u: %d\n", xudc->irq,
-			err);
+	if (err < 0)
 		return err;
-	}
 
 	xudc->clks = devm_kcalloc(&pdev->dev, xudc->soc->num_clks, sizeof(*xudc->clks),
 				  GFP_KERNEL);


