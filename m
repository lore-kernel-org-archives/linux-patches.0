Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444496;
	b=iWzyGRm0paCFlUEdcsfB4QrUpnk2ZmMUdk8JR9jExkhWfG4HbdcuXbWZIj79eRyCTOeA
	 a8fr3LdYNxFbuExAxMrzMrX6BeiQcDPm7+OnOZ94oWMM9WF+WKCeLQrRa/46T6UiZPoIE
	 uHb6BVgFTo1K/+Tevm4rrALW9RHJ9dLA7T6AkTaZGemqpntnisAISfQ/AfYzEFSIDmeeY
	 OSutBImgVVftig0j2NRlaDF+ncfY9NAQGJVnbD5Ev62nLJBBJXziMvoOo/AgI6dWRD8zM
	 QNbM41S04MOJafdWGaUKlIzL4RECBn3CMpY2liaHi+4zRhpTq8wMYTb5HkIhaugia9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EX1SHGmbeJm0yXhD17VLa71WXYu84x76mFnxKOjdhOA=;
	b=r9/VWeD7toQFLeC7tx+dapItd2zeiJrB9ixO3wXd8nqq0aYYjsupSyu3X953TsOX0+v4
	 Ri9hWorBp3pkAgmKq8fdgo+RIIGg93sq5n2Tj0NSVFXflQP0Bv77guoCewI2j37yaNie2
	 LiXrfJeYglvIWkMn2hggIatyxrFexSSpH7BXx8cRsCx5hpiYhhl28YueItRZKYfBrCSiy
	 +iNMoD4XJSPKXhtM8MxDHi6F1RLWVN6PU6/alJY4kxrAH6tL9aM+ovYzLQxbN/sOpjENP
	 ey28BoB0biqph63Z+iFfzSMltIGFYE3bIOBx2G7fMtqXwocAuoOu+3BHj6alZnptLXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxSR9s1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3939A606A33A;
	Wed, 16 Dec 2026 18:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uxSR9s1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D03E1F00936;
	Wed, 16 Dec 2026 18:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444495;
	bh=EX1SHGmbeJm0yXhD17VLa71WXYu84x76mFnxKOjdhOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uxSR9s1mdHVSMkbPluYS9Mb1+0U/v5NTXyiD4eGr7qJu/wIFQygTDU8CeAYwQTpov
	 lLnDgcSK1SH8SFsgoXdf+OWECmVWeCiBq6BZlY3HjJx2ZBa8TuhxYLSm7baIbi9hAU
	 djO8FWSWUlowPTW0yDR+G95yIakQ45qQlnimo4Sk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 130/540] gpio: mvebu: dont re-mask irqs unmasked during early resume
Date: Wed, 16 Dec 2026 15:46:27 +0100
Message-ID: <20261216145249.799442711@linuxfoundation.org>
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

[ Upstream commit e0c5493e4b3963d56077859f1c3bfcf915a8f185 ]

mvebu_gpio_resume() writes back the mask registers saved at suspend
time, ANDed with the irqchip mask cache.  A line that was masked at
suspend time and unmasked before mvebu_gpio_resume() runs, for example
by enable_irq() in another driver's resume_noirq callback, is set in
both the cache and the hardware, but not in the saved value.  The
restore then masks it again behind genirq's back and its interrupts
are lost.

Include the current register value when restoring: keep a line
unmasked if it was unmasked at suspend time or is unmasked now, and
only while the cache still has it unmasked.  After a power loss the
mask registers come back as zero, so this changes nothing there.

Fixes: b5b7b487431b ("gpio: mvebu: add suspend/resume support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261206092341.951083-4-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 55 +++++++++++++++++++++++++++------------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index f1a8918c7f6bb..626dac5a6b600 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -974,6 +974,20 @@ static const struct of_device_id mvebu_gpio_of_match[] = {
 	},
 };
 
+/*
+ * Keep a line unmasked if it was unmasked at suspend time or has been unmasked
+ * since, for example by enable_irq() from another driver's resume_noirq
+ * callback, and only while the irqchip cache still has it unmasked.
+ */
+static void mvebu_gpio_restore_mask(struct regmap *map, unsigned int reg,
+				    u32 saved, u32 cache)
+{
+	u32 cur;
+
+	regmap_read(map, reg, &cur);
+	regmap_write(map, reg, (saved | cur) & cache);
+}
+
 static void
 mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 			     u32 edge_cache)
@@ -983,29 +997,35 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
-		regmap_write(mvchip->regs, GPIO_EDGE_MASK_OFF + mvchip->offset,
-			     mvchip->edge_mask_regs[0] & edge_cache);
-		regmap_write(mvchip->regs, GPIO_LEVEL_MASK_OFF + mvchip->offset,
-			     mvchip->level_mask_regs[0] & level_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_EDGE_MASK_OFF + mvchip->offset,
+					mvchip->edge_mask_regs[0], edge_cache);
+		mvebu_gpio_restore_mask(mvchip->regs,
+					GPIO_LEVEL_MASK_OFF + mvchip->offset,
+					mvchip->level_mask_regs[0], level_cache);
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_MV78200:
 		for (i = 0; i < 2; i++) {
-			regmap_write(mvchip->regs,
-				     GPIO_EDGE_MASK_MV78200_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->regs,
-				     GPIO_LEVEL_MASK_MV78200_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_EDGE_MASK_MV78200_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->regs,
+						GPIO_LEVEL_MASK_MV78200_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	case MVEBU_GPIO_SOC_VARIANT_ARMADAXP:
 		for (i = 0; i < 4; i++) {
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_EDGE_MASK_ARMADAXP_OFF(i),
-				     mvchip->edge_mask_regs[i] & edge_cache);
-			regmap_write(mvchip->percpu_regs,
-				     GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
-				     mvchip->level_mask_regs[i] & level_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_EDGE_MASK_ARMADAXP_OFF(i),
+						mvchip->edge_mask_regs[i],
+						edge_cache);
+			mvebu_gpio_restore_mask(mvchip->percpu_regs,
+						GPIO_LEVEL_MASK_ARMADAXP_OFF(i),
+						mvchip->level_mask_regs[i],
+						level_cache);
 		}
 		break;
 	default:
@@ -1081,7 +1101,8 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
 	 * unmasking one behind its back leaves an asserted level line that
-	 * nobody masks. Restore only bits the irqchip cache still has set.
+	 * nobody masks. Restore only bits the irqchip cache still has set; see
+	 * mvebu_gpio_restore_mask().
 	 *
 	 * Hold gc->lock across the writes so the restore cannot race the
 	 * mask/unmask handlers, which update the cache and write the mask
-- 
2.53.0



