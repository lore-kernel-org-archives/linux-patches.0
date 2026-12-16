Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438000;
	b=RPyyORa0mQsjfSrdGoGJPK1f3CI56IrkGBMQxvs24uRs1TEmAomIUc0d8RfWlEI8ZTw3
	 ZBa7+bHXaBCe4XZ2WLR8b33F9K1cTB/CwsB0Mj7SXRs4p4i19DPcwx72BqiDIFraSVUx0
	 NaONPT/F6wXSUgR8LkAbrkCHZ9Km0Er14vj3Yn+yTJRJhcMwH9c1WI/mzspp3WPJ07btm
	 hUSsnehOFzUmPhLsi2T0yte2mkRYEq8iE5RdEnqVxR+bN5VLN8qxbTcwhCxeXxP2dJWK9
	 Cmgj1uSSbGgslHbBkD7mHgHGxxbK5Y2Xixewg3rD33nYrqJahYX+3z1nzXuujO3OuGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XA5doQse9XVqh6JFlnkUFD7PJ/xH5/BBraSVR5YhwmI=;
	b=yfC9Gs3QMjxcUXsiwf/hMF2xjmqDt5vDpUPtZswc57aR1TXCOKaMW3lr4c3WbL+ANhAs
	 T+Wl0fJZ/FD4jA4ELHnj0DoCAd8mmhhcQagdulZlSIPnAwH8ExyHc8pBqrF+/8KyxW+5D
	 z3T7GtsqxzQSEPwVKpiC/U4gVBzyCO9CekMjn+GK3doATgv50m3EXt0WXZoqMa0AFsKYT
	 kSmQxZr1IS3k1jRokuv89ODBF/gk96/KfGBc6py2sZrMqQy5RcxbeuaDp6mj9DFhoYlMQ
	 sDUG4ZyiNmS6lkzda3dHDiFEPvuS+oMmGiqJVvkeP8RbkRm+YOzbPiaR2z47q3uT9PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmEwGj6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76F5606A31D;
	Wed, 16 Dec 2026 16:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmEwGj6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1D1B1F00936;
	Wed, 16 Dec 2026 16:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438000;
	bh=XA5doQse9XVqh6JFlnkUFD7PJ/xH5/BBraSVR5YhwmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mmEwGj6Q2OhOmz1xGN+P+efYQm6aO7k1lVWuaHIGS7OznyEgXwkPxhlKnEE/Isc/U
	 Zq3Ma/HOsJmXQD1YBB6kkveGNhsu0tFHG82mBGPRixYkb8b0vE43BygcWzZw0vkpkw
	 ut10anWkoLtw6zCxk2ffjOJjvWSvKSw8XU+ZaKeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 147/986] gpio: mvebu: use a raw-locked regmap on Armada 7K/8K too
Date: Wed, 16 Dec 2026 15:40:06 +0100
Message-ID: <20261216145333.095102057@linuxfoundation.org>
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
index 689eb0f7d397a..c345552a2d942 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -41,8 +41,8 @@
 #include <linux/irq.h>
 #include <linux/irqchip/chained_irq.h>
 #include <linux/irqdomain.h>
-#include <linux/mfd/syscon.h>
 #include <linux/of.h>
+#include <linux/of_address.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -1135,7 +1135,29 @@ static int mvebu_gpio_probe_raw(struct platform_device *pdev,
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



