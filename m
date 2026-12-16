Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444501;
	b=ZxvkME435urRLSHlyL4flQGD1KcoVh90nollBEYAlG2zexsozX7vbvq6fuPRQmsuQIoa
	 eqnAFotC9JjBFWfgU1hiiqLjEeAWPlZVQUY0EqtxelNSSGzLGawv/HtUjX0YiicdgWCgk
	 TvXdfXlPLfksSZijUcXB8cUj/yGZ3Ml+uA1cA81fYdnkUyZ7CHcc2KXHjZs867PCx3n31
	 j8WzmZ/TUa4G7vUFbdSgSsQ9oTGYsCbsMLSkzGWrNnnec4uPT/IUmNfTdvioWH+lV8wsu
	 Roc70GAud6cvKvqWQQ36jebU9JTI62LF4W+fTnqK+IrG71+FjxPdZpm/1zl7Gzd7BjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=51PuVFKBkWUP1qPP2b/b2EE9tmzMYrkThpZHORy+tjc=;
	b=h7RYyJ9nMRbn+kMSlOauoJsyazhrkRkY/2MmxiuLKdvmVRtquuWOyNi0OQhTmWbgqmXC
	 o2lDfeD6IfPgrAgKregmT2CJPqRzUTf2QX9l6rXyKS7cEtmiSS9zE8sGKiRwYhAHMjuGG
	 gFqCshYU0f9BkdlWQjo5mSiUpz5IuUknYSp4uLbYJw1ng6/l3uxruChBjMqAifv2HRHiY
	 0LHlRe5Sx/WnX3UooNh6US0gWKtwc+UF/AMwjNQP/MXH73eTA4cA5YYtHTwCCHaA0Y9HB
	 EI4avPD/V9tb4hlBIzP499ROFwIb7iffvsV+efTE+FRMKPFHxqv3AQyccWxZzQhR5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zJkLvrOW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D60606A337;
	Wed, 16 Dec 2026 18:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zJkLvrOW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF43F1F0156A;
	Wed, 16 Dec 2026 18:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444501;
	bh=51PuVFKBkWUP1qPP2b/b2EE9tmzMYrkThpZHORy+tjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zJkLvrOWCskrQg1xU9KGKERk9Z1oaRYUOkWCwu64kpu0gCpO9lN4erufju7MPMFRN
	 3a2xo7vG0fmbc+bDd5oh/AwrBvpsFfZIsrG3XizZe8cw/eYRrSd5dHGdz3fH9kW8lB
	 UmS7bD8Wd7AuKLbqjC6OJAZLd3lzwfyW7REB8f3o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 132/540] gpio: mvebu: report the PWM lines own enable bit
Date: Wed, 16 Dec 2026 15:46:29 +0100
Message-ID: <20261216145249.853287289@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index dcce337eb4829..1ae5264cd7aee 100644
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



