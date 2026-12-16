Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443507;
	b=Hj5erMVP0qQTq/fH4kW2u4+2kdQ2rcVhYnJsh1pB1x8xfwDvyO8/6eZqe1BbO2RGqqKV
	 baebOJl+5cYtJgnyKXDtU50xiAKJe2GGr8dI5QXMviwFYv27zdA9JXUq/cLI02ye1QK+C
	 sJYpYEvun1U6wCasLkjYXKzMjVRL7TtmdweoyUW26Yd7KvN5gBChgjJBHZWZ7A8ErjF9M
	 jEKa/56IuIKmJGCPibSwPqlfVLN9AGhD6N1SVVFUFc4knVNMUPH6vBlnzDiE4B2Umz8Bf
	 uUlxLQdm2lKi+hIgeVERRvc4+l/XPnGGwtLJNZaa4hZ7qCaNTgXQ09ZRtGonnCfmGfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iVijH77Er4l4RJXdKc76++x0wAmKixfKSSpc351ZSxE=;
	b=RvXzn88N2SzOi9Z82ahYRgvQRUEm3hDlDsOSnELbcbMQ8wYVHGLzWkC/F36XCxsRHxqP
	 4CIQ99ogNf2zxppseXeLrUPavptvZyz0XOgsdBsjxaK5fq2dGOPXptekcFzSUIbzsmYxn
	 4Q7bZNWHraijrin6ObsTCZP+7mWaHiWkyZs+OXwoVVBT3GJrJEM2mlykSHN05WJIaJRRW
	 6awhgpw5qIbk4JpKgkPNIAqrslNNkPzNoiB2RoJYevkVW1TVliyUjkoPxMHbkoQQyYwUU
	 4OXtLVUsuKxoHem/80dHgmOos4h4H+m//inxp3V2RJQjbsrzTGhzxv1WN+v++GJS9RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rJkVMqT6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F07E606A6B5;
	Wed, 16 Dec 2026 17:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rJkVMqT6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B67A41F0156F;
	Wed, 16 Dec 2026 17:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443507;
	bh=iVijH77Er4l4RJXdKc76++x0wAmKixfKSSpc351ZSxE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rJkVMqT6eEqWESMmj7Ffmhhvme3PsovzaGI+Ll0yvqXmk6rHncRfLoMPiucukkYh0
	 R83wIEqdJkLoeF5d+uVla2GBS0rhzqvA2/gfeqb7EieWbtb8iJjJ7kNI/I6+j53mBD
	 /HwdRbSaM4Y3zgvPYvy5/5r6Cx5zTQzPxH135EeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Linus Walleij <linus.walleij@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 403/631] gpiolib: reluctantly provide gpio_device_get_chip()
Date: Wed, 16 Dec 2026 15:49:39 +0100
Message-ID: <20261216145304.739660712@linuxfoundation.org>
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

[ Upstream commit 9b418780844c677669ab474f6f29940ef545c954 ]

The process of converting all unauthorized users of struct gpio_chip to
using dedicated struct gpio_device function will be long so in the
meantime we must provide a way of retrieving the pointer to struct
gpio_chip from a GPIO device.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Linus Walleij <linus.walleij@linaro.org>
Stable-dep-of: 539b7b053a24 ("gpio: avoid undersized array bitmap in get fastpath")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c      | 21 +++++++++++++++++++++
 include/linux/gpio/driver.h |  2 ++
 2 files changed, 23 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 6e4a305f25163..c536b9bf451f6 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -198,6 +198,27 @@ struct gpio_chip *gpiod_to_chip(const struct gpio_desc *desc)
 }
 EXPORT_SYMBOL_GPL(gpiod_to_chip);
 
+/**
+ * gpio_device_get_chip() - Get the gpio_chip implementation of this GPIO device
+ * @gdev: GPIO device
+ *
+ * Returns:
+ * Address of the GPIO chip backing this device.
+ *
+ * Until we can get rid of all non-driver users of struct gpio_chip, we must
+ * provide a way of retrieving the pointer to it from struct gpio_device. This
+ * is *NOT* safe as the GPIO API is considered to be hot-unpluggable and the
+ * chip can dissapear at any moment (unlike reference-counted struct
+ * gpio_device).
+ *
+ * Use at your own risk.
+ */
+struct gpio_chip *gpio_device_get_chip(struct gpio_device *gdev)
+{
+	return gdev->chip;
+}
+EXPORT_SYMBOL_GPL(gpio_device_get_chip);
+
 /* dynamic allocation of GPIOs, e.g. on a hotplugged device */
 static int gpiochip_find_base(int ngpio)
 {
diff --git a/include/linux/gpio/driver.h b/include/linux/gpio/driver.h
index 2bd02d3860580..11b073cab78f3 100644
--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -767,6 +767,8 @@ void gpiochip_free_own_desc(struct gpio_desc *desc);
 
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 
+struct gpio_chip *gpio_device_get_chip(struct gpio_device *gdev);
+
 #ifdef CONFIG_GPIOLIB
 
 /* lock/unlock as IRQ */
-- 
2.53.0



