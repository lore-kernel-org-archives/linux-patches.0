Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382150;
	b=2Y7e4rRsBDg3E2eoVFWkNM0lXAY2Mnr7J4e/shAwL0rS/ASJQg8vKW3YIBlCxhPSyymF
	 01CktSyABCoHBWmgPID49Guf+GwiyhhTi7P8G9CxhxWzyEVFjQBlQ5wkaVrOz/bnBc5FE
	 6unwaW8Y9kzpdllVrDOypxycVgxu2Uj8H8WXceyHK+UnwqsdFn5MwK67lOLaFicNlPBPI
	 m9OjhE3Bn35UqMbJ4w1QH4FwXS7r46QcWsXtsKIhBRr6BBPnQQyxf1EQmi9gFL+z7ikOO
	 klU2SxyBsd1Clq85Vgy6nBVBLQCr75mqaL7yFse0hPahCvNLw1Ity2r0/1/HlJGYu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382150;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VkbXlHnV/f8JTPDOepGnUPZcU2oQXEnYWzegiZsFC8c=;
	b=yun0CCfj4lnw2YIDPm2tIYHu1/O6FJZ60v5lzv2cPRV77/GrG1uBRJqqhf5qx67G588/
	 FDJme3SC/lCvze9OfeNCPZ/TBKGOnWWUhNceUK61UhhRwJrVkH6YixAxrw4NIIJvmldwI
	 VGG4cJAZZasCLUkyaumdJiRyTZc4879C3koKWSaiH8MdLqlN+d7+22ja2/sLGeSMpMbCq
	 lcIS0TjAsazYJAKLhovN4PZdHPQvDBM6+n370ByzINRTsqTwBg/+QMA9i0xuni+LCBavk
	 WY6kuikKnzgTnMoQMMBFTs0KNP0L6LOPWhi3K8KLHJL6WWNJs5WJP3wcjj8SUsGmqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eo7XGs8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD74606A33A;
	Fri,  4 Dec 2026 11:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eo7XGs8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 683961F00897;
	Fri,  4 Dec 2026 11:02:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382149;
	bh=VkbXlHnV/f8JTPDOepGnUPZcU2oQXEnYWzegiZsFC8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eo7XGs8ENUFJeuWpE2jrWbLOLj6zNvF0bqVadl7Q/FBNYXZcCcPX0TWqHp1YXm02+
	 EmQwMuicccXmwJZNs5/RfcWOXUGlTVfNrTsFrciIe38XLZoA2z0srOgqFhfX6yrKYY
	 XdGrjVjxF2ATULviThqzO6tqohLOY0pAZH8MIe2I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Sahaj Chaudhari <sahaj123.sc@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 331/703] gpio: davinci: use controller-specific MMIO for BINTEN
Date: Fri,  4 Dec 2026 19:03:50 +0900
Message-ID: <20261204100636.592666977@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Sahaj Chaudhari <sahaj123.sc@gmail.com>

[ Upstream commit a142f1c5de4b9c03910cc304a26fbbdef69ca422 ]

The file-global gpio_base can be overwritten when probes for multiple
DaVinci GPIO controllers overlap. The later IRQ setup can then write the
BINTEN register of a different controller.

Derive the BINTEN address from the current controller's mapped bank
instead of shared global state.

Fixes: 118150f22d6b ("gpio: davinci: move to platform device")
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sahaj Chaudhari <sahaj123.sc@gmail.com>
Link: https://patch.msgid.link/20261124121500.2cd5cbf30f89-2-sahaj123.sc@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-davinci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index 80b3b36cf703a..bf9bb081c595a 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -42,7 +42,6 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static void __iomem *gpio_base;
 static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
 
 struct davinci_gpio_irq_data {
@@ -151,6 +150,7 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpio, nbank, nirq, gpio_unbanked;
 	struct davinci_gpio_controller *chips;
 	struct device *dev = &pdev->dev;
+	void __iomem *gpio_base;
 
 	/*
 	 * The gpio banks conceptually expose a segmented bitmap,
@@ -570,7 +570,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	 * BINTEN -- per-bank interrupt enable. genirq would also let these
 	 * bits be set/cleared dynamically.
 	 */
-	writel_relaxed(binten, gpio_base + BINTEN);
+	writel_relaxed(binten, chips->regs[0] - offset_array[0] + BINTEN);
 
 	return 0;
 }
-- 
2.53.0



