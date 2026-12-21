Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868554;
	b=wZShe6/WNxwLtIShIy7plXbxWIOwacpYIWDfWP471eNiEGFdQosc7fZ/yRdE6j8CgAxA
	 N6mOfmTaCW6+nUBRqAq/NpHlUrfTAC2uI/AX1OST9qaAJ7vZksEll2cIfxX8ZpB4lkESq
	 fis5PlF6gTYiwHKygu/KeGmvLIcV9RnomgNOGLASsbJuf+9ezEY4Kr+Mk30Zl3FE/p9OG
	 GUQcBsXbpkB7PrwTnb10Pl4ckRSN6PpkTqiTEFu9YHT5rOnWcBsIajHOkumYx7ti21Khx
	 DAlpsigtjzC7D3b2KL4B2bCYjUJj7VrCOkS3WRz5SfGdAInobWDkSMGaasnEq/VN5zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wQbb3gDZeHatARt1RGuahYrncF5M5iai/QQEmXIIpZ8=;
	b=hbZEO+bffoqBiZGe0WGN3WqufyemY31U48APmiQpO393KhMB5Kdwr3/8HRlU9kKew0+K
	 XUQvHCS+JaP34flwFzoIdiaBOA16mc8gFHsqpHdDQRoIVLvTqQvUUNGsYcezZcXVdKD/N
	 hbGP1S7lSHSYOylIRjHkJP+XWxRwNX5sskPOqQ9Kdn6/KDRS9ZO2W1GHWOl6m52QLvto1
	 3oh/FKsmuWP2qadtEyLUdhoxBNQhs8fTL9f3etD7UAM/KDkoNUQO++ZEZigPuYRNIBUod
	 afJ3WRWAws/2EFZW+Na3ej7liPSQL0YUrQN6/vGaSuUbWSxYUWLkxNJ2BTRivdp5reA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2e3fCWg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F03606A31A;
	Mon, 21 Dec 2026 15:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2e3fCWg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 707791F000D9;
	Mon, 21 Dec 2026 15:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868553;
	bh=wQbb3gDZeHatARt1RGuahYrncF5M5iai/QQEmXIIpZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2e3fCWg8z3aMgaJp5/DdgxFlh2vKbCY/CODomZXKAVcd1STndCnH2nA0eWcNVHv2M
	 Uyzt5/zLUY3qwTCgqMSaOIGQZ0e8IKG88OXvCdIhdajgh4R7PhJn1ANYXb/dlJgKkV
	 iAMoDmNbDs2GFV7KVgYDmLmFeQoV4Y8vzrYGb2kE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 044/359] gpiolib: dont let -ENOTSUPP from GPIO drivers leak to user-space
Date: Mon, 21 Dec 2026 16:49:04 +0100
Message-ID: <20261221155107.038404308@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 3dd6e974f19ac5b5503fb990daca848e2d9320af upstream.

Several GPIO drivers return the kernel-internal -ENOTSUPP from their
direction and value callbacks. GPIO core passes it through unchanged and
it ends up being returned to user-space via the character device or
sysfs.

Convert -ENOTSUPP to -EOPNOTSUPP in the gpiochip_*() callback wrappers.

Cc: stable@vger.kernel.org
Fixes: af0a33e26c1f ("GPIO: Add driver for 74xx-ICs with MMIO access")
Fixes: 1736f75d35e4 ("gpio: aspeed: Add banks Y, Z, AA, AB and AC")
Fixes: 380639c7cc78 ("gpio: add generic single-register fixed-direction GPIO driver")
Fixes: 856ed97af5cf ("drivers: gpio: Add support for GPIOs over Moxtet bus")
Fixes: 57e30e00bd5b ("gpio: tps65219: add GPIO support for TPS65219 PMIC")
Fixes: 6219132cad6c ("gpio: pcie-idio-24: Use -ENOTSUPP consistently")
Fixes: 8d1e84ab0176 ("gpio: regmap: Use -ENOTSUPP consistently")
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib.c |   24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -426,6 +426,15 @@ bool gpiod_is_equal(const struct gpio_de
 }
 EXPORT_SYMBOL_GPL(gpiod_is_equal);
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+static int gpiochip_sanitize_errno(int ret)
+{
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+}
+
 static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 {
 	int ret;
@@ -437,7 +446,7 @@ static int gpiochip_get_direction(struct
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -3002,7 +3011,7 @@ static int gpiochip_direction_input(stru
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -3019,7 +3028,7 @@ static int gpiochip_direction_output(str
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -3110,7 +3119,7 @@ static int gpiochip_set(struct gpio_chip
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3461,6 +3470,9 @@ static int gpiochip_get(struct gpio_chip
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3523,7 +3535,7 @@ static int gpio_chip_get_multiple(struct
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3894,7 +3906,7 @@ static int gpiochip_set_multiple(struct
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */


