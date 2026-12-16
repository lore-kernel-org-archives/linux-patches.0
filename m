Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441471;
	b=RC/I/SB034bil2hjQGC4ZJItL1ksL4rKzbbyC+Z7RJk5x3LqY1GrYTirzgjlCJuzJzJg
	 0cfGg3xXILvAyzVXCl57zQOkI0d8aYN0nDmXfds74MzRVAX9msYSWXX/DbnNXMiiPi4Tr
	 ZM7WKRDD9qhU7TUUVL1RISvO99MtTyksywAQ5QsAYbfdsEyfEpuAACK/ff8it9l0lw6/a
	 KY4zofaLyq1his/UPibiDeJntXYZPiipXtC4vwSyIOe+yZ+TuZzqbBBPw/OMMkMtiHmEa
	 TKjArDpmabZaTPnD3agqF8BDy69QPLmkgGYDzNL+Zv1mvQ6gS/ZDCIdYrXKvioSAOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NqhrFg4oxInNyug24MhfCmBZRXRv1JLN93byqZ8z/cg=;
	b=AhOphldxUMAXM7dXPhXACwGxzybERAXeJxyYDZTicfX+UE72FfF6qn8Tp0ErieymIyqK
	 rTpnCmkTrLrwjQ89nBEjTCRVl9B9yF3o8AbfSH9sGzcMettNK87ztIYVClwFnA9Gvtsgv
	 3R87OI3PikPb+Isl8vWWAiyip8dq4oFha/UenNfzSuUPfU8xrw6IovmaHXci9DwAMfINK
	 O2gZVGRQFuS8grsAlT6zv5IISz89qdXKMDuJ7ApRQNszYRR1rQ4M+QwC5QJhWGZ+GK/29
	 aLZbLSRDPtELkGrRgyASf6Gv4ikc4lGPC1sEVQIIx//KZ7x2JxZsyRpsWZFNMN66sHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gIVwNWRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB60606A31D;
	Wed, 16 Dec 2026 17:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gIVwNWRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5151F00936;
	Wed, 16 Dec 2026 17:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441471;
	bh=NqhrFg4oxInNyug24MhfCmBZRXRv1JLN93byqZ8z/cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gIVwNWRVZpHm8lbsBmjQD7lFYyT2GWcaPzuP3xespGWJirfHguUct6Cd6TIrKeacv
	 STAgDu1ffPC/2wW35k5mdzg17OyAIGyXtu6Iqt0zyniAAQbVDgen/y7PR2jGd7ZD2g
	 ryXLWaqSuMI8+V5TFagXixCvExNWY6yW93Ot5GmU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 437/747] gpiolib: cdev: dont report a failed line read as an edge
Date: Wed, 16 Dec 2026 15:48:27 +0100
Message-ID: <20261216145317.897798694@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -777,6 +777,8 @@ static enum hte_return process_hw_ts_thr
 		level = (line->raw_level >= 0) ?
 				line->raw_level :
 				gpiod_get_raw_value_cansleep(line->desc);
+		if (level < 0)
+			return HTE_CB_HANDLED;
 
 		if (edflags & GPIO_V2_LINE_FLAG_ACTIVE_LOW)
 			level = !level;
@@ -877,6 +879,7 @@ static irqreturn_t edge_irq_thread(int i
 	struct line *line = p;
 	struct linereq *lr = line->req;
 	struct gpio_v2_line_event le;
+	int level;
 
 	/* Do not leak kernel stack to userspace */
 	memset(&le, 0, sizeof(le));
@@ -897,7 +900,10 @@ static irqreturn_t edge_irq_thread(int i
 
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
@@ -2141,6 +2147,8 @@ static irqreturn_t lineevent_irq_thread(
 	    && le->eflags & GPIOEVENT_REQUEST_FALLING_EDGE) {
 		int level = gpiod_get_value_cansleep(le->desc);
 
+		if (level < 0)
+			return IRQ_HANDLED;
 		if (level)
 			/* Emit low-to-high event */
 			ge.id = GPIOEVENT_EVENT_RISING_EDGE;


