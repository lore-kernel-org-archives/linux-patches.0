Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910854;
	b=jhHuygBz1Y9caD7LXzLK0mP7DlizTHxzv/sd2I80C7mSMkjcsp+PfZF4KJj1xhtQ9QIQ
	 RdOmI6Kdf4Kj3iUha9HWIzwNl/rWNsc103nnzejHAHM+3DqotKpKokijg33Jjy6LXfaGy
	 jwIlggYhSP17XiefmHvNUylPUSVOOPaMQXenerZgbC+KwLcKpsE/T2zgyO3DrvxWoJAKa
	 vKmtAX4imECyOGf0tbvQyInekYoG2ZuD6SKM/ZFYARVGa7ZXS18/mWIzX6qOq45xPzZBw
	 8WeqopZuVOnpxFpxjaSNY74fQpwFah+MkRyKUIyBwOqp15xbi/Hjxaz/01nDCP0oZvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910854;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqgig1nfUgM2HiMM5hOPFAvUAMGlxHBEDDG/59txtXI=;
	b=RYweJgtWHXhqp3yWFfPYlD4GRIUvjpamuk5suVlK7xVmIi6j7uGehjNSSuzEq01WwLxm
	 P+XGrB1pvt/BhQs4N9yForYgyEitPdJKh1EFVfEEddcTz3xFbBUEE6aGYHQE+MRKG7Rsm
	 ANjd8pB5S47rxm2Cd8uSg7bVyfMW6cC3WrnKr/+UHd/bAt0IhfFZkpgpLo7/v7uQdwoNs
	 ulxNXPTyl6Xe+gp/BrH8WhsUQ4oPiEjiFqikCEeTW0EKm7rTHkLo069KhUZ5YnO2yJgEr
	 OMU8vjLNR1Xy98MpAS23xm1Y8xNi7qKgZyv7gPbKPVr5w8I5XkWW80AAWREsjCiyGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zdY/247p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37957606A31D;
	Thu, 10 Dec 2026 13:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdY/247p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4826A1F00936;
	Thu, 10 Dec 2026 13:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910853;
	bh=sqgig1nfUgM2HiMM5hOPFAvUAMGlxHBEDDG/59txtXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdY/247p2dPqmHaTofzdOGhTHxPqU32ZJ8RUqj8B0ZeH4FT/gCHS742oUuAQad8XT
	 dVksvng5XG9yuKfF6S0v7atlQWjGNq/NN7csXWr1TSpTOIZqnfwPcnxj3r2/ffvXWY
	 H0qmo2xjUB6Q2AvtAG87uolKGuO407PHhjMCcAqs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 260/509] gpio: sifive: Unregister the GPIO chip on unbind
Date: Thu, 10 Dec 2026 14:36:47 +0100
Message-ID: <20261210134030.262485561@linuxfoundation.org>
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

[ Upstream commit 842e752b40bfd8c5becab4edef14e87194abc88b ]

The SiFive driver registers a GPIO chip embedded in managed storage.
The chip remains registered when the driver unbinds and that storage
is released.

Use devm_gpiochip_add_data() to unregister the chip on unbind.

Fixes: 96868dce644d ("gpio/sifive: Add GPIO driver for SiFive SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-2-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-sifive.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-sifive.c b/drivers/gpio/gpio-sifive.c
index e9a992cd4b9cd..731930abb4d6c 100644
--- a/drivers/gpio/gpio-sifive.c
+++ b/drivers/gpio/gpio-sifive.c
@@ -252,7 +252,7 @@ static int sifive_gpio_probe(struct platform_device *pdev)
 	girq->handler = handle_bad_irq;
 	girq->default_type = IRQ_TYPE_NONE;
 
-	return gpiochip_add_data(&chip->gen_gc.gc, chip);
+	return devm_gpiochip_add_data(dev, &chip->gen_gc.gc, chip);
 }
 
 static const struct of_device_id sifive_gpio_match[] = {
-- 
2.53.0



