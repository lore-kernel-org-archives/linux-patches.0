Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869553;
	b=ZU+U16FWRiuEY+1WDasX+kgxsbIocYxL0psK2XUxbDFloP3aXJhU4+xfp32eS6kHOc61
	 pqv5GkawADTR4DNLkm1Vp1spPslrbutUY4tAxC9sGLAKBt9cX85W7TIPEBAdcXO2NekLX
	 T8Ix2WiRhfj4z7n9mF3WY0MIgnoblr7NzCDynQDbcfSMgVewUrmAXgs9xqSECoSROzf+l
	 uoSt1iWKF/azargoohX10b/jsO6whlnXXj5PPRrcRyOXQdJOW4raZO3F7HYi4pSM3NYIJ
	 ReqiyhdHQfQpYcAlxFBl1K+F02mM6hyHEM4Bw2Tju+dMOAkBflYovAllVXcstnITS+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vNKukbjifJakd78ZQT6zPtGLdyUQv4PODq2hCeATjUg=;
	b=OHBZHpbs/EIcGDhvm0KvVqIpdmtCFU/g6ETLSfiv6RmdoSOlZgGcu8xEl+ohcXbXYibQ
	 8GGJK5FlIpw0XvdMclaYyiaSlXVqWBL2Gio9mqfjC73l3J+WdcS7MA0JVFvIDXRHKoXtv
	 VTxfGd5lzxGinGj91DWiazRyO9fHXh/RInLlcDcorxFFTDh0xOXvNYVybI+VT9mzRKnja
	 6yYvd/JdcZX8A2FCA5AZgyBZKdYD8ORaxPAbfXFuoiSpyeX8P5Le4vajyDY7ZzBvhVhJq
	 yURx/iLj3eEE6AI5GmJOfN4N2RtuQUaDOzTEp5xedAgslmQjrfbxS0N7TxUFsKNZBGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jf3VIJN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72407606A334;
	Mon, 21 Dec 2026 16:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jf3VIJN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44FB1F000D9;
	Mon, 21 Dec 2026 16:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869553;
	bh=vNKukbjifJakd78ZQT6zPtGLdyUQv4PODq2hCeATjUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jf3VIJN3Jk14u5EBwDlDD5NMkkN/qakNTNenGKEpD+uUoupn2ZKycWkIiv2daSzok
	 Ld5dxJAMdJj+aTqTaYWQ3qMg7OhRmmTOV6SHW/oa02asQfebMl1B6LrWE+4Gc18S+o
	 2eqEh6NA+M0iu2VEgcFMf/Y2yU6jAzp9YFsVWjcU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 036/336] gpiolib: dont let -ENOTSUPP from GPIO drivers leak to user-space
Date: Mon, 21 Dec 2026 16:49:37 +0100
Message-ID: <20261221155104.161772553@linuxfoundation.org>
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
@@ -405,6 +405,15 @@ bool gpiod_is_equal(const struct gpio_de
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
@@ -416,7 +425,7 @@ static int gpiochip_get_direction(struct
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -2832,7 +2841,7 @@ static int gpiochip_direction_input(stru
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -2849,7 +2858,7 @@ static int gpiochip_direction_output(str
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -2940,7 +2949,7 @@ static int gpiochip_set(struct gpio_chip
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3291,6 +3300,9 @@ static int gpiochip_get(struct gpio_chip
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3360,7 +3372,7 @@ static int gpio_chip_get_multiple(struct
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3731,7 +3743,7 @@ static int gpiochip_set_multiple(struct
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */


