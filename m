Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911121;
	b=sK0OR2fcOTpjQ4cp/9pP/BWc0g8nLF6Tutk1AG1IcQLbCRYSz0wTtdJQnEFG11KTrffS
	 xVFoMY7O9jkRBP8/UFDUL4UxGU4bEwqqswogdmWs85tRx1GxjmEaQyAyrRc1lWU+uY50Y
	 nx9tLDVMDko1HSSn8HWqCx7oWQG1DGUkorS9gmwcgLfyW1Rl2RLe04QVKwpt1DjWl+kCR
	 e/Zfw/fsBVkDRtbl4tOAUJhxxWcGM811/rjDQ4uvNRz5fAwuHrNWM9s1spEY8c+vY8FvX
	 rOk0ClRdhFKgLG+v/8T/Yy3MtowrdXzIk28yQ39UZqJwfTztFWtEk6H0SXq7WehGUPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4fisgbjXJqDMx7Wd4SfHAaeJ4ojwxwEXb/Kb51dMigM=;
	b=alwYbdnm3u2TSGph+QeeqokYg/Yv6GBS5U621Gk6Bs9EsdPEs5QpIVAWc7cy2SAn+xNA
	 SsYJ5PqKzVIKvxYvfh1d3wultR00Tjk7OuOPUW5eNwqHuiAKVuLoNUACNtBRilQCDqf/L
	 YeSNKNZmBe9793WvgSgVAOFwXQiGhUTDlU4RKunTzLb/0kuvboCW7N5e2nXYlH9Oe6WrT
	 Yujm/TYPQN3cqqBDOAegwyN6z0P4kP3rRZkp/ghznbSNFHfsXTsGYsyDUM1UFMBZqhqgU
	 Md1GjexZaHP/1fUkguVKwOF39pI7GUiE9s93YTvJKEgT0RBZB9UK0MYHTPMzkbewkXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qGr0mOMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E35606A325;
	Thu, 10 Dec 2026 13:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qGr0mOMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403F41F00936;
	Thu, 10 Dec 2026 13:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911120;
	bh=4fisgbjXJqDMx7Wd4SfHAaeJ4ojwxwEXb/Kb51dMigM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qGr0mOMHlbyTEH4fBCUslpc+c0VqtTx783dAWoxrZ9fyfZxT/GcHz9oHaCNpOGk7v
	 EkE9ldCc8hMkz3gZJ3C0OTcbMZ+//awqyo59nr0ObZMWSQtnHrWSg3Kjtsjk2ThsaR
	 L7dN8xWyr9vM12NZ9y2iiEwOa4so8nD0b9U80+uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 353/509] gpio: pxa: Publish the legacy IRQ domain after GPIO setup succeeds
Date: Thu, 10 Dec 2026 14:38:20 +0100
Message-ID: <20261210134032.702929539@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 2b5da973f51fe..5dbbab81af887 100644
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
@@ -371,7 +378,7 @@ static int pxa_init_gpio_chip(struct pxa_gpio_chip *pchip, int ngpio, void __iom
 		bank->regbase = regbase + BANK_OFF(i);
 	}
 
-	return gpiochip_add_data(&pchip->chip, pchip);
+	return devm_gpiochip_add_data(pchip->dev, &pchip->chip, pchip);
 }
 
 /* Update only those GRERx and GFERx edge detection register bits if those
@@ -613,6 +620,7 @@ static int pxa_gpio_probe(struct platform_device *pdev)
 	struct pxa_gpio_bank *c;
 	struct clk *clk;
 	struct pxa_gpio_platform_data *info;
+	struct irq_domain *domain;
 	void __iomem *gpio_reg_base;
 	int gpio, ret;
 	int irq0 = 0, irq1 = 0, irq_mux;
@@ -638,11 +646,6 @@ static int pxa_gpio_probe(struct platform_device *pdev)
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
@@ -669,6 +672,13 @@ static int pxa_gpio_probe(struct platform_device *pdev)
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
@@ -723,6 +733,7 @@ static struct platform_driver pxa_gpio_driver = {
 	.probe		= pxa_gpio_probe,
 	.driver		= {
 		.name	= "pxa-gpio",
+		.suppress_bind_attrs = true,
 		.of_match_table = of_match_ptr(pxa_gpio_dt_ids),
 	},
 	.id_table	= gpio_id_table,
-- 
2.53.0



