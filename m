Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440037;
	b=G59aoCdVbTLTwUo24Qhb7hmOu1oaSy4GIkUt3rdZqiePCgTYJfI6Sit1L8lbe3KqPB8R
	 vxAbP4As45W3SKNG/gikFjJXqVklKeRPh2aPOHXU1vKRjZlqRIxVKUOR+kNST8F+sz61Y
	 QiG+01PBLoHd4RjvBv8CYkK7Kfz05386w+Mfjiw7wP5FMI90mnc0e2NFvKghCU3QSRNR+
	 VJRmx08pn6bGlJ2Iq5UBc66BS3uwXjOZDliDieVNDvW4lMjfxI/adKvOBex7MND8aVZ3l
	 7hkpf/ckwE+SGJ7ZsFA6bFjKyzZD9CxOGlXRZTwkSak3Dr8227JBEmGL6xX084JFGyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VmfplAqZRI/OXd8Uzrxp8KldCO2AoKXyOsAwiqpdF5c=;
	b=xarxXh5F/XAKWlcLKy3FjyKbqERdDAt+5clmGVX4SakKpVpCjpvwGD5B9Bk3tYp5Qan6
	 2T6c0I8ED/tai+6cVojG41H4kpWTmJ/UuRmjIg9ndOosKYDPGBj8S9iS7oDA4kHCZla4l
	 8sQGkftydSoAJzteiCWovc7rq2jXF7bmafPhPXIig0ajcssQOlqqIcvPpg6OzGmci4ULJ
	 kvdHa9CGbNjJmWPPehuOKe1Pc/eJhlZYGF9XcTsSfobKeDu407pl+XsOAP34rj5c9N2OH
	 ub9a6vxnzCu24xJ/u3ovHxSlsKSGk0PayGJauKfMPVEB+0eJFcgx05lMkjWw1mVuEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="tmfjcj/s";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C5A606A31D;
	Wed, 16 Dec 2026 16:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tmfjcj/s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1081F00936;
	Wed, 16 Dec 2026 16:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440036;
	bh=VmfplAqZRI/OXd8Uzrxp8KldCO2AoKXyOsAwiqpdF5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tmfjcj/s8cBsdhEG5jeNw5u1KzfBZnuMJqKKZl3IMrPqUJjSFCVsWHNzlzXUe2APO
	 4mR/SQyrq+5cfUZUYj8ERtv9+YlQ1+Pvb96s3Dh45KkNtqvsD7Bc9RH9LE18UQljKW
	 ntqWoUvoSvsDIaiTHcjFnLHXNIOcm76uX786hjAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Adrian Ambrozewicz <aambrozewicz@nvidia.com>,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 909/986] gpiolib: let the character device free its IRQs first on chip removal
Date: Wed, 16 Dec 2026 15:52:48 +0100
Message-ID: <20261216145350.758228227@linuxfoundation.org>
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

[ Upstream commit 93552fdc4a400ed2742f57502c42439a4b7da293 ]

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
[ sashal: adjusted context in gpiochip_remove() due to missing gpio_device_teardown_shared() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |   37 ++++++++++++++++++++++++++-----------
 drivers/gpio/gpiolib.c      |   28 +++++++++++++++++++++++-----
 2 files changed, 49 insertions(+), 16 deletions(-)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -1612,19 +1612,25 @@ static void linereq_free(struct linereq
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
 
@@ -1694,6 +1700,7 @@ static int linereq_create(struct gpio_de
 	if (!lr)
 		return -ENOMEM;
 	lr->num_lines = ulr.num_lines;
+	mutex_init(&lr->config_mutex);
 
 	lr->gdev = gpio_device_get(gdev);
 
@@ -1713,7 +1720,6 @@ static int linereq_create(struct gpio_de
 		}
 	}
 
-	mutex_init(&lr->config_mutex);
 	init_waitqueue_head(&lr->wait);
 	INIT_KFIFO(lr->events);
 	lr->event_buffer_size = ulr.event_buffer_size;
@@ -1834,6 +1840,7 @@ out_free_linereq:
  * @eflags: the event flags this line was requested with
  * @irq: the interrupt that trigger in response to events on this GPIO
  * @irq_label: the name @irq was requested with
+ * @irq_lock: serializes freeing @irq on release and on chip removal
  * @wait: wait queue that handles blocking reads of events
  * @device_unregistered_nb: notifier block for receiving gdev unregister events
  * @events: KFIFO for the GPIO events
@@ -1848,6 +1855,8 @@ struct lineevent_state {
 	u32 eflags;
 	int irq;
 	char *irq_label;
+	/* release vs. chip removal notifier */
+	struct mutex irq_lock;
 	wait_queue_head_t wait;
 	struct notifier_block device_unregistered_nb;
 	DECLARE_KFIFO(events, struct gpioevent_data, 16);
@@ -1883,8 +1892,10 @@ static int lineevent_unregistered_notify
 	struct lineevent_state *le = container_of(nb, struct lineevent_state,
 						  device_unregistered_nb);
 
-	free_line_irq(le->irq, le, &le->irq_label);
-	le->irq = 0;
+	scoped_guard(mutex, &le->irq_lock) {
+		free_line_irq(le->irq, le, &le->irq_label);
+		le->irq = 0;
+	}
 
 	wake_up_poll(&le->wait, EPOLLIN | EPOLLERR);
 
@@ -1964,14 +1975,18 @@ static ssize_t lineevent_read(struct fil
 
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
 
@@ -2145,6 +2160,7 @@ static int lineevent_create(struct gpio_
 	le = kzalloc(sizeof(*le), GFP_KERNEL);
 	if (!le)
 		return -ENOMEM;
+	mutex_init(&le->irq_lock);
 	le->gdev = gpio_device_get(gdev);
 
 	if (eventreq.consumer_label[0] != '\0') {
@@ -2929,5 +2945,4 @@ int gpiolib_cdev_register(struct gpio_de
 void gpiolib_cdev_unregister(struct gpio_device *gdev)
 {
 	cdev_device_del(&gdev->chrdev, &gdev->dev);
-	blocking_notifier_call_chain(&gdev->device_notifier, 0, NULL);
 }
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -814,11 +814,22 @@ bool gpiochip_line_is_valid(const struct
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
@@ -850,7 +861,7 @@ static void gpiochip_free_remaining_irqs
 	struct gpio_desc *desc;
 
 	for_each_gpio_desc_with_flag(gc, desc, GPIOD_FLAG_USED_AS_IRQ)
-		gpiod_free_irqs(desc);
+		gpiod_free_irqs(gc, desc);
 }
 
 static void gpiodev_release(struct device *dev)
@@ -1282,7 +1293,6 @@ void gpiochip_remove(struct gpio_chip *g
 	/* FIXME: should the legacy sysfs handling be moved to gpio_device? */
 	gpiochip_sysfs_unregister(gdev);
 	gpiochip_free_hogs(gc);
-	gpiochip_free_remaining_irqs(gc);
 
 	scoped_guard(mutex, &gpio_devices_lock)
 		list_del_rcu(&gdev->list);
@@ -1291,6 +1301,14 @@ void gpiochip_remove(struct gpio_chip *g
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
 	gpiochip_irqchip_remove(gc);
 	acpi_gpiochip_remove(gc);
 	of_gpiochip_remove(gc);


