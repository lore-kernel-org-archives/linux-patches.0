Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869134;
	b=rybCJkWFhc6isokoiGSwSaMb0FgNwld8/hrpz8f3WlutqAhY6T3JvhElf+ikuLPKPwbi
	 d/Gp0Gt3XwPf2OdzfFHJ2Oce/Q2Q1KryXh576Z0IoBmKN2fa0hCfZXjpSKU6NuDanZ7v4
	 CXLgRc37cHyXHqjmTGrEzG8uXqZ3EM74eUFsT1ETdOajyleWET95NsT0Rsv9PN0+AUB9x
	 DLopvBf4VQyY4F+5D5nm6ud53EPPaKvmm8VLlULsFVNR1B6+GyK9dw02IgjYZb4wFKJqg
	 nydIvKaFSWyPd7W9phbaDRJH2SeaLsBFDD5+MD4J/LLXpEB432i9lXvyn9R5Ne+NpxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+IvxO4BMYdBqpZcbrd1D9YKuNP1V7NDlyFjEFqaWEFw=;
	b=VErWbzX0Oe+EP4P5bMFsp8Ku6eyb9/SKx7CI26lTvn4EBjSAen2zvwbcd4pwlPDdyi3t
	 x5+DnvUgMLY2wkkSCepR7gGqYSId7i4A/FridoHzUqh4xbCKxdQOt5E3/47ksOvfCoiSz
	 uUqun92uNgMpDa2Ntwi61JNVbP+w5QZxHlHG7zDDKG0+/G/EMtKR7y5qpz5xj92J5atDg
	 dnS1K5Rqs3qC9qXylOmvXz6vc9cYMBV/g6wsuZlZSdO4JRs5IWnW79/bmdMHnYw9DZUGB
	 l2JDY2xOOapSaHSsSzQR4bv3A+UocDj2YDC9u4YaP169xdBqjya1GmoPlxvx2DRcuKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuffPUvY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14088606A31A;
	Mon, 21 Dec 2026 16:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AuffPUvY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760781F000D9;
	Mon, 21 Dec 2026 16:05:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869133;
	bh=+IvxO4BMYdBqpZcbrd1D9YKuNP1V7NDlyFjEFqaWEFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AuffPUvYwm1I7QzLY6w2tNXfBE49rg8XM13SrkR9Z2GOoC4//KlPKmi2B2qdWuxUj
	 aiPQufOIyDOnPaI3UWdeoaYW5adwz1AC8opvzLUCX8vC9tP1sdSLr7hWdaNvuU/nWM
	 O51ZjE6lRvqjlxmlbtBpvlsGG2aL2FKThlvXcqgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 276/359] gpio: mvebu: report the PWM polarity in .get_state()
Date: Mon, 21 Dec 2026 16:52:56 +0100
Message-ID: <20261221155112.459449170@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

[ Upstream commit 50b8fab33b709eb6f1221c807223840d0818ac06 ]

mvebu_pwm_get_state() fills in the period, duty cycle and enable state
but never sets state->polarity, so callers that do not clear the state
first read whatever their stack held. The "actual configuration" line
in /sys/kernel/debug/pwm is one of them and shows the PWMs with inverse
polarity, while the hardware only generates normal polarity output and
mvebu_pwm_apply() rejects anything else.

Report PWM_POLARITY_NORMAL.

Fixes: 757642f9a584 ("gpio: mvebu: Add limited PWM support")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211061743.887745-2-rosenp@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 94345bf7f3965..f034bd54b7737 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -721,6 +721,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
 	state->enabled = !!(u & BIT(pwm->hwpwm));
+	state->polarity = PWM_POLARITY_NORMAL;
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.53.0



