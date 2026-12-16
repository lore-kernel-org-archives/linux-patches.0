Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433273;
	b=TY3gSeQFQDEW983BRYfYdR0v8PFU1J561yqWAYHfWLYVyUqYmikQIlmUJ+SZ+iMm237N
	 2GEkvVokeL0iS83SbrF5ZhD3wZzZaaBXAvqxSk35cu6lZ5lmRbOXkegDfNzUGai6DO4HS
	 nqgasmMrfJlA7rVoCAN210wFNgXT/cAlDm12DM9seO1kjdNt/YJdu9zMCV1VJoUsRnL33
	 +PAfIzwUHk7oFB3Rkm/Ui55ma7KrirobRGZYP61UfWewv4jJZuhNFApJ7npOk/UfZ3JqZ
	 /bmdz+8iVtYbENMufRMsIS69ZQVrA5ZuBUyTNHmPFV4Vux2/Ia+PujTPJpvuWpRl+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QV7H+UHGb9PC/EgJjwu2v1zYX+76a6DMXDYL7/qDo5k=;
	b=u8+4Ii1WqQqB4WqTPo5WwQ4+GiYBy2qjCNQA1OkHNIJAQvKSN2G8NGCmH7+oBdvokQhn
	 QcqKHqfjmpDd3rzMEqj+9RUCQIlClooD6VTkhSlMozSymLtbKHibPp8xto4Ral6k/oeYS
	 5ojd+kKjQgts2w0xQdtgT3JhOr10pBT0ZG3Ptsihd5YnfhabOODm+MOIvuycQO1JVSQaF
	 pdj69pq9PtKTWiramADqDzlqLT6f2hi6ARQnv3r9pQWUS4SjBh30zJaGeD1NqBbXz4h7W
	 cZzF8fFMKXzdyfx90ModBeuu9r7PACRq89fgts/9Bs+CiaK3xgw3UiHuTuuVDLAHpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DptfaaWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E64606A31D;
	Wed, 16 Dec 2026 15:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DptfaaWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196BE1F00936;
	Wed, 16 Dec 2026 15:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433273;
	bh=QV7H+UHGb9PC/EgJjwu2v1zYX+76a6DMXDYL7/qDo5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DptfaaWPeM9dApy79Nap/QXnT0OLYs5qKqz9OguJQawI9UdEgxEb4IlhmMwtZ9RI0
	 Sq86wUEUS+iyhGf3MLVbM6EIFXGGyzOgwX4d8Kor7fjhgSXpgPn5jDUwiivhMrlum4
	 IM7KTHwgJW5nrqJMeHePDOBeFoVuXMxOi6ZOe9Y8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0145/1124] gpio: mvebu: dont request the PWM GPIO under a spinlock
Date: Wed, 16 Dec 2026 15:38:06 +0100
Message-ID: <20261216145346.216345462@linuxfoundation.org>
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

[ Upstream commit 5576f17a4cca87864ec975492e442e1636b7d743 ]

mvebu_pwm_request() calls gpiochip_request_own_desc() with mvpwm->lock
held and interrupts disabled, and mvebu_pwm_free() does the same with
gpiochip_free_own_desc().  Both can sleep: requesting the line goes
through gpiochip_generic_request() and sets the direction through
pinctrl, which takes the pinctrl mutex.

The PWM core already calls .request and .free with pwm_lock held, so
the spinlock adds nothing there.  Drop it from both callbacks.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261206092341.951083-5-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 36 ++++++++++++++----------------------
 1 file changed, 14 insertions(+), 22 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 973ac34e7ea8a..0f2181582eb65 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -662,39 +662,31 @@ static int mvebu_pwm_request(struct pwm_chip *chip, struct pwm_device *pwm)
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
 	struct mvebu_gpio_chip *mvchip = mvpwm->mvchip;
 	struct gpio_desc *desc;
-	unsigned long flags;
-	int ret = 0;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
+	/*
+	 * The PWM core calls .request and .free with pwm_lock held, which
+	 * serialises them; gpiochip_request_own_desc() may sleep, so it must
+	 * not run under mvpwm->lock.
+	 */
+	if (mvpwm->gpiod)
+		return -EBUSY;
 
-	if (mvpwm->gpiod) {
-		ret = -EBUSY;
-	} else {
-		desc = gpiochip_request_own_desc(&mvchip->chip,
-						 pwm->hwpwm, "mvebu-pwm",
-						 GPIO_ACTIVE_HIGH,
-						 GPIOD_OUT_LOW);
-		if (IS_ERR(desc)) {
-			ret = PTR_ERR(desc);
-			goto out;
-		}
+	desc = gpiochip_request_own_desc(&mvchip->chip, pwm->hwpwm, "mvebu-pwm",
+					 GPIO_ACTIVE_HIGH, GPIOD_OUT_LOW);
+	if (IS_ERR(desc))
+		return PTR_ERR(desc);
 
-		mvpwm->gpiod = desc;
-	}
-out:
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
-	return ret;
+	mvpwm->gpiod = desc;
+
+	return 0;
 }
 
 static void mvebu_pwm_free(struct pwm_chip *chip, struct pwm_device *pwm)
 {
 	struct mvebu_pwm *mvpwm = to_mvebu_pwm(chip);
-	unsigned long flags;
 
-	spin_lock_irqsave(&mvpwm->lock, flags);
 	gpiochip_free_own_desc(mvpwm->gpiod);
 	mvpwm->gpiod = NULL;
-	spin_unlock_irqrestore(&mvpwm->lock, flags);
 }
 
 static int mvebu_pwm_get_state(struct pwm_chip *chip,
-- 
2.53.0



