Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433276;
	b=y2aVdyzMWe2MFy95mUFknJ7aZ3dRaLA4CJMr9JNsXyf4iNo/27+P5ctCUEp5Aw4USguQ
	 w8Mien9eg7aTREBqJvRbw4A4R5OK3L5h9mTxzjbXBpaq7PR509Q6bghiXb/KCX2u8KgM7
	 ltkVsXV2QCEe1YZi6y9dvTsiGzWKHSTnpCekslCqWbtnmMwXV3BHYDIMUnv9/BK43JT8b
	 ixxbW1t/mgk/6WUmAz4yRsfHmH4HxEfa9wOD/xHjlXg/8SkwCym4jFdNSzuUHfPzsgjbR
	 h4mThzBDMM74vl1EZendaryRkPhZPuT0p1UoxHWWejvI762/RKzCR84speoYW9ljojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U8KSlBs/wTP1VFvdZe24bf0mLdm9gztQs25BrOeGl90=;
	b=RrchSKRSNmMzyuhRFCJCplosrAMx5JrJyNFiR4ypQ8w+MxHnKYE8WKlGwaUAzpccg3Yo
	 G0LMF7LFKhT1cg6r9pZrMXo7ZTa0Tn+oxULeqvlR/vzzpN3WZKvf9UI1gnY/zqteEiHhF
	 Q4kVdx1AzWC9zat7cSnS00/VPLVh4KC5Mm01wJRWof6MIsSfzNoymCTZ2/sfv9dF1iydu
	 x3lE+ysH2EJMdedSSndR1LimdGzHpxQKFaTWGiHTwW5fFnW+i/Pwvn08BALffmIP9162M
	 y3cH40UZxuuhsTNXTJjtl3ra8pIW2M37StzxiK4S/Oo6wFT9WKXaYJUF29+oeTHxqqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PV687HdE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2DE606A31D;
	Wed, 16 Dec 2026 15:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PV687HdE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAC6B1F00936;
	Wed, 16 Dec 2026 15:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433276;
	bh=U8KSlBs/wTP1VFvdZe24bf0mLdm9gztQs25BrOeGl90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PV687HdE6QUSbfYEW9wVT0aUrhslFkAslyg6Opgx0aRKga/QbID5hYMKyD9GXaYS7
	 uzzMdTV7YXTGf3uW72AIQysisamv4/GG6BHuEoLRngvJIEk9YpNsgKEVdCX6JwEKL8
	 040QMCxaB4oStLds1/YcLrbhCTzkpkpBQ6C3vrFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0146/1124] gpio: mvebu: report the PWM lines own enable bit
Date: Wed, 16 Dec 2026 15:38:07 +0100
Message-ID: <20261216145346.240703208@linuxfoundation.org>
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
index 0f2181582eb65..94345bf7f3965 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -720,10 +720,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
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



