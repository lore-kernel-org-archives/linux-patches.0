Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869551;
	b=W7WGQUbmHGnIQ9XQKvMSHobUsf88hdqPEOLH4a2bbf0NpayHusvkfBjb4Yh4GwTSleRl
	 1rgEbohtN+y9Lkntf4tKAlFUpTtLWSLc513JSLmXZOezro6srlytwlZAwYslHsWbd+IZA
	 1e31GTzrKMt7YRViA0gHMLk3Ojp/yMEPv0Ic8UNCFI6PnH7z+5DtqBSYnrfRiv14b7FBu
	 zc3YtEgq6dhrrmojiULjImX+92V8ZHsYt23jQPXqLRzTbXsxobag613sfcD1N8FqiTb5o
	 0KKei0VQxg69k0UlhMbxuk7xzmtajFOwHzrecrBMgVDapyhILinIYZgAsZBBJGXRYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5fQ5A1AqFUtp9YyHwFL530a/aN3RzRPIeyLLwiclnPM=;
	b=VobFlFMLUerJWuN0XBYLP4kcCmOk/cq92qq3BWsRpKVHm0x7GPa2gbJ6nGI2i0drisHt
	 XWlCidsBe/d39PZDW8vz5gWyIbT517RHnsJXNrhFWHX7vJC/ZWDxReYiyqDjf1Ghl8C40
	 8PIYST3V3iAXs5ktfJUOe7kGLKnUO7TvH7Qh5/fNH8KlW/YNFtU35M3r94OBWRG4nakmA
	 BE9WMYT+a1gwvHcwPI/9KZgC6/TBB0F1DbPNf1jZ0UuovDWxtZZCevwf9qK372ioCH4d7
	 vM/HSIAcWQADpUBV0CQzOCKBivHCg/MuBCSGQUONwHrUyJbQQ1BYnzj4Pkr3/oGr5BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SDurDndS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A46606A333;
	Mon, 21 Dec 2026 16:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SDurDndS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6000A1F000D9;
	Mon, 21 Dec 2026 16:12:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869550;
	bh=5fQ5A1AqFUtp9YyHwFL530a/aN3RzRPIeyLLwiclnPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SDurDndSN+Lww7r6eNWrVihOMQ+FaE2C3B+Zaesqlrdy7ofxd5e9m02S2tBkflua9
	 6EuVUwgGMdfdQ8mFY/25Fdq9Rs1E3mDx+oI3CchHRewRNutpFuwWLTS9Q8BiI+yQG+
	 OopwfXJedbvVwbIUD1RJyMQFpmJgAErD6/AAGalk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 035/336] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Mon, 21 Dec 2026 16:49:36 +0100
Message-ID: <20261221155104.137468704@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 90c87ac3faf17ce336bc6cde1da63409877113a3 upstream.

gpiod_set_array_value_complex() passes the caller's value_bitmap
directly to gpiochip_set_multiple() whenever array_size <=
array_info->size.  When the GPIO chip spans more unsigned long words
than value_bitmap (BITS_TO_LONGS(gdev->ngpio) >
BITS_TO_LONGS(array_size)), drivers operating across gc->ngpio bits
read past the end of value_bitmap.

Extract the fastpath validation into a shared
gpio_array_fastpath_valid() helper that checks all five conditions,
including BITS_TO_LONGS(array_info->gdev->ngpio) <=
BITS_TO_LONGS(array_size), and use it in both
gpiod_get_array_value_complex() and gpiod_set_array_value_complex().

Fixes: b17566a6b08b ("gpiolib: Implement fast processing path in get/set array")
Closes: https://sashiko.dev/#/bug/linux-9966f9bb-49bb-49d3-b955-762062db0725
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-6-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib.c |   46 +++++++++++++++++++++++++++++-----------------
 1 file changed, 29 insertions(+), 17 deletions(-)

--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -3385,6 +3385,33 @@ static bool gpio_device_chip_cmp(struct
 	return gc == srcu_dereference(gdev->chip, &gdev->srcu);
 }
 
+/*
+ * Validate array_info against desc_array and its size.
+ * It should immediately follow desc_array if both
+ * have been obtained from the same gpiod_get_array() call.
+ */
+static bool gpio_array_fastpath_valid(unsigned int array_size,
+				      struct gpio_desc **desc_array,
+				      struct gpio_array *array_info)
+{
+	if (!array_info)
+		return false;
+
+	if (array_info->desc != desc_array)
+		return false;
+
+	if (array_size > array_info->size)
+		return false;
+
+	if ((void *)array_info != desc_array + array_info->size)
+		return false;
+
+	if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
+		return false;
+
+	return true;
+}
+
 int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 				  unsigned int array_size,
 				  struct gpio_desc **desc_array,
@@ -3394,15 +3421,7 @@ int gpiod_get_array_value_complex(bool r
 	struct gpio_chip *gc;
 	int ret, i = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
@@ -3734,14 +3753,7 @@ int gpiod_set_array_value_complex(bool r
 	struct gpio_chip *gc;
 	int i = 0, ret = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 


