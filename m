Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869136;
	b=w9FcxnC6S5tjON4O4XxaKsYdjUdCy16VLYqC+bwAOKxQFYoc3UewcBcdIJhTSCL4+TIp
	 52nrm6wPtzxcU2z93cZzaZ6By+ji4PoL8jhybNzhngat9/4yfK6PP4fAtZXYZb9YIlMTQ
	 VEVAlmI7HyKdNgWCMFMBKKWYeHgX0tWIlANLsVVBKz/V4/yWp+7b9Dl+GxOt8poD8RAOZ
	 1hVkgVB3DCUYPFGXSwvfOKu96Ou+OCDfeutqxb8KNyB6xxrJjBRKYXbG0ZCKvSqfFwk+H
	 TNSTAdHaAnNHkOMjRKjZ1dbHEGUgdWvXyPtPmIbgBW3QILdlAYlKYvhohdXvbRfNJ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E216l14KSGPJhd2v3qrDGacuk4qkBAfwziUOqM8idhI=;
	b=FG75NCedz00JJNk3bZ8bIdPCMKBxcnIJ7v4ed2JelxLkCfKFbaBs4BKdiajntOEzqn5y
	 215k1oax7p67Nyun09KlatkX0Gb3Gx9Q+dwaw3xnAHKJEPQAARe38Kcmnrkytk2tCGRum
	 Drolx43jehuaaRJ0dHHgvfdEVfBBa5Dqc650I0Q+Y8yrCsHcKQsYTRiAwFccV9gn1xyn+
	 pOEZWwm22v16tsvYGXrAE866pm5qriowEGaCTv9eEQkXNdsciGQgYSvCzIOb0hX+H9KaU
	 ieSqeSLm2GLthcQvHjyMUXXLTOJhyYSq5Wpy5T8pbFMn2LDPaHLpNdxKWMajJGgtGqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxH4tsp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835DE606A333;
	Mon, 21 Dec 2026 16:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxH4tsp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E728B1F000D9;
	Mon, 21 Dec 2026 16:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869136;
	bh=E216l14KSGPJhd2v3qrDGacuk4qkBAfwziUOqM8idhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DxH4tsp5jgJY68JCK0Rv8iCpD6B5smUqVFkgb9akcTFLdwKG2vvIkkCgivYF/qb1L
	 A0U8zbzSM8xtPkywVrouJ1YRl9S7ESLpZutVGzGIBJBNgkXSiwl6uLQ0V2Luk27dtU
	 HsnQd2gpZroD8EYELuauNKrrjKGDzZwTPgK/DrrI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 277/359] gpio: mvebu: restore line configuration in the noirq phase
Date: Mon, 21 Dec 2026 16:52:57 +0100
Message-ID: <20261221155112.482766719@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit e0d172b4130a0738d3bb78d6c9e4f3894051255a ]

Since commit b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt
support") the irqchips set IRQCHIP_MASK_ON_SUSPEND, so
suspend_device_irqs() masks every non-wakeup line in hardware and
resume_device_irqs() unmasks it again at the end of
dpm_resume_noirq().

The driver still uses the legacy platform .suspend/.resume callbacks,
which run in the normal phase, after dpm_resume_noirq().  After a
power loss, the lines are therefore unmasked while GPIO_IN_POL and
GPIO_IO_CONF still hold their reset values, and a level-triggered line
whose polarity is wrong fires repeatedly until mvebu_gpio_resume()
restores the registers.  Before that commit the lines were only
disabled lazily, the unmask was never written to hardware, and the
reset-state mask registers kept them masked until .resume.

Save and restore the output, direction, blink and polarity registers
and the PWM state in the noirq phase through dev_pm_ops, so they are
back before resume_device_irqs() unmasks anything.

Keep the mask registers in the normal phase.  On MV78200 and Armada
XP they are per CPU, and suspend_device_irqs() and
resume_device_irqs() only touch the register of the CPU they run on.
Restoring the masks in the noirq phase, while the irqchip cache still
has every non-wakeup line masked, would clear those lines in every
CPU's register, and resume_device_irqs() would then unmask them on
one CPU only.

Fixes: b67e64d4eb97 ("gpio: mvebu: add wake-up interrupt support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211061743.887745-3-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 84 ++++++++++++++++++++++++++-------------
 1 file changed, 57 insertions(+), 27 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index f034bd54b7737..e3903556bd633 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1045,20 +1045,17 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	}
 }
 
-static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
+/*
+ * The per-CPU mask registers are saved and restored in the normal phase:
+ * suspend_device_irqs() and resume_device_irqs() mask and unmask lines on
+ * the running CPU only, so the masks must be saved before the former and
+ * restored after the latter, once the irqchip cache has every line back.
+ */
+static int mvebu_gpio_suspend(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 	int i;
 
-	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		    &mvchip->out_reg);
-	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		    &mvchip->io_conf_reg);
-	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		    &mvchip->blink_en_reg);
-	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		    &mvchip->in_pol_reg);
-
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
@@ -1091,24 +1088,12 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 		BUG();
 	}
 
-	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-		mvebu_pwm_suspend(mvchip);
-
 	return 0;
 }
 
-static int mvebu_gpio_resume(struct platform_device *pdev)
+static int mvebu_gpio_resume(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-
-	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		     mvchip->out_reg);
-	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		     mvchip->io_conf_reg);
-	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		     mvchip->blink_en_reg);
-	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		     mvchip->in_pol_reg);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
@@ -1130,6 +1115,46 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 					     gc->chip_types[1].mask_cache_priv);
 	}
 
+	return 0;
+}
+
+/*
+ * The line configuration is restored in the noirq phase, before
+ * resume_device_irqs() unmasks any line, so that no line is unmasked
+ * with its polarity or direction still at the reset value.
+ */
+static int mvebu_gpio_suspend_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		    &mvchip->out_reg);
+	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		    &mvchip->io_conf_reg);
+	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		    &mvchip->blink_en_reg);
+	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		    &mvchip->in_pol_reg);
+
+	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
+		mvebu_pwm_suspend(mvchip);
+
+	return 0;
+}
+
+static int mvebu_gpio_resume_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		     mvchip->out_reg);
+	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		     mvchip->io_conf_reg);
+	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		     mvchip->blink_en_reg);
+	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		     mvchip->in_pol_reg);
+
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
 		mvebu_pwm_resume(mvchip);
 
@@ -1411,13 +1436,18 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct dev_pm_ops mvebu_gpio_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend_noirq,
+				  mvebu_gpio_resume_noirq)
+};
+
 static struct platform_driver mvebu_gpio_driver = {
 	.driver		= {
 		.name		= "mvebu-gpio",
 		.of_match_table = mvebu_gpio_of_match,
+		.pm		= pm_sleep_ptr(&mvebu_gpio_pm_ops),
 	},
 	.probe		= mvebu_gpio_probe,
-	.suspend        = mvebu_gpio_suspend,
-	.resume         = mvebu_gpio_resume,
 };
 builtin_platform_driver(mvebu_gpio_driver);
-- 
2.53.0



