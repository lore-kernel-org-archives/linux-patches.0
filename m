Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868551;
	b=nY/98XPt3thcyTDnswz/NkxJoYLIbZ2Xv/jxsoMImnMvKUQuezv27LjXzboUOStZYHTn
	 HPLsiFfjo6nXXKTUN+p7BylA+3jcaDlcs7ESGF+xV+bcGPTggVY6keIi8zkW6SUDevR2z
	 Dt7T5f4j0cdHpFjHS+QZ90Hcu+s2KPrceecjqfqB1aRAq7BkLWpYF3r+D+vNkQX1lRiZH
	 Rus6v74RSl0x3xJspspPb3GZOqvGEy616MyREZFzgduHpuE0kS3xtzkKZN7hKi7ypKdYF
	 LtVixI0nQRpLUmdLkkfWYtOwWo31z8iuVCBvn/y0K47wpffFCTxvaP2B4X5Dt3pGhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KD9q+QcnEasBKXqWfShYk+KzuS5Xu0XDtuD7PWTOEpg=;
	b=sAUOGzsW5/UPCvk8UUXLu50gVpwd59d9MKKIDY2B6uBt9zh2uqAEhcDin1dbO+Og+4K7
	 hn04BqxUpiLO64iGVLl06eAE+xj64kPzz4DFK6e7JQ7MlTGqwgcHCld52Yiryg15rvmfP
	 l81AVGEMncZLBA19E+0d0DcFgP2s1XHwRdqMTT0b4T4EJ9usGd48xT+aoNZd3RB5FOJ1B
	 r7gkt+M9DOUx10/tHQCndXNtAqOLK082wTf07kgXXkYurC3lEVCkMwUBLuiS+A/N0ZUGT
	 cy63pcXBFd3yNlTQqOCciPzCzKC78+lKH1SdHCZwB/U9oXQ6uBZ/wVzKjaIZ36zTOHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBxgIrwl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5A8606A31A;
	Mon, 21 Dec 2026 15:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBxgIrwl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAAED1F000D9;
	Mon, 21 Dec 2026 15:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868551;
	bh=KD9q+QcnEasBKXqWfShYk+KzuS5Xu0XDtuD7PWTOEpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBxgIrwl1siNWOajf7UuhjzEXstHPhslI+6NT4AWXgyFnhx0haN/kdY7RGAkSmN04
	 7DKmdFDYceiTHtS7r0L85R4PY77DyEdjUmW3e1bwGaTok+cOxzUn0sUC3EGUd5QhWV
	 j/KWL0cIX/WP3Ovie+nu/P3rMghly7AWtBrWqs9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 043/359] gpiolib: Avoid undersized array bitmap in set fastpath
Date: Mon, 21 Dec 2026 16:49:03 +0100
Message-ID: <20261221155107.014474691@linuxfoundation.org>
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
@@ -3548,6 +3548,33 @@ static bool gpio_device_chip_cmp(struct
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
@@ -3557,15 +3584,7 @@ int gpiod_get_array_value_complex(bool r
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
 
@@ -3897,14 +3916,7 @@ int gpiod_set_array_value_complex(bool r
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
 


