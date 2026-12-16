Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444493;
	b=eqx3E73ffZhm8CClkDe3FsKASPFCT/4rAJGeNHOoQmJMur0DU93mzPAEfIhhj4TjiXLI
	 qPFpYZZG2juzlJnbaAiJ7P+uGCa1sZBpu0pSdeJHpUMDeB0VJuG4k2smgRWMyEVkH/C3J
	 SRdzKXuGtXMwAsMOdKefP+S7khodBOaahlvgpCdMMTG45wmOtf+GBVxAE6itQLENskJkB
	 p8+oPwMSVWYBmrSZ7/iMIIO/D/AUn0KnKH/T7sgU2icJz+TEGaYGLW5wlx1+xf8j2mA46
	 w3jQk33r98qS1TbDdCu5vx2moNDF97i+JC35SP4ZQoj4dxZ1DfUX7rYuoiAu4MkF2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v4K6UFIQnZE6YSL929lKLJbw0WK04cke/Os+44wcY3o=;
	b=FGCNnAtz3yO32nFrgPOxoIUQ6iFAbHFYiE5W3QUvFhBKAuC2eWkNl38AH+vpKhyEN9pr
	 fRf4BS51FYWIsDgUW0vljpzeF5cXw6gsnLehRgHE2nX8doH0xzuMZQAj7tmghOPCAJUx4
	 MDALlknhHJWQG09WKIVElV0fq4hhTwdZFnhr6OD5ULyoIphAnVJzvbVTthpn/KibMh7gj
	 hmowjRYWOYCP4syPDEJkpjw4lSGx5+QNXXsYMWSRw9Te0g3kBDyVtbo8XB4C6NlDSvUqh
	 OHFxakJn2OMPVPWowhjURkiv4gJxzcEzyoklKuFiYbchr20IWbWjjgpFK+GMbeDNFzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJgY0sAq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B61606A69B;
	Wed, 16 Dec 2026 18:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJgY0sAq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850E51F01566;
	Wed, 16 Dec 2026 18:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444493;
	bh=v4K6UFIQnZE6YSL929lKLJbw0WK04cke/Os+44wcY3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJgY0sAqLM6KScxzYN4itDhG2KH9TZ+EOPV4M1zliCRTMJUGG+kyIQ6PYZKcyEr7j
	 hTrELKxpJrgifXskXvgE3Lwy72IYnzixukJxdQV11yfkjG7lOfq0BN4EJDg+cXeAV5
	 ft1/fKp/d84pBaK0hq9ahtmYgaedZQBGeoUC1GgQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 129/540] gpio: mvebu: restore suspend-time irq masks under gc->lock
Date: Wed, 16 Dec 2026 15:46:26 +0100
Message-ID: <20261216145249.763776785@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 9615e6b160d0a9d9f826bb155795b101a4ebd897 ]

mvebu_gpio_resume() snapshots the irqchip's mask_cache_priv under
gc->lock, drops the lock, and only then writes the saved edge/level
masks ANDed with that snapshot back to hardware.  A mask or unmask
handler running in that window updates the cache and the register, and
the restore then overwrites the register with the stale value.  A line
masked in the window ends up unmasked behind genirq's back, so an
asserted level line has nobody to ack it and the chained handler
storms; a line unmasked in the window stays masked in hardware and
loses its interrupts.

Hold gc->lock for the whole restore, as the mask/unmask handlers
already do for their cache update and register write, so the two
cannot interleave.  Move the per-variant register writes into
mvebu_gpio_restore_irq_masks() to keep the locked section readable,
and replace the BUG() on an unknown SoC variant with WARN_ON_ONCE().

Controllers without an irq domain no longer have their mask registers
written on resume.  Nothing unmasks lines on such a controller, so the
registers it saved at suspend time are not ones the driver set.

Fixes: 02af7eac17bc ("gpio: mvebu: keep resume masks within the irqchip cache")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261206092341.951083-3-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 88 ++++++++++++++++++++-------------------
 1 file changed, 46 insertions(+), 42 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 3dd73e950ac57..f1a8918c7f6bb 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -974,6 +974,45 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+static void
+mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
+			     u32 edge_cache)
+{
+	int i;
+
+	switch (mvchip->soc_variant) {
+	case MVEBU_GPIO_SOC_VARIANT_ORION:
+	case MVEBU_GPIO_SOC_VARIANT_A8K:
+		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
+			     mvchip->edge_mask_regs[0] & edge_cache);
+		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
+			     mvchip->level_mask_regs[0] & level_cache);
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_MV78200:
+		for (i = 0; i < 2; i++) {
+			regmap_write(mvchip->regs,
+				     GPIO_EDGE_MASK_MV78200_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->regs,
+				     GPIO_LEVEL_MASK_MV78200_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
+		for (i = 0; i < 4; i++) {
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+				     mvchip->edge_mask_regs[i] & edge_cache);
+			regmap_write(mvchip->percpu_regs,
+				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+				     mvchip->level_mask_regs[i] & level_cache);
+		}
+		break;
+	default:
+		WARN_ON_ONCE(1);
+	}
+}
+
 static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
@@ -1029,9 +1068,6 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 static int mvebu_gpio_resume(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-	u32 edge_cache = ~0U, level_cache = ~0U;
-	unsigned long flags;
-	int i;
 
 	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
 		     mvchip->out_reg);
@@ -1047,50 +1083,18 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	 * unmasking one behind its back leaves an asserted level line that
 	 * nobody masks. Restore only bits the irqchip cache still has set.
 	 *
-	 * Snapshot the caches under the raw spinlock, but release it before
-	 * the regmap writes below: regmap_write() takes a sleepable lock on
-	 * PREEMPT_RT.
+	 * Hold gc->lock across the writes so the restore cannot race the
+	 * mask/unmask handlers, which update the cache and write the mask
+	 * registers under the same lock.
 	 */
 	if (mvchip->domain) {
 		struct irq_chip_generic *gc;
 
 		gc = irq_get_domain_generic_chip(mvchip->domain, 0);
-		raw_spin_lock_irqsave(&gc->lock, flags);
-		level_cache = gc->chip_types[0].mask_cache_priv;
-		edge_cache = gc->chip_types[1].mask_cache_priv;
-		raw_spin_unlock_irqrestore(&gc->lock, flags);
-	}
-
-	switch (mvchip->soc_variant) {
-	case MVEBU_GPIO_SOC_VARIANT_ORION:
-	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_MV78200:
-		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
-		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
-		}
-		break;
-	default:
-		BUG();
+		guard(raw_spinlock_irqsave)(&gc->lock);
+		mvebu_gpio_restore_irq_masks(mvchip,
+					     gc->chip_types[0].mask_cache_priv,
+					     gc->chip_types[1].mask_cache_priv);
 	}
 
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-- 
2.53.0



