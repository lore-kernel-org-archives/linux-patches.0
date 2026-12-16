Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433260;
	b=imA/ULPLy+YUadL0HCNsotHyH4PE6LYzuoPxY4lptGGXwBlI9lbSF0bZdcEbpbMuXIgW
	 DZNJPjy2pPRdaHk7po/qKtUMjdItJHMoScoLxDpHgyhGDtYeCZp867a9NBIgzrvHs2Yrd
	 7hLvcLYBwDXKBFXX7Z4+i6Uvc9bRxBOmpE1zHku4qRrW6sHGgV8TAfxga2WfQ7B+gS0jm
	 /1CJpsSbYEnW/D7bPLlgUme3Fn+TaCsccyiHLITLsLgGSF/Ft9TTUy83RKAkeXUQh1u+7
	 rov/SMqEOLFmCI/+5OBP1juaOx4kmexNsLkcMERZOi3sHPXfGDCFpB95coxJbRPZuhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OvkvpypKn9cABcFswhupDqCaKV5inB868SXeladriUM=;
	b=Y/v2RlUcqtYkzrSkc74tHz3M9qzQ05783ZmfJUuhGwK9CklCIpQM7AurdlRqQXld3HrG
	 3Hq15W7I5xJb/08K8aAyKlcVJgIPC89aWgVYIwuu4IND/5Om+hnNIzoyt0qpkjJhBxcOH
	 s5QZHuRi0apZ4dfHsgjN+K1f5rLTKLcxApN31vSinnIy9DIxa3am8pQOuAEyB4uc7MN++
	 WpijQewQuG15qI0+sWaepoQnysblwT6HOu5MNEJZM3qBNGi2aqNH6t1G8tOnoE1VZLITP
	 TSqTzp3ATPeNDti/8pF9P1zlaoaoUaaobW6zanQRvKzXDQHoPmmO5q4thJIevX2OEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8wTs752;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B71606A31D;
	Wed, 16 Dec 2026 15:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=L8wTs752
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820E51F00936;
	Wed, 16 Dec 2026 15:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433260;
	bh=OvkvpypKn9cABcFswhupDqCaKV5inB868SXeladriUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8wTs75243qhwe48IR3QO9AB6t0VOOhOoB5xMIwobm7sEEuIBOutM8L9Lzixa64Ok
	 7pxqkt0jsrm5bwWQ3f5FEqWBmY7JEDpwUZGDyrB8D6xc+EZNPfLEl8r/MRKyENcK9H
	 x0Qs2FahDvVab9tAc5+C52cAjRfcrYMNNsSn7eig=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0141/1124] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Wed, 16 Dec 2026 15:38:02 +0100
Message-ID: <20261216145346.123305886@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 8b666b6a7c6e70e22665ab082c5f7b1a15680def ]

Commit 42269cdb3d3b ("gpio: mvebu: fix sleeping-while-atomic in
mvebu_gpio_level_irq_mask()") made the driver's MMIO regmaps use raw
spinlocks, because the irq_chip mask/unmask callbacks write the mask
registers while holding the generic chip's raw gc->lock.  That only
covers the regmaps the driver creates itself.  On Armada 7K/8K
("marvell,armada-8k-gpio") the GPIO block sits inside a system
controller and the driver uses the parent's syscon regmap, which syscon
creates with an ordinary spinlock.  On PREEMPT_RT that lock sleeps, so
masking or unmasking a GPIO interrupt there still sleeps in atomic
context.

The syscon regmap's lock cannot be changed from here, and nothing else
accesses the GPIO bank's registers at its offset, so the shared lock is
not protecting anything this driver needs.  Map the parent's register
range again and create a regmap of our own with the raw-locked
mvebu_gpio_regmap_config, as the non-syscon path already does.  The
mapping is not requested, as syscon does not request it either.

Fixes: b6730b20837e ("gpio: mvebu: Add support for the Armada 7K/8K SoCs")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261206092341.951083-2-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index e16ba0204bff8..f4d0defa273e7 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -42,8 +42,8 @@
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
-#include <linux/mfd/syscon.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -1163,7 +1163,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
 static int mvebu_gpio_probe_syscon(struct platform_device *pdev,
 				   struct mvebu_gpio_chip *mvchip)
 {
-	mvchip->regs = syscon_node_to_regmap(pdev->dev.parent->of_node);
+	struct device_node *np = pdev->dev.parent->of_node;
+	void __iomem *base;
+	struct resource res;
+	int ret;
+
+	/*
+	 * The GPIO registers live inside the parent system controller, but
+	 * don't use its syscon regmap: that one is created with a normal
+	 * spinlock, which sleeps on PREEMPT_RT, and the irq_chip callbacks
+	 * write the mask registers under the raw gc->lock. This driver is
+	 * the only user of the registers at its offset, so map the parent's
+	 * range again and access it through a raw-locked regmap of our own.
+	 */
+	ret = of_address_to_resource(np, 0, &res);
+	if (ret)
+		return ret;
+
+	base = devm_ioremap(&pdev->dev, res.start, resource_size(&res));
+	if (!base)
+		return -ENOMEM;
+
+	mvchip->regs = devm_regmap_init_mmio(&pdev->dev, base,
+					     &mvebu_gpio_regmap_config);
 	if (IS_ERR(mvchip->regs))
 		return PTR_ERR(mvchip->regs);
 
-- 
2.53.0



