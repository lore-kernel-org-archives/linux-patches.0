Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869937;
	b=04zd9hHbq2aWPb2zTmvJ41GS3z1r0+zYdzvkA1mpu/Nxac+IsrF4CvdpTmcQa3BSmw89
	 5r6k+5M2hxlHxSLmdLJaAAf9cS82tJ076AtDrDIoLC6lYlikxW1tHQV2Ao8orXUN7wJyb
	 JVTcj5nlOG0c1pa7h1xtepdnF8rVxQQylKkf3ygkIgdsNaSpAUGcrlkaHPq0Agrhm7YDk
	 kd/z3X8Ej1+O3GlhJW6/l5u0SSywPoPHj+IMKUqr/Py9EwMUrBsssLNHHvcTVMKDgTdpb
	 bg30TBIenrHdVXHbySgxktKsxBHkZqttPmqBr/tSU3cCxweMAQIW+Q2DeBjDiRqCMaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stGPAe4MYTd0fZQEVb65wxSEum2WwLmX5WK/6l5sgIU=;
	b=4EO+6xFoueVEfzWDYB3cM65gIqPRzKNou2w/Fh5qjXryVuI2ywU8TaJB7OSsIS9URAjm
	 PBYK5fGNoUmfbg5JP4PrwTVnmsVI7umBgKOiTVeTgpnSaOFUf26oJ0EXdSba2MuTJeDaj
	 WWX/9rlIZfpJh1nB38eQbiF8ts8FuqCpOfTZRAkYD00BsDQV6hl7dIUG6sbKXVWbNmCx4
	 8JRYbV8hLmemuEiooJ1X8U/YJdNVG0Y+qipS2P5EDmPSjgHLo89XDt6KXv21hi+F/1tNp
	 ORX5sDnTvO3ZN48AXpO/xdEnu3b9SchERlNuwZaGw+5nMURU5meRoLa2TZq7QWsKcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kV9mradf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B73606A334;
	Mon, 21 Dec 2026 16:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kV9mradf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2EDC1F000DB;
	Mon, 21 Dec 2026 16:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869937;
	bh=stGPAe4MYTd0fZQEVb65wxSEum2WwLmX5WK/6l5sgIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kV9mradfYGxdeBXPn6Yh1XGPEhSSGuzgKjcMRVxFz8fZvacEaVQqgXHczN2qgeebG
	 cz3yeO/IYY8jEulpKJrYXTQp4HfGPpiWE5kq/BTHeTGuStFeVFBsD0Gt4VsPyKBnLY
	 vPPYRzCdUir0JvevrggjKLGp+z1pQwY75LemHVmI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 237/336] gpio: mvebu: report the PWM polarity in .get_state()
Date: Mon, 21 Dec 2026 16:52:58 +0100
Message-ID: <20261221155108.883289371@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index e566dc642973a..0ec754707ab84 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -693,6 +693,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
 	state->enabled = !!(u & BIT(pwm->hwpwm));
+	state->polarity = PWM_POLARITY_NORMAL;
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
-- 
2.53.0



