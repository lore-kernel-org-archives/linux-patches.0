Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386595;
	b=NjlYqbWEAg/qLDawaS9oSpLwOLxy9nCni1sF5x6jwJsNCjS7LUNjZ9OFlJya0YvqgnLZ
	 UP3thSdUOfQ/gK0e4kmv81cPv0llWc2cY6lXV7XGHlo5ND3JEvxYQcfflMlXI/w8NdwYO
	 7WNRMqC+NHKzt0ft07wFXQk2I+mE66aq2+DvlQ99WBKLY6teuV8De2fZ+cilHRtVeepVZ
	 zJa9MPikiE1lFE/ziE55NxoqYb1NJscR1y+5ch9mTtUa+ntIhABtcR3pvNVGu+QGe8+U2
	 41QdRYsCaYH2qDweNcexUOeCHffrgIfhdjPO2nKzgVCuFtA2S2r12YAq7lcPjblUPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386595;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4LlAlA9F/9Y+rRj76uF//j9TRPuuXjFv8lj14CJnoxc=;
	b=XbLM9OdxKVFcttRdnOI6L9NZzPrSltgMUSMi7FPtPlmxBMtL8DOQnjIqptvHigKp9noC
	 v230wHM06nmardVVmb4SaYTASiWchJHWvYy3SwG0EJFiYkvSsZsgQjto508y6slOGu1wl
	 77yJAK3oLSb90pQCrGSNjRCsBGGthjV+OiR2dlAj+76YVxwoT7r8oZw4YiQp2aiJTMHPl
	 MCUlQTuTVxrurQIfQrv6jxydl5xPtZ8AZfV/VKotcEPaDSs5BZZVbu+5c8pp+9g1fS2pM
	 bq6dFhNGZUv5Y4cuYxUGCVUQq5Z8iJwjmBUXIExC4Qk6mV+tnnDgEfU+qHvIShs/+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="rC/oY7H/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6666606A32C;
	Fri,  4 Dec 2026 12:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rC/oY7H/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03D61F000CE;
	Fri,  4 Dec 2026 12:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386595;
	bh=4LlAlA9F/9Y+rRj76uF//j9TRPuuXjFv8lj14CJnoxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rC/oY7H/ZSg8iv8irPe8aySXL+KQxJWWGF/3dzyxXllCn5ltxXJZpRZpmwJfdjplV
	 jYQYbm7gkOyutnqo3vaS6nW0e6yGYf8QKgD2d/4iKzE12OHgRTfbQrNV/csUxDagsi
	 Tc4WvdZIWBjJI9a1j+K1gfAQfICx/J260o37wF6E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Sahaj Chaudhari <sahaj123.sc@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0980/1167] gpio: davinci: use controller-specific MMIO for BINTEN
Date: Fri,  4 Dec 2026 19:06:47 +0900
Message-ID: <20261204100727.726032397@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index da535b0b8fb0a..49c92e18b98dc 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -44,7 +44,6 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static void __iomem *gpio_base;
 static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
 
 struct davinci_gpio_irq_data {
@@ -195,6 +194,7 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 	struct davinci_gpio_controller *chips;
 	struct davinci_gpio_platform_data *pdata;
 	struct device *dev = &pdev->dev;
+	void __iomem *gpio_base;
 
 	pdata = davinci_gpio_get_pdata(pdev);
 	if (!pdata) {
@@ -619,7 +619,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	 * BINTEN -- per-bank interrupt enable. genirq would also let these
 	 * bits be set/cleared dynamically.
 	 */
-	writel_relaxed(binten, gpio_base + BINTEN);
+	writel_relaxed(binten, chips->regs[0] - offset_array[0] + BINTEN);
 
 	return 0;
 }
-- 
2.53.0



