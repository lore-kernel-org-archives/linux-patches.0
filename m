Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445191;
	b=1anDx/7MrAnA+3EQ71HGm8kqqNwH2sZrZRwwEKfROfav4ZroGPFqjkwofeZqcnKauuLK
	 SVn9v0Ia6WuVbqSq572v/8QI9deTY4Tv5il7B3QMBexUebplZSwmiJJthh0lNNMltkf1y
	 ioUkQd+Ot0orTaVqXkSkIflMAO/PUSkiamgSYP1u5Nr3pOCJX/tH1MgLcXCBXtsEXq03T
	 L1SFttBiH1QQDGG2PtWgrvc/q5ZTzdYkC3F+sFZ/M039B6FxUGkjbEsvtnSUdbcNa/5Dh
	 Iu3cwPJlndbNWwtjsIjWxmpQm3AhfLsQTi+sZWr06BxPOISP7URetS02hIZcxEOabNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6if0O6w9zDseCzBiCVUpygm7frWi1ezCBmoJyydmEak=;
	b=S547zZMg0PiglAXvdpOcAvr5u8Ckg2WPPVD/1NsX3BInmJuhxpuGHvhEtsrGPzE1wm/y
	 CP5jjXoc8nKx5mchxKEiw77aAB+md/LwqIKUtM2Xsoirkh4QahSZR4cZMxUMSOGvF6bTr
	 LWZjJsV1mItFAmVF4bSAbnDMTPqlh6rqPBd0O+46lWyEEIGYalzChWyKppxrI9PXzHwKN
	 PDux+XgIafSgbKl7CCPBm4jRwvSJVFNq2bxGxkPDcde7wNcmdhHGvHDKwxVZr9bocQVsv
	 3vdL3nqRX559czulEcA/FGhRNGxvK/YuSdYxc4FoRQ6y7lDkgITDs1SiipVrb+pbfIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UHUKJ7We;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE748606A31D;
	Wed, 16 Dec 2026 18:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UHUKJ7We
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D1C21F00936;
	Wed, 16 Dec 2026 18:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445191;
	bh=6if0O6w9zDseCzBiCVUpygm7frWi1ezCBmoJyydmEak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHUKJ7WeQLN62Ni2DALtFybbDPWuMw2U3RSHSF7SiUOLjpsYBf/k2QXVNInxGrbb0
	 b2IWqSHmZXVOPI+uPlZZfyilZhCt++wTy/SOlq+OtqXXp2Qfyiuy3r44kuIKAIHiLz
	 OgAxPRUuIO2hahc1pp8Nale6jAk8wFeB6cFCcfvo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 373/540] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
Date: Wed, 16 Dec 2026 15:50:30 +0100
Message-ID: <20261216145256.630693687@linuxfoundation.org>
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
[ sashal: Used irq_domain_add_legacy() with pdev->dev.of_node instead of irq_domain_create_legacy() with dev_fwnode(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-pxa.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-pxa.c b/drivers/gpio/gpio-pxa.c
index 15eb2f83d2839..bda10787740bb 100644
--- a/drivers/gpio/gpio-pxa.c
+++ b/drivers/gpio/gpio-pxa.c
@@ -254,8 +254,15 @@ static bool pxa_gpio_has_pinctrl(void)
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
@@ -375,7 +382,7 @@ static int pxa_init_gpio_chip(struct pxa_gpio_chip *pchip, int ngpio, void __iom
 		bank->regbase = regbase + BANK_OFF(i);
 	}
 
-	return gpiochip_add_data(&pchip->chip, pchip);
+	return devm_gpiochip_add_data(pchip->dev, &pchip->chip, pchip);
 }
 
 /* Update only those GRERx and GFERx edge detection register bits if those
@@ -617,6 +624,7 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	struct pxa_gpio_bank *c;
 	struct clk *clk;
 	struct pxa_gpio_platform_data *info;
+	struct irq_domain *domain;
 	void __iomem *gpio_reg_base;
 	int gpio, ret;
 	int irq0 = 0, irq1 = 0, irq_mux;
@@ -642,12 +650,6 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (!pxa_last_gpio)
 		return -EINVAL;
 
-	pchip->irqdomain = irq_domain_add_legacy(pdev->dev.of_node,
-						 pxa_last_gpio + 1, irq_base,
-						 0, &pxa_irq_domain_ops, pchip);
-	if (!pchip->irqdomain)
-		return -ENOMEM;
-
 	irq0 = platform_get_irq_byname_optional(pdev, "gpio0");
 	irq1 = platform_get_irq_byname_optional(pdev, "gpio1");
 	irq_mux = platform_get_irq_byname(pdev, "gpio_mux");
@@ -674,6 +676,13 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	domain = irq_domain_add_legacy(pdev->dev.of_node, pxa_last_gpio + 1,
+				       irq_base, 0, &pxa_irq_domain_ops, pchip);
+	if (!domain)
+		return -ENOMEM;
+	/* Publish the fully initialized domain to concurrent GPIO-to-IRQ lookups. */
+	smp_store_release(&pchip->irqdomain, domain);
+
 	/* clear all GPIO edge detects */
 	for_each_gpio_bank(gpio, c, pchip) {
 		writel_relaxed(0, c->regbase + GFER_OFFSET);
@@ -728,6 +737,7 @@ static struct platform_driver pxa_gpio_driver = {
 	.probe		= pxa_gpio_probe,
 	.driver		= {
 		.name	= "pxa-gpio",
+		.suppress_bind_attrs = true,
 		.of_match_table = of_match_ptr(pxa_gpio_dt_ids),
 	},
 	.id_table	= gpio_id_table,
-- 
2.53.0



