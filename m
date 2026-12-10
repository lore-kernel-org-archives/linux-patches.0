Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916169;
	b=oiFNOrQ51qYXTwA5xO6OWVzpRg6FpCQ/fLGWDXBrHRIgqlK2/AYNoMszm3n7vXadt078
	 ZxxRG5Erfx1lGA95ofgcGDMQ1GnHscxOk2gnufd2hj/3HIYARXd1UdOzMMuGw5uSCVqHP
	 P5EGjo0vLtnckDIj4RKZCMBJoz5tXWGHTonVQH0xfbNGMtic5y/kOwO/y43S+P0eK2CC9
	 bm0IoA9nxqB4TDRRTdMmTsJc8FPNhaWdQlKJLRT6yXIdsprwTMVJ5m6iCakAUW3QwAQ7Q
	 5IhSgBqt4jY4qoAyIrPFXtXSxxe4RBhEwPViJgMtgtuFT5IvqH/9oUTeom8N01XtoCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3IpTBuStH/xIlx4uuWkTWKzMkFKoPoRaxJXoWUh62ug=;
	b=AdELPaiY7ZMyBzmeEJSklP9aTT5c2t6BDZkA7RPIC6TNKuHLouO4pCkAZDuB86jAybGm
	 MeYH3j6YZE0J6QkOk7queN6wAa+s524Ysxaeh4B/sR32kT/jchQtp5yxvhWSm4W2ZI2yC
	 1e3U77FQ2fHc7t2wjoJ/Ecfe8Gthv/Yla3hgsKYJ63Y+pP94iKrS9Q1d0j2pRCMmUABG7
	 JuczES4nsfHMmFAyevvt1wAnvD6FubJStr2mtz2//vYhIoZQs2pSQK8ffsBRsPGGxWu8i
	 PM6fdEea0xPQgK2pA66CsKpt9KUg0cCCHnARxqTZPiY/NWdqfavXJkZZIwW4iY4VAGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u5/79ZQE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9464A606A31D;
	Thu, 10 Dec 2026 15:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5/79ZQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2A1E1F00A07;
	Thu, 10 Dec 2026 15:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916169;
	bh=3IpTBuStH/xIlx4uuWkTWKzMkFKoPoRaxJXoWUh62ug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u5/79ZQEhCXiUdapHtr6eN+ltW35yYI9b+Jk+nVQ2HO0FuMuOhbd1Pf6RZG2iL3Ts
	 H6OORtTNAycpePahi7ewATb0u5a3MXT6Q0bxvVFq9TA3moSNJJAmoANCfNVkQ0BmEg
	 jsTBNTUf6FNUI4Qyjz6NeeUjzYWfclT4XpsRkANo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Walle <mwalle@kernel.org>,
	Long Zhao <longzhao@ambarella.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 285/502] gpio: regmap: free the irqchip if adding the irq domain fails
Date: Thu, 10 Dec 2026 14:37:13 +0100
Message-ID: <20261210134030.730526378@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Long Zhao <longzhao@ambarella.com>

[ Upstream commit 80415a6ff295b03dab98ef55598c72be66945d82 ]

gpio_regmap_register() creates a regmap irqchip and then calls
gpiochip_irqchip_add_domain(). If that call fails, the error path
only removes the gpiochip, so the irqchip and its domain leak.

Free the irqchip there when this function allocated it. An external
irq domain is not affected: irq_chip_data stays NULL and the caller
owns that domain.

Fixes: 553b75d4bfe9 ("gpio: regmap: Allow to allocate regmap-irq device")
Cc: Michael Walle <mwalle@kernel.org>
Signed-off-by: Long Zhao <longzhao@ambarella.com>
Reviewed-by: Michael Walle <mwalle@kernel.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261103-gpio-regmap-irqchip-leak-v1-1-d038a20840f7@ambarella.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Kept the existing err_free_bitmap label in place of upstream’s err_free_bitmap_output. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-regmap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index f0bcb2c2c6748..9c7121ae51404 100644
--- a/drivers/gpio/gpio-regmap.c
+++ b/drivers/gpio/gpio-regmap.c
@@ -327,6 +327,11 @@ struct gpio_regmap *gpio_regmap_register(const struct gpio_regmap_config *config
 
 err_remove_gpiochip:
 	gpiochip_remove(chip);
+
+#ifdef CONFIG_REGMAP_IRQ
+	if (gpio->irq_chip_data)
+		regmap_del_irq_chip(gpio->regmap_irq_line, gpio->irq_chip_data);
+#endif
 err_free_bitmap:
 	bitmap_free(gpio->fixed_direction_output);
 err_free_gpio:
-- 
2.53.0



