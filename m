Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438859;
	b=hu8ExkSnGus32n3esm5h/K8AR2Wvq8ZOxMAayIjULdWWxyqCIIQuzYgu1BtZr8YhdD2R
	 oO8Xadeku7PgGoTGtVhyKfwAJ4mZQd+BHY15SzFPwhUbWee4m8GPiK8jInqK2rnDcV72N
	 a8DecBXdLmUk/Ze86ujfkGgTlgWMJkay9S94vNim9Ts3MH5zETWuAPc9MbVO4v4jEq1Je
	 teeu2rwEsgBbJuP/0v2USRvAX5/GbiEfU1/LfEbWfNb2dzYaJo2ccWHIf1g3cY3xg2Ig8
	 vVGbvfnVHs6c3ebCK8unGJdhVblsLOHtFquevQMrumb1HL0TGZ9uZb3Tb4ZFdn0ueUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DCZaAVYGsydhcj0cybwhqj5TGCxhp+44GO+TO0g2t5c=;
	b=K8OkC112xgznLHuGyapu1m7AFje/XE+br4RAtd6N9FGSWX7hCc8DWu5YY1c/A01oai+5
	 bRUByaYzs/s+Js4Ce3V+UMNRe+Zg2icdDTOJeTixxkY1zy3YN/abU0vRC7rWcFTwgIMrK
	 ywW1pNaNy46cPN3YMC14fEPYilb609YjTzJmM/f/PNBx6ChxYgJVm8AT2oOrIPCiY8aNA
	 hNIx5QoQMSIJa8gGoeOdzy6EzKCpqRmgaU8DoQTsHyjeG+5zzTeJWrkbOgAC+ZhgtMk6j
	 VnDsuMnXXxrR29EzTrR7pZ9leNKgjgoA9nD8hWMhMTVDvUbiyLMgSsRREImzyKi+6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SgWHvhuD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79032606A31D;
	Wed, 16 Dec 2026 16:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SgWHvhuD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56441F01567;
	Wed, 16 Dec 2026 16:34:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438859;
	bh=DCZaAVYGsydhcj0cybwhqj5TGCxhp+44GO+TO0g2t5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SgWHvhuDCzY3vL710tgjxYLzANbNLEbRBbEzPqQSpZy2wQXimJdROUBmS674osUrf
	 KqvzrsFD+mriOkBtXXYKd/wRsWgjNYUekL6bQL6SMJcQAj/mejqyrB5EsRMi2X9IFS
	 0lSA4ajX/qUTPuwPTcY56oFDBKXoOG8+lyEuo2rk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Kent Gibson <warthog618@gmail.com>,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 492/986] gpiolib: cdev: dont report a failed line read as an edge
Date: Wed, 16 Dec 2026 15:45:51 +0100
Message-ID: <20261216145340.823876328@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -660,6 +660,8 @@ static enum hte_return process_hw_ts_thr
 		level = (line->raw_level >= 0) ?
 				line->raw_level :
 				gpiod_get_raw_value_cansleep(line->desc);
+		if (level < 0)
+			return HTE_CB_HANDLED;
 
 		if (edflags & GPIO_V2_LINE_FLAG_ACTIVE_LOW)
 			level = !level;
@@ -760,6 +762,7 @@ static irqreturn_t edge_irq_thread(int i
 	struct line *line = p;
 	struct linereq *lr = line->req;
 	struct gpio_v2_line_event le;
+	int level;
 
 	/* Do not leak kernel stack to userspace */
 	memset(&le, 0, sizeof(le));
@@ -780,7 +783,10 @@ static irqreturn_t edge_irq_thread(int i
 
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
@@ -2020,6 +2026,8 @@ static irqreturn_t lineevent_irq_thread(
 	    && le->eflags & GPIOEVENT_REQUEST_FALLING_EDGE) {
 		int level = gpiod_get_value_cansleep(le->desc);
 
+		if (level < 0)
+			return IRQ_HANDLED;
 		if (level)
 			/* Emit low-to-high event */
 			ge.id = GPIOEVENT_EVENT_RISING_EDGE;


