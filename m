Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437901;
	b=dFr9wxdiMDXfSgkjXET7p4MtpRf4IUyhqdOo2ALS8/+h04WT3JFNkdi4ivAO2MzHsNu6
	 lAE900gXDzK2Ql362igb/2HoffD6Kvzbv15DORLWvJ5QXWApiJVPKNIBvZaHVjkPSmL+z
	 JxnPsBQCOQ0oSldTa79P29bKiQ1zLQ6ZzYDZ3djuj6u6efC6ix37f2YL2ZgQxFldQseLE
	 GSHKBG5CK/YKP+yDLZGLhnnhhKgxpiO/Sm6Qg/dEDMVvWYnI83BU97RtKLnt77mQ+/h9n
	 gFf0km37HDsNrS3B8xDNoSxVlH7jgDnu/QQby7WtwWYRJbNjlaS/tACBhPvmzHh3wPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+C2uvAVRLxRu+pTaLKRZgsRS+T4Z98aEu8+ujh3JQFk=;
	b=HrRN9wV1vQOKFrWj4W06OhjpDbcvpE68q+hU7XTNfugSyemHKbM04CPjy0ZCAhL95vFC
	 wh0VTY2c2tqtApLoYOGdDJsIECuq4lKX+76Oz4Mu05yxpND2CRIudLPzGC3LOEhGgswwr
	 shZjeBkXS/NFV75nHih5NQlcfoIhk5Uan8Wk5ehxZ6myJiIkvh0eg+HaU2JJvesf29jz4
	 EHbOINEDjoQW0eQ8mQqFvpIounb1MOZU7B3tzveGAoSSkro/kG9mBpaZ22yeUqXqqiHHk
	 bZ3f/3v4s/52UD4DXegAz92ppKxi3c2jNnWLtm8KjHCLM/e/V2OmlnFameTgulP9ntg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1nJyXIHl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F2F606A324;
	Wed, 16 Dec 2026 16:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1nJyXIHl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95CDD1F01579;
	Wed, 16 Dec 2026 16:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437901;
	bh=+C2uvAVRLxRu+pTaLKRZgsRS+T4Z98aEu8+ujh3JQFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1nJyXIHlmBafgEoTuNU4Q0sAtcG7MK+mBcFteQkMTaSw6ZGN6qHBZRkUEg0DCbR6B
	 wddk1kyDgGKkVrNfV2JJzIRaHyWYfBjyFSIDi8nbfTOUvLD3+coy3MRL1/VV/iOWKw
	 /iH4xApeUfC2A1DXV+scY/bYroytUl8mfXXEvU/E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 152/986] gpio: mvebu: report the PWM lines own enable bit
Date: Wed, 16 Dec 2026 15:40:11 +0100
Message-ID: <20261216145333.208498039@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index bffe00193a18c..e566dc642973a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -692,10 +692,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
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



