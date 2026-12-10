Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910856;
	b=xl+RePyVaA0XIvZUba/E/NKtqU5HHpVfcJ1k1x1kTyMh3MlGWw02qOvPulYktinigmTD
	 ct4Zy5DkNXv2NyxsE//76hE65GNG7bIsaquBOHg9aAravyunnLMEn1Jl60q968RwMV5LG
	 U2T81MiztBaJoBAPUrW1iw5+oebB/TDia1WUv3EL794cHhER8SvzxTCq0OF9uSS6ZcT86
	 neCRMp/5PODvnEM0Sb4WOWfRtYuRYE4h/Eb+1VYttzxcsKVmCKC7VcDBEQ+u+SVliygYE
	 lcHf1QNGoOH0NJjUEUbfVePmaxAH7vePCRkQRLtyjdKjLbdyaTZC/9MINPCe0LOssZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=emGVLDLXbd5zLbQWMFm5QG74tXMXHWzi/QgEEfZNvBs=;
	b=Ru7IGoVhErwzNYx2xX1eYpku3F/GymdRV8Vw5hyC9WYS9FMtFL+sqRe4gTn0+8EBJZgI
	 gl/lxnhGkf7wxN1VAUKbowHGzpcyNq9ypBCaR7/UJBacXINbjXqgJE1u9kDqzD3bbZkxO
	 uPRARoBvdQTIY9o45SFDz/xJLY+XGM4+ZrTzBdkleDGgCrMUvY8cPkPYIQynw65jU0dlq
	 9G53oVi4+Kdr5v1mchSx1btjeRuiZNRj0uFY2uw9q9fz1ifPTxxGdxrbE1RtnAwd96iMj
	 P+DpvvT2OY1NOuD0Q/RsQpSjh71UMpfkSHN5wKXTxQtd533qfUblBJ35ozu0z3eaPBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3QZqkSU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47A7606A329;
	Thu, 10 Dec 2026 13:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c3QZqkSU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227091F0092B;
	Thu, 10 Dec 2026 13:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910856;
	bh=emGVLDLXbd5zLbQWMFm5QG74tXMXHWzi/QgEEfZNvBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c3QZqkSU39C/E7gdkdE3CFU0fkMVeFdKHdSxzD4IAZatWG9H4m2fAN7zg9j9QnRSI
	 Us02FR1NzkkGH3wmseDgBnSWo6djtYO6TJ4vpCuDoL973kC0N16O/B9eORq+Q9uZ8h
	 pD4nOjcJV98dEkxqhNJbjJv63tCDziEGmxDUHSQc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 261/509] gpio: xlp: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:36:48 +0100
Message-ID: <20261210134030.287490371@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 00d1323b10c6d34d7b47fd9a9da8026c6f43214c ]

The XLP driver registers its GPIO chip without removing it on unbind.
The GPIO chip and its IRQ parent array are both managed allocations.

Use managed GPIO registration so the chip is removed before its
backing storage is freed.

Fixes: ff7188000679 ("gpio: xlp: GPIO controller for Netlogic XLP SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-3-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-xlp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-xlp.c b/drivers/gpio/gpio-xlp.c
index aede6324387f4..9921869ef015a 100644
--- a/drivers/gpio/gpio-xlp.c
+++ b/drivers/gpio/gpio-xlp.c
@@ -293,7 +293,7 @@ static int xlp_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 	girq->handler = handle_level_irq;
 
-	err = gpiochip_add_data(gc, priv);
+	err = devm_gpiochip_add_data(&pdev->dev, gc, priv);
 	if (err < 0)
 		return err;
 
-- 
2.53.0



