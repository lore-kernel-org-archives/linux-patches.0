Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383663;
	b=OJ86nRv+Ec5zYuxAVIQzq5Usw7uN5Sw8r0R4bUK8ZAyceQKkvAQK36hN9TJrLfulVaEC
	 XtKGifq2R6CX5WWAsUG2DdRDE+rjaBzTYmL0DBcWGgLJDboxJNo2U1c5ao6EKvH6zelOH
	 ZyqSwzTBWZaJq059rBtQzaomBB9r5+tLkTv3fgQFI/NvjrWW4BoR99iswowpnNmLZ8KsA
	 nwuJmQG1UKmQMBrLi+xm3TYuNxqhLNp9Po5EJn6YM49RW7BxdAqaHSHePFfxbUdSXd+EQ
	 kwHfTUkEcEL2QmRMWxeVLOlf8xZTQDi7JECIETOAeZja20ILMUY+50kr8Y4Yvw2+p/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBKbDbhQvwU4dNBLoJiNkVHY/Kj1mPTDp4HRTMDrIuo=;
	b=omjTgDdKwLdDO8Gjmar+DCjAbGzbRdv210I9X48O+TXFnf9244C5fF9mE6dhM8gqLRT7
	 0pOebZVnJBOXtRb4tehTpPSK9diqH3wvl2ZM32EQ73tjFRw+xHElb0TgcRW0NAosawxy4
	 P+gw0ZseYtVp2swTrpi856e/AzP6rhT8qViYmDXdImEr9O/hx6osloohuZ28aJNl6atu6
	 hEEMt9JsNM5BA/3tA5GucvjuFdXPOXjjopSLidOZ7lGv3oVNGTKIniDrvU+LhNDdlI+qE
	 9Uj7R87ncmLkSF2gbSYW2tJu03Ul7US2CB+/18rgJSR1gdVrydMWLqrEbG9bSBISrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zChuXh0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6160E606A322;
	Fri,  4 Dec 2026 11:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zChuXh0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9345F1F000C2;
	Fri,  4 Dec 2026 11:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383663;
	bh=iBKbDbhQvwU4dNBLoJiNkVHY/Kj1mPTDp4HRTMDrIuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zChuXh0bk3lAPTVFYpwCf2odV8+BCtLFXzOD2IAfEdLxE0CwrMpVZzZcYLauXEmW6
	 lafFleCLWTVvIzP+KhucZKI1hF8O8DqktboFP4wAU6wfWiMcvGYg7IK3IvG9Tdqv6s
	 qoSO8KTzBPoGCg0ka02uvR7oH222WNGwaYcStxG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Sahaj Chaudhari <sahaj123.sc@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 317/555] gpio: davinci: use controller-specific MMIO for BINTEN
Date: Fri,  4 Dec 2026 19:06:00 +0900
Message-ID: <20261204100621.631324393@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 1a09e394f41ba..5137b6fcc6403 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -42,7 +42,6 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static void __iomem *gpio_base;
 static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
 
 struct davinci_gpio_irq_data {
@@ -158,6 +157,7 @@ static int davinci_gpio_probe(struct platform_device *pdev)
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



