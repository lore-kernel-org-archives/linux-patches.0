Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440747;
	b=yQdxuyvhxlCgVVDWbACREIQYw0rRmlcL0c1V1+phwFOolHvOl1zD9JGJYbPQTwQ0kl+c
	 zjbf8jQ+dwPos3TX/i6ToQn+EpzNFaGJ/LhEWCw7MR3BGGV8f4g+9ISKlq4pYBVa5iub3
	 2iWL3vWdOKeDe38kDH+x8VAusHzm6vD9HN526hYo4KIjdoOuTzR5/VPIRV30XAQ/xtd0m
	 LNartkTgH6AkBG7dWbJ6QIoc0QrBGyF40hC5oOqMBlt3hCQpZfillHeRWR/Bb6d3hq/SW
	 +E9rIBLNEFOOfg3Ag7Sh5paXNRctuw/8rj3ZoacMN6kaw4gSYO/04OozP4CfA9dEEKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440747;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VtqUrl9eYZo2DIgvl32eX8w+KRujE3r3vdslnNpFyxs=;
	b=ZtN07ueIDocdY+77aIzggJ05Aw3VhoZY4lKqhptb1TwXtEb8VJ/Vwh/6jZ5L7MN4jhR8
	 jWRXro9qUz41hpcjgNewakdk1DevtSENTIG3zdWfdDM+ogE57EWM1xVc9xrgvi0iG9kGx
	 81qjX/8TCTgU89/2O9R4Z2s4Ko+MBld9WQQROZm8HGOd5pmwmyYsi0CmaLa4sN4xg5CAi
	 wpGfu3DJYuGf8+sDvJi545AsupMHhlcTECqVvISmzQgRDHw55xcrFbiPDsVUUO6n1xPHu
	 Q3UPK7FEiat04O6XaNHRwitWt/vuUs47UCpCk30wSfIEiJ8A60PjBkhnd7ZtT9eossA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uVbKiUR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C588606A320;
	Wed, 16 Dec 2026 17:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uVbKiUR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469271F01562;
	Wed, 16 Dec 2026 17:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440746;
	bh=VtqUrl9eYZo2DIgvl32eX8w+KRujE3r3vdslnNpFyxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uVbKiUR++XEgq1CpluKI1c2n0cD6WJDqrS3L3qLKrGoU5y85jm8WPJxZ9BKgp10Vb
	 dz1JotO1uVpHs1fzGMbRVvbp7I/8LqNlHu/18nnkTkFkTaOq2WZpgBU0hiQUyzRmyv
	 Lhtk9lkD/Zr4lYPq+uCnaboDMWTQu8DZpeifJE+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 177/747] gpio: mvebu: report the PWM lines own enable bit
Date: Wed, 16 Dec 2026 15:44:07 +0100
Message-ID: <20261216145310.461929126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 7808026a0a3e5236f216e1cf41e665484632cf48 ]

mvebu_pwm_get_state() reads GPIO_BLINK_EN and reports the PWM as
enabled if any bit in it is set.  The register has one bit per line,
so any blink bit on another line of the bank, for example one left set
by the boot loader, makes a disabled PWM read back as enabled.  The PWM
core uses get_state() to read the initial state of the PWM, so a
consumer then starts from the wrong state.

Check only the bit for this PWM's line.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261206092341.951083-6-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 28de6687b3ac1..f25dcdbfde53d 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -697,10 +697,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 	state->period = DIV_ROUND_UP_ULL(val * NSEC_PER_SEC, mvpwm->clk_rate);
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
-	if (u)
-		state->enabled = true;
-	else
-		state->enabled = false;
+	state->enabled = !!(u & BIT(pwm->hwpwm));
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.53.0



