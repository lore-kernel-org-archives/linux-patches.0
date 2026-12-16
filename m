Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443538;
	b=sK2B46YB8LG8r0d1rlBbKTB2A5D28UZXwtLQVm65kYlXHQ2aWTx41AwKCYb76fSWvPR4
	 Eh15jUbTtGJ0y9R8s2Gs3mOURH6HiM+AEpq8pjFULahMl5lUwj0oxU2ot93iq8A6jOWWc
	 SXHACskiZksA02/cPb+ovqs7uCgyjqhZw4+iVXFG4ngSXa1N+GgTrA7neWib4C1syjIPl
	 11JG32SK6HJ5ItS2TS0O7jyEGVGWyzz6KHvh8PFyoaDZX2OVIZNc+jW3x79+OOxLrFgf7
	 zQRcqeXapHaSz7iqZcxfd2Oy5QZdyYNKSEBDmpzsFIVhN4YLz5+nfJ5WSdJC+6Ktx9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3nx6T1Q6pmd/w/A0N0EoJOA8eDdlk72GNA9EW82WLds=;
	b=irlTedEBjPgFVgMsd9j4n/xhkAbvbfrEoSqaitGlLsWJ1nMUuIMgh7CcY9KPBhXvkwgj
	 rKA7zJZC3fkBpR3fbLh7+/nXDM7xQ0DzDW9lCuUU/ifU4qgvGyy7i2RxMQGXg53N4Ls7D
	 jORwyam8koXFEaTigFlKIF6IwN65+kxjeCSXbYwIUib5CYigl5zqpgE5pkYa3779sR5eN
	 3gMqxMPI8WvPVThOA3Gdpxlse1PpdMWj3W9iGFn7LrP9/bk4zeEioBIPl9MJd3AZpxZ8U
	 HC1vSAwy2RMPq88/9sDbgvOQSgFL8YClSm9YvJfPMu2QNaWBURqZSUzYvZcD23UziZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W8ViNRS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E07606A324;
	Wed, 16 Dec 2026 17:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W8ViNRS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D001F01569;
	Wed, 16 Dec 2026 17:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443537;
	bh=3nx6T1Q6pmd/w/A0N0EoJOA8eDdlk72GNA9EW82WLds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W8ViNRS8qEVt7Qn7wu64LzI4Ts4XnpAOL9ywHDJ8eNXaRbO/NOB2DBZoqeeIZIbJ8
	 ZtCVouBhuTUQvxxUxH3FXnvR7rIX6AAu4wFdrF4/lIc3fP3NqK+gXEmjhEGF/XH18d
	 Bl9ts1OEyC5iGOsvQeZ+N4aKZDMFkOxUX7BWatBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Peter Rosin <peda@axentia.se>,
	Linus Walleij <linus.walleij@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 404/631] gpiolib: provide gpiod_to_gpio_device()
Date: Wed, 16 Dec 2026 15:49:40 +0100
Message-ID: <20261216145304.765894241@linuxfoundation.org>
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

[ Upstream commit 370232d096e3fe188e4596f77bc6560636bd40c1 ]

Accessing struct gpio_chip backing a GPIO device is only allowed for the
actual providers of that chip.

Similarly to how we introduced gpio_device_find() in order to replace
the abused gpiochip_find(), let's introduce a counterpart to
gpiod_to_chip() that returns a reference to the GPIO device owning the
descriptor. This is done in order to later remove gpiod_to_chip()
entirely.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Peter Rosin <peda@axentia.se>
Acked-by: Linus Walleij <linus.walleij@linaro.org>
Stable-dep-of: 539b7b053a24 ("gpio: avoid undersized array bitmap in get fastpath")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c      | 21 +++++++++++++++++++++
 include/linux/gpio/driver.h |  1 +
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index c536b9bf451f6..45fd05cf24d5d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -198,6 +198,27 @@ struct gpio_chip *gpiod_to_chip(const struct gpio_desc *desc)
 }
 EXPORT_SYMBOL_GPL(gpiod_to_chip);
 
+/**
+ * gpiod_to_gpio_device() - Return the GPIO device to which this descriptor
+ *                          belongs.
+ * @desc: Descriptor for which to return the GPIO device.
+ *
+ * This *DOES NOT* increase the reference count of the GPIO device as it's
+ * expected that the descriptor is requested and the users already holds a
+ * reference to the device.
+ *
+ * Returns:
+ * Address of the GPIO device owning this descriptor.
+ */
+struct gpio_device *gpiod_to_gpio_device(struct gpio_desc *desc)
+{
+	if (!desc)
+		return NULL;
+
+	return desc->gdev;
+}
+EXPORT_SYMBOL_GPL(gpiod_to_gpio_device);
+
 /**
  * gpio_device_get_chip() - Get the gpio_chip implementation of this GPIO device
  * @gdev: GPIO device
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 11b073cab78f3..5e5a94b8143f4 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -777,6 +777,7 @@ void gpiochip_unlock_as_irq(struct gpio_chip *gc, unsigned int offset);
 
 
 struct gpio_chip *gpiod_to_chip(const struct gpio_desc *desc);
+struct gpio_device *gpiod_to_gpio_device(struct gpio_desc *desc);
 
 #else /* CONFIG_GPIOLIB */
 
-- 
2.53.0



