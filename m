Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445016;
	b=HrUMyUOGnSdSVtAtNabOE0t+EGQQeDucEixRGuYqt5MZiuDJPld/s9Ti5cIQNv+9Kycs
	 h1DarWHFjnb/KZ0etSNbREiasHXVrENBm85HQ2hu4wtAZP/2DK7QM/MEACUn7p3Ch7TAg
	 jLre61G/3xROnGXBCbTITLVSbBET7ToGJv1BE2pawUMUwOwCydUixzEQjEnQvyNx9DoPP
	 eJkIHOH65R/oq7aWxAZ6fcyckRtEYK8my1hTQNyRMoxO5/I6kPNYQoNeq51o9sMazjKDP
	 YYtDNJWJJgt/AyPAGLn7RwuC/HLNILkRaRzQvwBAiJdimicXWk2xFrZK0xUBVC3w2oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qdItUAY3VATAlt9aQgFepiQ1FME5aQnA7ZOJjCqYYUg=;
	b=rUl90CTf40e8sKnqzdiHQGgUyp0nur49Irn3PZ0+UhxqZZLVP//Dp6EGuh72t4tT2g/t
	 HJ85T68s4WZ0ep2YM8LyeLJwYoGAGRetQ0TSX6oP+BAnMP10H586/wYWDAQVNIISoENwY
	 FUq9IN+hFjtk7HRfQYvBMwpR1Uts+rKgmuAg+gupTwS/fM9f1WV5NDm+8XMKKnSya3RhE
	 cgJ3+reErI2ZcW6uSETlsaqslBl8uJ+Oaqc9CnCju2aagg9LJlz3uBAzmrywYT/edfc3F
	 GMkPBv7hTY57KLzLesyC9dDCn+SoRESMPYLo9/UqRBfbExiipFtSntTSFbXAd4U3S/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RJibqm8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B5D606A32C;
	Wed, 16 Dec 2026 18:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RJibqm8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD0B1F00936;
	Wed, 16 Dec 2026 18:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445016;
	bh=qdItUAY3VATAlt9aQgFepiQ1FME5aQnA7ZOJjCqYYUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RJibqm8OnWFrmWk2VES9Kw3fO+oLs14tpeN7ZzZraF+3HG66Ju2peNo+midGyi14V
	 R7NzgNXTRyUSC6cAbKpHpgBOhvZTXzcsYDFQ2qsG/ko1dTVetNmM1YnnT1Y7/Khmz3
	 XNMJKBV/7HQgJu0RivkwSQePiNaA5Y3y07TLRPuU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 312/540] gpiolib: cdev: dont report a failed line read as an edge
Date: Wed, 16 Dec 2026 15:49:29 +0100
Message-ID: <20261216145254.873948340@linuxfoundation.org>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

commit dcd5d2c2da6ed732b8e7eb415349d043018bc6c8 upstream.

With both edges requested, the IRQ threads read the line to tell a
rising edge from a falling one, and treat an error as a high level.

The read fails when the chip is gone. A driver's ->get() returns an
error once its device stops answering: pcf857x when the I2C transfer
fails, dln2 when the USB adapter is unplugged. Since gdev->chip became
SRCU-protected, the read also returns -ENODEV between gpiochip_remove()
and the IRQ being freed.

Drop the event when the read fails, as debounce_work_func() does.

Tested with gpio-sim removal (test delay in the IRQ threads) and a
test chip whose ->get() returns -EIO: both reported a rising edge, none
with this change. The HTE path was compile-tested.

Fixes: 61f922db7221 ("gpio: userspace ABI for reading GPIO line events")
Fixes: d83cee3d2bb1 ("gpio: protect the pointer to gpio_chip in gpio_device with SRCU")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261020-gpiolib-chip-removal-v3-0-aambrozewicz@nvidia.com?part=6
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-6-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -799,6 +799,8 @@ static enum hte_return process_hw_ts_thr
 		level = (line->raw_level >= 0) ?
 				line->raw_level :
 				gpiod_get_raw_value_cansleep(line->desc);
+		if (level < 0)
+			return HTE_CB_HANDLED;
 
 		if (edflags & GPIO_V2_LINE_FLAG_ACTIVE_LOW)
 			level = !level;
@@ -899,6 +901,7 @@ static irqreturn_t edge_irq_thread(int i
 	struct line *line = p;
 	struct linereq *lr = line->req;
 	struct gpio_v2_line_event le;
+	int level;
 
 	/* Do not leak kernel stack to userspace */
 	memset(&le, 0, sizeof(le));
@@ -919,7 +922,10 @@ static irqreturn_t edge_irq_thread(int i
 
 	switch (READ_ONCE(line->edflags) & GPIO_V2_LINE_EDGE_FLAGS) {
 	case GPIO_V2_LINE_FLAG_EDGE_BOTH:
-		le.id = line_event_id(gpiod_get_value_cansleep(line->desc));
+		level = gpiod_get_value_cansleep(line->desc);
+		if (level < 0)
+			return IRQ_HANDLED;
+		le.id = line_event_id(level);
 		break;
 	case GPIO_V2_LINE_FLAG_EDGE_RISING:
 		le.id = GPIO_V2_LINE_EVENT_RISING_EDGE;
@@ -2164,6 +2170,8 @@ static irqreturn_t lineevent_irq_thread(
 	    && le->eflags & GPIOEVENT_REQUEST_FALLING_EDGE) {
 		int level = gpiod_get_value_cansleep(le->desc);
 
+		if (level < 0)
+			return IRQ_HANDLED;
 		if (level)
 			/* Emit low-to-high event */
 			ge.id = GPIOEVENT_EVENT_RISING_EDGE;


