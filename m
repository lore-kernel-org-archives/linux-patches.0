Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380536;
	b=PWtFA/+zHE9Bzf+dtFjsTJarEXorQpzuSCJR6JbcOB2N6ZuQKxyyJD1or1x0phRRXkXL
	 cZ6mY3WqiNIsGF5g5kcX3zZ+3mZfhwbLlCVg0E6QuMMYgeVEdKU/JibnZmncbPJDW0AtE
	 eVkXqEiM34lt1auNsh4twVrm5d4nwhf7VvfHL9BrERjiBBvfYMsyjv6OnmCqtMPHJsdq3
	 DKZEbc187MS6BnRJbUbDh5MIdgQq/9+wOt2Qb3i18wlHinMu1JlNVLfM7ZOT9ovFHWhb8
	 vAFk/rVbe/z2jnOteV8hPEoqf+BL3hVxlCcyRkIQZA+W3ylz8xJ+21qlXs3Wdu4rujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x4JnMtuOpmcJeRUicEmOmErdfT6FLRb49GjooRN2fPo=;
	b=KdqP8m/hPCIkf+uGKX63ez16t2Pr+x9rk1rUu20AjFRKFRBfU/aVMdq0A/j+ARAH6vrE
	 N9F2XmC/9L671trfTFiegcbHi2EuGZpFr8ICXaqRXNGTDzhCXGtv4wXLbbKcoIAUmZ5wG
	 glVX4OqNes2eg0lRLh3VWtLCXofapFsXbW/SSZ+QqBjShL+Q6Z2+tMieRRpJDVFbFjo7t
	 7s0GrhUl6TrvUT8erZsjwKAu+Rh87/sptX2tUaIY2OoXJChM1XCFN+TwXJp2FHBfKmrt+
	 adGahr7WTAt67c3fHuePsR49qoqGFuxx3Gr5bp9kcAptQ+wvzUb1JiMd6PtDbRpPGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHHaWJwU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493BD606A687;
	Fri,  4 Dec 2026 10:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gHHaWJwU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2941F000C2;
	Fri,  4 Dec 2026 10:35:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380536;
	bh=x4JnMtuOpmcJeRUicEmOmErdfT6FLRb49GjooRN2fPo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gHHaWJwUMJvvq9muRqQmqNVYBrhjubOKAHK6ilG7zdM1N8iM/1U+kMg4g9LyzvTBG
	 ywMNWTonVF0uIrH9u6e8tt/+4JCeR+KxvnjVcOuF1g1GlLltbGWekhuYcgYATczenp
	 OAruZhuWBiq8PC2rAN2Wis8gB+IlBHXDTu5delRE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Sahaj Chaudhari <sahaj123.sc@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 317/742] gpio: davinci: use controller-specific MMIO for BINTEN
Date: Fri,  4 Dec 2026 19:03:01 +0900
Message-ID: <20261204100643.449192371@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index fc2b9bef7efc8..b482af43e998a 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -43,7 +43,6 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static void __iomem *gpio_base;
 static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
 
 struct davinci_gpio_irq_data {
@@ -168,6 +167,7 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 	unsigned int ngpio, nbank, nirq, gpio_unbanked;
 	struct davinci_gpio_controller *chips;
 	struct device *dev = &pdev->dev;
+	void __iomem *gpio_base;
 
 	/*
 	 * The gpio banks conceptually expose a segmented bitmap,
@@ -588,7 +588,7 @@ static int davinci_gpio_irq_setup(struct platform_device *pdev)
 	 * BINTEN -- per-bank interrupt enable. genirq would also let these
 	 * bits be set/cleared dynamically.
 	 */
-	writel_relaxed(binten, gpio_base + BINTEN);
+	writel_relaxed(binten, chips->regs[0] - offset_array[0] + BINTEN);
 
 	return 0;
 }
-- 
2.53.0



