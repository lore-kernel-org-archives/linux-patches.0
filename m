Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442718;
	b=AU7ZWl8G3hoR19lFAnfxI0H2VG1Uv8ougSwS4BZ+78VMntmpvZgJzXw1LUkrrv4RZ9x9
	 tz+teK782zHTUkxOhQEJFJ/4sLC9CQUZ9rO7NKURh70pfl1rkyo2+YVsmwP8a5UsEzxW0
	 2VS4W9/x3VVrU7BVg7IljaKMRRJBre9Fpy7rBkkzx8lnZzVxYx8zeTeJCfmLdEddrGYO8
	 J5akP+hN6Jq7eoglJTWy5asoXBnUjg+i4fwIJNusFHbFtPlZWz0k5hzg9DV/Wuy4rXpP5
	 f2bMH8xhPpDieqXnVW7nVpiaodIzpb9pqo5Q9Ql5uZ6sg6yw6ahnOlJCVXlEvQx+VKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAy3hs8snolbjwn4YmNHVQxjtYzA4rd6QKJz3txFyAI=;
	b=hdhNlI0KnI/FUKkYiR2KtRIzN4eK8mkrWaU+ha9NZysisGgEZq0AZPIAckh6BshaWXPq
	 eGbf3Jar4ehJXnNu2dCArecOi8hkW0CRkfPuq/YK0yJgT8L4EdHMctsNi6LgCQLuACnYW
	 YPysja7JvVG5DI5JO/N3Xv5fUn4vsThWkgwu3iUxjLxuxHhzUJ5Dsc9tuBTncnKdTyB6d
	 zIYYoOcgY5vz0MzhDhaFukYSIE27FBici0/4pMwMaJedA73NBRR5n05ELHFjPWWh20UnE
	 XllPNgfX+1V7yJutn4x3iMwv+6TXTQdSIQUl+d6caU/EeLvgobEFefA7rej/FhRPJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+tBLgcQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF75606A320;
	Wed, 16 Dec 2026 17:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+tBLgcQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A7E1F00936;
	Wed, 16 Dec 2026 17:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442718;
	bh=pAy3hs8snolbjwn4YmNHVQxjtYzA4rd6QKJz3txFyAI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0+tBLgcQXJ/6cLD18Um6Q3xmLrl9BnEQvH7ZeMHI9iG+p03lEzvRIZbu6fn0oCs1B
	 xRZs6E/9mxUh9eaW5ptcaAGWtmrFTwoRZxbseYJpxc9L0XtXd9q5libk2PFsvCWSv2
	 r1/es53+tiVsDR4+KSf4AT3MhtyFqtyKuiHyQTcg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 136/631] gpio: mvebu: report the PWM lines own enable bit
Date: Wed, 16 Dec 2026 15:45:12 +0100
Message-ID: <20261216145257.746781981@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 9c7284306d367..8dbecc3e72696 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -698,10 +698,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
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



