Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435115;
	b=UQJdixA2m/q8EW+Lpx5Ut3eeuRMZXXtv25kRito/KMw6CDEpr9lyslSmVksoiIKpShnP
	 Dh9MT7eoVU8K4i/GU1qspVbBi20tEUpzlEmCeB1MbSIYf32O0y0ZgMzm+0EtGswXV+3bN
	 SkZTWXa3X1bPAyGSBGAJi+khWJxkWvs/gZJelb4XPKOsk9lC3wGyT00ylGrZJ4wbn1Sic
	 TdIdsL6CJNVKRuqI4TqyD1E3g1AqdDNqnx1IAumuthTtWk1YKKiD6SJsVdEHfhaXABEq5
	 veWaR04avLO8DBQdde2M+4wqTp5uGjF7uFTzeVFo+dyX5hZ6/5pAKerOFj4N+lU7l5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s040k6UVrmc9i/7/OytA9oORaoPCFv/RInqY12EoVoE=;
	b=xw1DT6W1Tk7/sgkk93hZkeAa22NJMAQX1u/oN0eFxsH8aBO4Cz73ngDEyKK6Grw4NV7P
	 ZwozAxO5E/Ww5vP3TWgMslnwrFkLSLo4s1Ta7neLYbqNCQLNLeFOzrBp6QjosNEUMdzxY
	 WKuGjkU2ce92PFkjmscaAEQ2NAdSXgGLfDscqB8UeEU3ZEmPBL+pdxztxcpDVgNyzLZnT
	 HfW/kQEj755sckw/L0sluWTOLJf340kuyo8N1gMMBpEEze6tH1LYiml9EzCPEnyuDXwez
	 tLqMyc63fF02N9c6B4gj251v1Wm3MXdr+4S6enryL7HP1IhPH0bZaUBJ5/wuTI2lOTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y2m6BF3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FEB0606A320;
	Wed, 16 Dec 2026 15:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y2m6BF3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A99E1F00936;
	Wed, 16 Dec 2026 15:31:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435115;
	bh=s040k6UVrmc9i/7/OytA9oORaoPCFv/RInqY12EoVoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y2m6BF3IgFJcuBsKkaOfxrEW9f9CchVzS8Ae0oGUMZPMa5oce/WyaGN9cgofuIEP3
	 w3/FfATd7jgmqHeazLjikqxz51eVtPJIMLvuThHdwvu9YQQWVHxqkFJfOgkt7QRPi2
	 29ADg05wraXr81t5+IBrRCSsfXZQdKBovIeGbQLQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0586/1124] gpiolib: let the character device free its IRQs first on chip removal
Date: Wed, 16 Dec 2026 15:45:27 +0100
Message-ID: <20261216145357.267315727@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>

commit 93552fdc4a400ed2742f57502c42439a4b7da293 upstream.

gpiochip_remove() force-frees the remaining IRQs, removes the irqchip,
and only then calls the notifier on which the character device frees
its IRQs. It may then free an IRQ it no longer owns, after its mapping
was disposed of and the number reused, or from a release racing
gpiod_free_irqs() and gpiochip_irqchip_remove(). free_irq() then warns
"Trying to free already-free IRQ" or uses a disposed descriptor.

Herve Codina first proposed calling the notifier earlier [1]. Call it
after the chip pointer is cleared and SRCU synchronized, when no ioctl
can request IRQs, then free the rest. The release paths now free their
IRQs before unregistering, under the lock the callback takes
(config_mutex, or a new mutex for v1 line events). Initialise
config_mutex on allocation: linereq_free() takes it, also on
linereq_create()'s error returns.

IRQs left requested by in-kernel users are now freed after the chip
pointer is cleared, when gpiod_*() calls fail.

Reproduced with a test chip on the hierarchical irqchip: both races
warned in 30 of 30 cycles; with this change, none.

Link: https://lore.kernel.org/all/20240227113426.253232-1-herve.codina@bootlin.com/ [1]
Fixes: ec8b6f55b981 ("gpio: free irqs that are still requested when the chip is being removed")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Reviewed-by: Kent Gibson <warthog618@gmail.com>
Link: https://patch.msgid.link/20261124-gpiolib-chip-removal-v8-7-aambrozewicz@nvidia.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |   37 ++++++++++++++++++++++++++-----------
 drivers/gpio/gpiolib.c      |   28 +++++++++++++++++++++++-----
 2 files changed, 49 insertions(+), 16 deletions(-)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -1588,19 +1588,25 @@ static void linereq_free(struct linereq
 {
 	unsigned int i;
 
+	/*
+	 * Stop edge detection while still registered for the notification, so
+	 * that gpiochip_remove() does not get past it until the IRQs are freed.
+	 */
+	scoped_guard(mutex, &lr->config_mutex) {
+		for (i = 0; i < lr->num_lines; i++)
+			edge_detector_stop(&lr->lines[i]);
+	}
+
 	if (lr->device_unregistered_nb.notifier_call)
 		blocking_notifier_chain_unregister(&lr->gdev->device_notifier,
 						   &lr->device_unregistered_nb);
 
-	for (i = 0; i < lr->num_lines; i++) {
-		if (lr->lines[i].desc) {
-			edge_detector_stop(&lr->lines[i]);
-			gpiod_free(lr->lines[i].desc);
-		}
-	}
+	for (i = 0; i < lr->num_lines; i++)
+		gpiod_free(lr->lines[i].desc);
 	kfifo_free(&lr->events);
 	kfree(lr->label);
 	gpio_device_put(lr->gdev);
+	mutex_destroy(&lr->config_mutex);
 	kvfree(lr);
 }
 
@@ -1671,6 +1677,7 @@ static int linereq_create(struct gpio_de
 	if (!lr)
 		return -ENOMEM;
 	lr->num_lines = ulr.num_lines;
+	mutex_init(&lr->config_mutex);
 
 	lr->gdev = gpio_device_get(gdev);
 
@@ -1688,7 +1695,6 @@ static int linereq_create(struct gpio_de
 			return -ENOMEM;
 	}
 
-	mutex_init(&lr->config_mutex);
 	init_waitqueue_head(&lr->wait);
 	INIT_KFIFO(lr->events);
 	lr->event_buffer_size = ulr.event_buffer_size;
@@ -1788,6 +1794,7 @@ static int linereq_create(struct gpio_de
  * @eflags: the event flags this line was requested with
  * @irq: the interrupt that trigger in response to events on this GPIO
  * @irq_label: the name @irq was requested with
+ * @irq_lock: serializes freeing @irq on release and on chip removal
  * @wait: wait queue that handles blocking reads of events
  * @device_unregistered_nb: notifier block for receiving gdev unregister events
  * @events: KFIFO for the GPIO events
@@ -1802,6 +1809,8 @@ struct lineevent_state {
 	u32 eflags;
 	int irq;
 	char *irq_label;
+	/* release vs. chip removal notifier */
+	struct mutex irq_lock;
 	wait_queue_head_t wait;
 	struct notifier_block device_unregistered_nb;
 	DECLARE_KFIFO(events, struct gpioevent_data, 16);
@@ -1837,8 +1846,10 @@ static int lineevent_unregistered_notify
 	struct lineevent_state *le = container_of(nb, struct lineevent_state,
 						  device_unregistered_nb);
 
-	free_line_irq(le->irq, le, &le->irq_label);
-	le->irq = 0;
+	scoped_guard(mutex, &le->irq_lock) {
+		free_line_irq(le->irq, le, &le->irq_label);
+		le->irq = 0;
+	}
 
 	wake_up_poll(&le->wait, EPOLLIN | EPOLLERR);
 
@@ -1918,14 +1929,18 @@ static ssize_t lineevent_read(struct fil
 
 static void lineevent_free(struct lineevent_state *le)
 {
+	scoped_guard(mutex, &le->irq_lock) {
+		free_line_irq(le->irq, le, &le->irq_label);
+		le->irq = 0;
+	}
 	if (le->device_unregistered_nb.notifier_call)
 		blocking_notifier_chain_unregister(&le->gdev->device_notifier,
 						   &le->device_unregistered_nb);
-	free_line_irq(le->irq, le, &le->irq_label);
 	if (le->desc)
 		gpiod_free(le->desc);
 	kfree(le->label);
 	gpio_device_put(le->gdev);
+	mutex_destroy(&le->irq_lock);
 	kfree(le);
 }
 
@@ -2099,6 +2114,7 @@ static int lineevent_create(struct gpio_
 	le = kzalloc_obj(*le);
 	if (!le)
 		return -ENOMEM;
+	mutex_init(&le->irq_lock);
 	le->gdev = gpio_device_get(gdev);
 
 	if (eventreq.consumer_label[0] != '\0') {
@@ -2834,5 +2850,4 @@ int gpiolib_cdev_register(struct gpio_ch
 void gpiolib_cdev_unregister(struct gpio_device *gdev)
 {
 	cdev_device_del(&gdev->chrdev, &gdev->dev);
-	blocking_notifier_call_chain(&gdev->device_notifier, 0, NULL);
 }
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -854,11 +854,22 @@ bool gpiochip_line_is_valid(const struct
 }
 EXPORT_SYMBOL_GPL(gpiochip_line_is_valid);
 
-static void gpiod_free_irqs(struct gpio_desc *desc)
+static void gpiod_free_irqs(struct gpio_chip *gc, struct gpio_desc *desc)
 {
-	int irq = gpiod_to_irq(desc);
-	struct irq_desc *irqd = irq_to_desc(irq);
+	struct irq_desc *irqd;
 	void *cookie;
+	int irq;
+
+	/* Called with gdev->chip already NULL, so gpiod_to_irq() can't be used. */
+	if (!gc->to_irq)
+		return;
+	irq = gc->to_irq(gc, gpiod_hwgpio(desc));
+	if (irq <= 0)
+		return;
+
+	irqd = irq_to_desc(irq);
+	if (!irqd)
+		return;
 
 	for (;;) {
 		/*
@@ -890,7 +901,7 @@ static void gpiochip_free_remaining_irqs
 	struct gpio_desc *desc;
 
 	for_each_gpio_desc_with_flag(gc, desc, GPIOD_FLAG_USED_AS_IRQ)
-		gpiod_free_irqs(desc);
+		gpiod_free_irqs(gc, desc);
 }
 
 static void gpiodev_release(struct device *dev)
@@ -1439,7 +1450,6 @@ void gpiochip_remove(struct gpio_chip *g
 	/* FIXME: should the legacy sysfs handling be moved to gpio_device? */
 	gpiochip_sysfs_unregister(gc);
 	gpiochip_free_hogs(gc);
-	gpiochip_free_remaining_irqs(gc);
 
 	scoped_guard(mutex, &gpio_devices_lock)
 		list_del_rcu(&gdev->list);
@@ -1448,6 +1458,14 @@ void gpiochip_remove(struct gpio_chip *g
 	/* Numb the device, cancelling all outstanding operations */
 	rcu_assign_pointer(gdev->chip, NULL);
 	synchronize_srcu(&gdev->srcu);
+
+	/*
+	 * No new interrupts can be requested through the character device now.
+	 * Have it free the ones it holds before forcibly freeing the rest, and
+	 * both before the irqchip and its mappings go away.
+	 */
+	blocking_notifier_call_chain(&gdev->device_notifier, 0, NULL);
+	gpiochip_free_remaining_irqs(gc);
 	gpio_device_teardown_shared(gdev);
 	gpiochip_irqchip_remove(gc);
 	acpi_gpiochip_remove(gc);


