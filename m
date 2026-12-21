Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870150;
	b=qvh6333DtKYFApKdfiU2uKjwX8ogItROK6swxMMbgQzypnLW94AkJW9ODoRmad1VkzRQ
	 HnbV4eOKCndSLvwKr3Lu7BMj+aQfmEcFlaCHCa1nVfnAZoA35tOZYFrpihY/xBmeyGRlf
	 //psxDY7rueZwUFOmDcGXm2m2BGmcb11nXBrdD7UNO72/E8dUYQZApCJttw5UmUm4S5GV
	 jf+8miSY4Zoxgbi4c4Er6IRaQI+EbRvdbOeTH7izGGkNpSYytSfxQCidq7YTajUligfoz
	 tbTk3cSD0fTNwqY2gxpzwxzf+4xEtGxKHDHnQmRtfg60D/cnnfjfFL3BkyCkUfy1fkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iQ/VsdvR3wQj0WXoIxMSHeaIBVuQaOJ1PGMCOUwfn8=;
	b=lR9hN2hmZDVIl2SGyr7RQzxYHeAmbFmWcIWzPiM2w4mnxtaZeUB6iJc2fKWrogbIoa20
	 tMDZbMi6y8E9png+55qQhpEnqjLQ3ymiWLdlUFy6/uHDsTViE8bhnICqd3KvPiftzYESv
	 PtkY5IXP3H3hQ593eZHHrAVOnd/n6aW4nn6D3kAcA8qMEsxxDRgFNrTc1w6lLVpJZjwsa
	 3zFvScoMqdC03yYbvzG3r5jBjJcSISDtXXLvYCGc+deElXj1xbJtwP084b3t1lOXTDEBx
	 0wWvCLiP9tyEtzjFdW7TweMpDwER64R1oOjnMnc/vzMuPDpOjwfByyPPac8GTY1VYTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QlF18naC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C092606A31A;
	Mon, 21 Dec 2026 16:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QlF18naC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8081F000D9;
	Mon, 21 Dec 2026 16:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870150;
	bh=3iQ/VsdvR3wQj0WXoIxMSHeaIBVuQaOJ1PGMCOUwfn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QlF18naCo7eg9LNB+I9Ngi0FDUdJcKDEwADkYCCFulmxA0WZVVDxZu9lqSPTjYcOL
	 HEoHKzSliaHw+b1Vqo10YhM7253MQ5bDxnNNS/aKp40fwrn+Q1wigzgDkq8YmExFsa
	 gGdUL4D8iCsvaq9GgjqV2dY5ZEJdcLtOq+aqcFKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ShanShanZhang <shanshanzhang711@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 276/336] gpio: uniphier: Use raw spinlock for register updates
Date: Mon, 21 Dec 2026 16:53:37 +0100
Message-ID: <20261221155109.796416449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: ShanShanZhang <shanshanzhang711@gmail.com>

[ Upstream commit 27791b886049fc664dc2cb1cd517807f0895450b ]

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context. Use the scoped guard helper to keep the lock and unlock paired.

This was found by static analysis; no runtime trace is available.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261216064457.101474-1-shanshanzhang711@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-uniphier.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index 197bb1d22b3c8..61ae0c5dbeea2 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -4,6 +4,7 @@
 //   Author: Masahiro Yamada <yamada.masahiro@socionext.com>
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/gpio/driver.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -29,7 +30,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -59,15 +60,13 @@ static void uniphier_gpio_get_bank_and_mask(unsigned int offset,
 static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 				     unsigned int reg, u32 mask, u32 val)
 {
-	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(raw_spinlock_irqsave)(&priv->lock);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -375,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.53.0



