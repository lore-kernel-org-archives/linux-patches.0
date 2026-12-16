Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445297;
	b=gVSQvbQhHfNMyhHw2Wrw2ijLnkGfqem9Y8P/vPXbXF3NdDzRNzlVO9tclDFFleqK26lz
	 2AbU/Q4X/0oc3ri4iVEv5n0UrcCe8yWNWX6JIwVqlpExVHae1Xjk1DqIcyGp1FKwkQF8i
	 rApyMA4iTT18sEbvKkqSP3NqfqPWS1Uy5yke9DE80i7a5c6aMV5kYesFU3cT+Qck7bHNd
	 ovqXwIstv1iynQzLui813zlLRIJaH3/HmHBhMTHpZVBz3AmKalHIvgaHaW64VcjBc1YCl
	 KuyuGTcPX1R1x7Dm8IwbEvenPFt5FuwLmz22vPgU6d7x23y+6QhOP0CDDeF/ZABVokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IYqCS318mIvWyzXbveM8Qb+8+tmOLCgOeM6pFoK43LI=;
	b=E2N+lzP2pxUV0YBiiqynv+wvOEpBjwAO0Ofucl/yq8Hw7fsOshTtEeylO+x2pKLLZkA9
	 nwwivzJ2X4r2OoiRgEom4clj7zRkkEXWZJSiDI0HQwQnwYsdkBK1o6G1MmT7dowoIeJJL
	 0CgmKgvWFAW7ByBTWxiHl9iE9pVIX8+OlJ6WJgLyA8TKvanHtpGt5ybFtETVleq3wvtHG
	 G54WTvbThHZQVoz3F++4RqsDef8eciFBgbuzNOgJUrliWuaeq75KYhC6b9j1RM8MDmTac
	 zoNWSugrnPB6S9y9lZGeOte00TrkiLmp76L6nYt58l4HtZC8GJZRJnQEmvn5CD/hC0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="MIWA/OrG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 124BB606A324;
	Wed, 16 Dec 2026 18:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MIWA/OrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64CBD1F00936;
	Wed, 16 Dec 2026 18:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445296;
	bh=IYqCS318mIvWyzXbveM8Qb+8+tmOLCgOeM6pFoK43LI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MIWA/OrGvbdYPa1XkA8GNOB/r2ub16Bu9WkBbPUbQR9hbVqRiXy7pKJ2E0qcGJf6m
	 22EKJK3Gs47AdlANofTlC6rVQ5D5/M9LvtFizQESNQkNexdtTPgtbboZs9D8HcvItC
	 0PQEwFBP3qQFtng1UWrYuhaF5dNautotwDxDg8mM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 362/540] gpio: sifive: Unregister the GPIO chip on unbind
Date: Wed, 16 Dec 2026 15:50:19 +0100
Message-ID: <20261216145256.316376342@linuxfoundation.org>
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
[ sashal: Changed the devm_gpiochip_add_data() argument from &chip->gen_gc.gc to &chip->gc. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-sifive.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-sifive.c b/drivers/gpio/gpio-sifive.c
index 7e0d72250cfab..7c5f051ac5fda 100644
--- a/drivers/gpio/gpio-sifive.c
+++ b/drivers/gpio/gpio-sifive.c
@@ -261,7 +261,7 @@ static int sifive_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 
 	platform_set_drvdata(pdev, chip);
-	return gpiochip_add_data(&chip->gc, chip);
+	return devm_gpiochip_add_data(dev, &chip->gc, chip);
 }
 
 static const struct of_device_id sifive_gpio_match[] = {
-- 
2.53.0



