Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443618;
	b=KqCFJRuqzT0wvYrSDY3E5PrBD00OeVuRtmqF6lziATUuabA7m37QK7PFSK1X4p5ZKc+g
	 k24zD0osCG5DAdqO6vvJS1Pra0+5UXNxiJWSfY8RcwXfTUsoOQiCXFsEotI6d/1YwI4tR
	 4H/L5qpx3fnL03dPhLmtH5N/LxiGHUUVRN6E7oX2YeDXFitZQ0BAjH+RlN5bSMgInU66d
	 Fb6gm6/P+2J6r+2M0X5l8iCfcR4QhwB2IYh+eA4fLDMzf0OOZNALg5yAI+EpRwiVfjSK/
	 sehRxLL/pS1+IyzOxYUa1KYt2FyehkhOJxDkHPDdWDngUS5awQpkUUZiUEA1EWx5s7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DAVtzi0bp10zuDixEDHsrlHNoDLcTZv97ya5IrYjoaE=;
	b=y4gTen/GP0Xxvj5UaBJd8NRjRYSzIN9Qf5i2svjrix7798kLIju8+2EI0zZdiEBrWK8r
	 JKkg/9y5SA4x6I1iOiYXgR58RQTtE6pPmw98xTKBIgWRXypAPiLQg22GwJ/KoHwhvdRfk
	 9KTrNh1MZgL2Y9Dhqa4uI19ezMW1o5jx2ysAgEnu/BIW6FC41GG1CHvQVTebua0vHG7+8
	 vF2qwb+kVnbJl0prOTTekpqeWz89BIbieedisdXcF6oIiov6QvCnA7JVWS024whmsMkia
	 qOHoYCPI27ZvHsndY+YZ1pPEy4cvAYC3jGjeB57Lzy+F1WA9U0ByEchJrEUczL6HxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBSCM59i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93A4606A320;
	Wed, 16 Dec 2026 17:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FBSCM59i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EAE1F00936;
	Wed, 16 Dec 2026 17:53:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443618;
	bh=DAVtzi0bp10zuDixEDHsrlHNoDLcTZv97ya5IrYjoaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBSCM59ieLODFDekV/nRpslfUOyGoVrObt8Ut0GM1M6ZzljQZKC5tvu/rt1mtNHZD
	 1NTI4UMansXearf2YB1cPm76i55LENxXEQBdVzo8s3quzOah7rXrQ91mMSnbZp2tHq
	 7lXxwY+sLB27d/8Y530j0Ys10l2yNIn8hWXoei0Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Andy Shevchenko <andy@kernel.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 402/631] gpiolib: make gpiochip_get_desc() public
Date: Wed, 16 Dec 2026 15:49:38 +0100
Message-ID: <20261216145304.712266009@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>

[ Upstream commit fe4fa2e4f7d0722c179fffa25911ea35cafadce2 ]

It makes sense for a GPIO driver to want to get its own descriptor
without requesting it. After all, the driver knows that it'll still be
valid. Let's move this helper to linux/gpio/driver.h.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Andy Shevchenko <andy@kernel.org>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
Stable-dep-of: 539b7b053a24 ("gpio: avoid undersized array bitmap in get fastpath")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.h      | 2 --
 include/linux/gpio/driver.h | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 9bbde38238d33..6c21324546adf 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -112,8 +112,6 @@ struct gpio_array {
 	unsigned long		invert_mask[];
 };
 
-struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
-
 #define for_each_gpio_desc(gc, desc)					\
 	for (unsigned int __i = 0;					\
 	     __i < gc->ngpio && (desc = gpiochip_get_desc(gc, __i));	\
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index ee5455e3e1876..2bd02d3860580 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -765,6 +765,8 @@ struct gpio_desc *gpiochip_request_own_desc(struct gpio_chip *gc,
 					    enum gpiod_flags dflags);
 void gpiochip_free_own_desc(struct gpio_desc *desc);
 
+struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
+
 #ifdef CONFIG_GPIOLIB
 
 /* lock/unlock as IRQ */
-- 
2.53.0



