Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914700;
	b=ykdMIiLC0e4zVp7kUWcectLVolfvuBY5dRrtOcoXYydx3Xv4T299s6fJ6LwKm0zfWa1M
	 GnNKbF5PjOIkcHYVSLmffPqiW89/1ZTQ6ZqhA8ahKUtHHXnW3LsNGwtKI5P9Qwzauee2f
	 LbHrOf5TgZp/CVsExeNfT6EqtHcEWbOFB7l5Srjtax1w8GSqtGzMTHRjk2/AwnZZNOpWd
	 XjqY2n5og3kGostHPiEXtcGQr299LZZ9IuHcln1VIm38SRzKoo9SuxpWR0VFb2dh2CMw+
	 Og98RTmdfD15gNKfSccJ/Odj/lQN8FfG6Uij7dKzNnHJDqLCbbWAjpXtEKFXAJptd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914700;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rCUpxGZVtfpf7mvf9oROXOGtiCX+FSWZzw075acCNwg=;
	b=wWsygVCPXcgtMhDJuSxtrQjZDNm8rIEWtQ52gK6KSYU1Pm0oZYRruPj7GOtsmeUyuNpK
	 w5qcue/rS9OlPZJW5cNw6dKj4FIOOYAzk0wIbxxoeuqahjFHoRtPVf9/eYIyFbxO33fHx
	 KQqys4KP7NHkDOTH/p5PHIgHFlCgA0rU+TswWPQkI3kQkpViXQEhcqDHvJwRkn9CT0RfN
	 bPYl9FsjvJlVlcvofqTUuW3fXMLzqInx+9K7bV1fUB3JG+Ub0dmwdwhqf6ZVFBP+T1cBT
	 KfQuo6iLNcJhq43CHyfgllSw0DpWCmSuDmWYW6A38C3rmAIaCtNxf9LW0SB+l+3qT5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XzYorbv3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12291606A329;
	Thu, 10 Dec 2026 14:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XzYorbv3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B65A1F00A11;
	Thu, 10 Dec 2026 14:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914699;
	bh=rCUpxGZVtfpf7mvf9oROXOGtiCX+FSWZzw075acCNwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XzYorbv3LEmU7PrnYaeqp0RSwVsE3uJ/guZVzWzTP/Gg8mfGsMgUGGd5brM7Z4ZhB
	 qYvTVbYCPfud3VJb/RCqWqrx1mk++FtX980P8YzL0fMdhN2B1EOvwa4jA19iZjy/tO
	 0WDd5gQwra8V1WuSYsVCpCbXYfyPK5wEcWpSak1w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Walle <mwalle@kernel.org>,
	Long Zhao <longzhao@ambarella.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 362/592] gpio: regmap: free the irqchip if adding the irq domain fails
Date: Thu, 10 Dec 2026 14:37:13 +0100
Message-ID: <20261210134041.539979395@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Placed the unchanged upstream block immediately before err_free_bitmap because there is only one bitmap cleanup label. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-regmap.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpio/gpio-regmap.c b/drivers/gpio/gpio-regmap.c
index 0eee7fca39df8..2801bcf91fb97 100644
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



