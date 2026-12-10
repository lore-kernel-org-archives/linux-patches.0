Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917489;
	b=a+sXL1ETSutvRULy53aFcLzmZyK2iKSrZrXYNEEy4hu57SuLkxleuCEpTN25dC0iJ6AO
	 VLvspO2HM8ZcV6EXNrWblomlQGQTN0JDXMTSxhgWO8EmEo+BkkCcDM4kJWC6RXPUhK0x2
	 NUCqYufxWioXcR0rXuLFrUUI0KOmZTYfFPQKfq6Luz0jINcSBzKUH0WEDbfeEC13Bq0Au
	 69B47hDcxd4cp/W22YPM0ojtLzOuRrALO//JU0PPUHAtyMCNVIS13C+oz5Rtda4c0OtXA
	 4ZqYlpQ9NG5wJg3v23XgqDhy77fgIFuvujG+fwgmJssRFCmkERLQL8Q3flVKg2CmVHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1ftX2TTEKdTUcac5iDQvNygA0REp4so7tw4s5zceF8E=;
	b=2bd4ryKICREkyLesiYKPYBpSTmzoW8CXBrq/nZaoaYKZ/gjStjWRdFPAtPGN6s44vgI1
	 sIaSQhpUrEEp9RikYUdtNwV8Si7NlBwuzFq65lVXggbn24cerCFFE6KILdppyUyra98YN
	 2SQd58fnaDzTIBV/S6Sr3+5EdqkgM7+8EDFFBSS7wfG7fxRe0yws2OTM2NcFUBONElLet
	 YlQFbXzy5CDn6rdf6XWPBJn/51aBy4N9lRIK3caxzoyLG+812gLiqACQw/pKf1MPCPg+T
	 z4+W01Gilmjd3VMwP4JEjFqb9R53kL3kyNK9t7X9UpbQN5f9vSM0IC/BshBZ/jeipSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpoDXLkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D35F606A31A;
	Thu, 10 Dec 2026 15:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dpoDXLkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC9581F0092B;
	Thu, 10 Dec 2026 15:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917489;
	bh=1ftX2TTEKdTUcac5iDQvNygA0REp4so7tw4s5zceF8E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dpoDXLkO2ps8QdUvootj1UH6v+0F55SbyozXmx5rUFH6OXFzAH5hADYNkcuneJyvk
	 mruYGGx3Vzm13fdd2AvrohROtXFjhh4UPz7vJAfJ1kYFxcaPQgSEAqRXEnvMTKyDQR
	 RVkUyifCkxujOAtwGNGG5emR7hUMO8VxsXpT/Ku8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 248/443] gpiolib: fix GPIO descriptor leak in gpiod_get_array()
Date: Thu, 10 Dec 2026 14:37:31 +0100
Message-ID: <20261210134026.717066007@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit b2a161687acdc297aa91fec7fa0966b5aecf0d16 ]

In gpiod_get_array(), descs->ndescs is used as the loop induction
variable and is only incremented at the end of each iteration. When
krealloc() fails on the first iteration (when index is 0),
descs->desc[0] has already been acquired via gpiod_get_index(), but
descs->ndescs is still 0. Consequently, gpiod_put_array() frees descs
without releasing descs->desc[0], leaking the descriptor.

Fix this by using a dedicated loop induction variable and incrementing
descs->ndescs immediately upon storing the retrieved descriptor.
Additionally, since the fast-path array_info setup only executes for the
first element (index 0), simplify the bitmap_set() calls to start at bit
0 for count bits instead of calculating offsets from the loop index.

Fixes: bf9346f5d47b ("gpiolib: Identify arrays matching GPIO hardware")
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Link: https://patch.msgid.link/20261105-b4-gpiolib-free-v3-1-bb47ad58642d@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adapted the fix to the older gpiod_get_array() (gc/gpio_chip_hwgpio, kzalloc+memcpy) and reduced the memcpy size by one entry since ndescs is now incremented early. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib.c | 42 +++++++++++++++++-------------------------
 1 file changed, 17 insertions(+), 25 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index 8e7cc12c55471..6fcce2c52d994 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -4263,21 +4263,21 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 	if (!descs)
 		return ERR_PTR(-ENOMEM);
 
-	for (descs->ndescs = 0; descs->ndescs < count; ) {
-		desc = gpiod_get_index(dev, con_id, descs->ndescs, flags);
+	for (int i = 0; i < count; i++) {
+		desc = gpiod_get_index(dev, con_id, i, flags);
 		if (IS_ERR(desc)) {
 			gpiod_put_array(descs);
 			return ERR_CAST(desc);
 		}
 
-		descs->desc[descs->ndescs] = desc;
+		descs->desc[descs->ndescs++] = desc;
 
 		gc = gpiod_to_chip(desc);
 		/*
 		 * If pin hardware number of array member 0 is also 0, select
 		 * its chip as a candidate for fast bitmap processing path.
 		 */
-		if (descs->ndescs == 0 && gpio_chip_hwgpio(desc) == 0) {
+		if (i == 0 && gpio_chip_hwgpio(desc) == 0) {
 			struct gpio_descs *array;
 
 			bitmap_size = BITS_TO_LONGS(gc->ngpio > count ?
@@ -4292,7 +4292,7 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 			}
 
 			memcpy(array, descs,
-			       struct_size(descs, desc, descs->ndescs + 1));
+			       struct_size(descs, desc, descs->ndescs));
 			kfree(descs);
 
 			descs = array;
@@ -4305,49 +4305,41 @@ struct gpio_descs *__must_check gpiod_get_array(struct device *dev,
 			array_info->desc = descs->desc;
 			array_info->size = count;
 			array_info->chip = gc;
-			bitmap_set(array_info->get_mask, descs->ndescs,
-				   count - descs->ndescs);
-			bitmap_set(array_info->set_mask, descs->ndescs,
-				   count - descs->ndescs);
+			bitmap_set(array_info->get_mask, 0, count);
+			bitmap_set(array_info->set_mask, 0, count);
 			descs->info = array_info;
 		}
 		/* Unmark array members which don't belong to the 'fast' chip */
 		if (array_info && array_info->chip != gc) {
-			__clear_bit(descs->ndescs, array_info->get_mask);
-			__clear_bit(descs->ndescs, array_info->set_mask);
+			__clear_bit(i, array_info->get_mask);
+			__clear_bit(i, array_info->set_mask);
 		}
 		/*
 		 * Detect array members which belong to the 'fast' chip
 		 * but their pins are not in hardware order.
 		 */
 		else if (array_info &&
-			   gpio_chip_hwgpio(desc) != descs->ndescs) {
+			   gpio_chip_hwgpio(desc) != i) {
 			/*
 			 * Don't use fast path if all array members processed so
 			 * far belong to the same chip as this one but its pin
 			 * hardware number is different from its array index.
 			 */
-			if (bitmap_full(array_info->get_mask, descs->ndescs)) {
+			if (bitmap_full(array_info->get_mask, i)) {
 				array_info = NULL;
 			} else {
-				__clear_bit(descs->ndescs,
-					    array_info->get_mask);
-				__clear_bit(descs->ndescs,
-					    array_info->set_mask);
+				__clear_bit(i, array_info->get_mask);
+				__clear_bit(i, array_info->set_mask);
 			}
 		} else if (array_info) {
 			/* Exclude open drain or open source from fast output */
-			if (gpiochip_line_is_open_drain(gc, descs->ndescs) ||
-			    gpiochip_line_is_open_source(gc, descs->ndescs))
-				__clear_bit(descs->ndescs,
-					    array_info->set_mask);
+			if (gpiochip_line_is_open_drain(gc, i) ||
+			    gpiochip_line_is_open_source(gc, i))
+				__clear_bit(i, array_info->set_mask);
 			/* Identify 'fast' pins which require invertion */
 			if (gpiod_is_active_low(desc))
-				__set_bit(descs->ndescs,
-					  array_info->invert_mask);
+				__set_bit(i, array_info->invert_mask);
 		}
-
-		descs->ndescs++;
 	}
 	if (array_info)
 		dev_dbg(dev,
-- 
2.53.0



