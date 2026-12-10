Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914677;
	b=0QvTYmgMWzWVcpf0LAixTTQvKOUYrRaJbaTZ4kF6YGIcrXTDgPfXqrLvQ+yn62ml6UKG
	 jOIANndgs0AnqNDNc+ZSRTpwJ9/9QBwJgcR6o7cRiwhCpzrSkVGNfdTZYkhXACi6e5/bX
	 55aYOZUWighCgEzo8WQuhPAOXBFs1NEpGqcO+59OhYjvZb6On9rrTBOm+eAgylXevlyzd
	 Srep6TZSvCWQdFfN3G71gujvSDURtATA1AxaG7TUlNKezo9qb/IWa+PD2KJBpHYwXh690
	 R/Wavs5q5N5y5/14uLZ7eTc8p2WgZvlV4b9YLPIAclQyemAtgghY74Nv3sY+BU68/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhJnSQ/YENlnZMSSGfFr2H2q4zMbS/1op7+ZmCwyGhc=;
	b=BnY4OkVTG+Su1VJTx8jNPR3Vlkr1Lo8pKapgUGW/RpBG5WP0v2CzI7IkuPBj74cWhhWe
	 v2k6FDecf57PN60Un4vbZI64vfr+UPCfmvmB60B5KOMbuBvWM6w6mdRJSDVqp1bYf8LKC
	 YuiyN85L7WnyGYOtlgRWUp9bXdKNhYeF4rfdrSeFm+JWaSvG4DuccGHZS5WhBfj99hTJN
	 sToshdr4a/lfZdWlmAo2fYd75LjfSWBNopVF62au7hcxDrg+hWfjbtgEtaoi1TltsGMMZ
	 zcYGqkChHKmmAaS9a3DqlgwyP/0dFe6Movq++7JK1tyXTbEKyXjutSQ97C5GkoWCKFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nllzXOCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FD5606A325;
	Thu, 10 Dec 2026 14:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nllzXOCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E091F0092B;
	Thu, 10 Dec 2026 14:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914677;
	bh=rhJnSQ/YENlnZMSSGfFr2H2q4zMbS/1op7+ZmCwyGhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nllzXOCVCzHhw+ZCraJwKjjeYg1zVVSa8eOeNEbPR/PNTzyQEoniTxi1QgYXeITjb
	 9kN6z9IdRMVkBROM1Jg6LdLVqzuKwFz3TRcncJd0Djfuxu3nAndiHLZSjBeji/6eCV
	 aH3ufug015MAC8rXz9LnIcC/w6HWa7grWQf6jJXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 305/592] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
Date: Thu, 10 Dec 2026 14:36:16 +0100
Message-ID: <20261210134040.160020080@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit f4379936003e4a233ed8d7b8ab299630bae85fec ]

Probe errors and manual unbind can leave the legacy IRQ domain pointing
to the old GPIO controller.

Avoid leaving the IRQ domain behind on probe errors by creating it after
the last fallible GPIO setup step. Defer GPIO-to-IRQ lookups until then
and keep the built-in system GPIO controller bound once its IRQ and
syscore users are active.

Fixes: 7a4d5079baf2 ("gpio: pxa: parse gpio from DTS file")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261129094739.1691742-1-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-pxa.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drivers/gpio/gpio-pxa.c b/drivers/gpio/gpio-pxa.c
index b8cafa7ca2ceb..0d96097a464cf 100644
--- a/drivers/gpio/gpio-pxa.c
+++ b/drivers/gpio/gpio-pxa.c
@@ -248,8 +248,15 @@ static bool pxa_gpio_has_pinctrl(void)
 static int pxa_gpio_to_irq(struct gpio_chip *chip, unsigned offset)
 {
 	struct pxa_gpio_chip *pchip = chip_to_pxachip(chip);
+	struct irq_domain *domain;
 
-	return irq_find_mapping(pchip->irqdomain, offset);
+	/* The GPIO chip is visible before the legacy domain is initialized. */
+	domain = smp_load_acquire(&pchip->irqdomain);
+
+	if (!domain)
+		return -EPROBE_DEFER;
+
+	return irq_find_mapping(domain, offset);
 }
 
 static int pxa_gpio_direction_input(struct gpio_chip *chip, unsigned offset)
@@ -369,7 +376,7 @@ static int pxa_init_gpio_chip(struct pxa_gpio_chip *pchip, int ngpio, void __iom
 		bank->regbase = regbase + BANK_OFF(i);
 	}
 
-	return gpiochip_add_data(&pchip->chip, pchip);
+	return devm_gpiochip_add_data(pchip->dev, &pchip->chip, pchip);
 }
 
 /* Update only those GRERx and GFERx edge detection register bits if those
@@ -611,6 +618,7 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	struct pxa_gpio_bank *c;
 	struct clk *clk;
 	struct pxa_gpio_platform_data *info;
+	struct irq_domain *domain;
 	void __iomem *gpio_reg_base;
 	int gpio, ret;
 	int irq0 = 0, irq1 = 0, irq_mux;
@@ -636,11 +644,6 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (!pxa_last_gpio)
 		return -EINVAL;
 
-	pchip->irqdomain = irq_domain_create_legacy(dev_fwnode(&pdev->dev), pxa_last_gpio + 1,
-						    irq_base, 0, &pxa_irq_domain_ops, pchip);
-	if (!pchip->irqdomain)
-		return -ENOMEM;
-
 	irq0 = platform_get_irq_byname_optional(pdev, "gpio0");
 	irq1 = platform_get_irq_byname_optional(pdev, "gpio1");
 	irq_mux = platform_get_irq_byname(pdev, "gpio_mux");
@@ -667,6 +670,13 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	domain = irq_domain_create_legacy(dev_fwnode(&pdev->dev), pxa_last_gpio + 1,
+					  irq_base, 0, &pxa_irq_domain_ops, pchip);
+	if (!domain)
+		return -ENOMEM;
+	/* Publish the fully initialized domain to concurrent GPIO-to-IRQ lookups. */
+	smp_store_release(&pchip->irqdomain, domain);
+
 	/* clear all GPIO edge detects */
 	for_each_gpio_bank(gpio, c, pchip) {
 		writel_relaxed(0, c->regbase + GFER_OFFSET);
@@ -721,6 +731,7 @@ static struct platform_driver pxa_gpio_driver = {
 	.probe		= pxa_gpio_probe,
 	.driver		= {
 		.name	= "pxa-gpio",
+		.suppress_bind_attrs = true,
 		.of_match_table = of_match_ptr(pxa_gpio_dt_ids),
 	},
 	.id_table	= gpio_id_table,
-- 
2.53.0



