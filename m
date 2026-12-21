Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869367;
	b=rP3upSRUtkCv0ByX96RCPTzX7pXPBOItkyId+BcEWy6AC0Ij2c/8LuFsbcD1YDYS5Xrz
	 +UjCRw5aeTXZCIggkGxE2aqqHCBaEMYZpX40dswuceD8SQdkqbvC+n+tWfrmQNgHbyJl6
	 /vfUxkdY66ZO6gsDajrONR7qUdl2p2WG2tx+KOObOPOENKQrEDE6sBl1r+Ab2ri1Q7NFg
	 iwPq+9NZlDvof8cbDL4xAOdzx/3W5gJFnmOZtVcJZn+hfTdEpkabEoxghPreBiwjJ9FkL
	 /xb9ZzB6jhd4LHRY42WrE2MyipBa9CbcU5ejAEq0cuud7uqV2kbBhCK7vDwwCXC6X7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dHi2gn+OmiZF95l6wiWo99K9WpiuhB06tpj3i+doAB0=;
	b=4NFcEk5xEbXv6/2z/9KcRR8ivtTtLxTj11gfmgYvGdQb6osVbkQ/0/EX0TTmBSqH7eLe
	 Cs3V/I0HskVgZpG9KLFOG17VQISDapHj5WNnWXSAjeQHUVLVSpyf4yjn8teoOYVzYk6jF
	 U3phDwHFGmRxEP9MV+zL8fMgnIhBRKAVvn7cxKmEOpd0yEFSSTREsc0GIgmjRWO4sxsbU
	 rs7T/3m47E+4tn6oMi6VjqzpOBgD4x6alwZberIU4p53fXVe1OoKa+BmidchpTj7iVTm5
	 E8LrrgS3CKz6tfKbVzXld7B301vqwesJ1pVo5O0R/NZTTpROWBQo1GmFHqQz2U1nu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Fzb2aPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB88606A31A;
	Mon, 21 Dec 2026 16:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Fzb2aPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6C41F000D9;
	Mon, 21 Dec 2026 16:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869367;
	bh=dHi2gn+OmiZF95l6wiWo99K9WpiuhB06tpj3i+doAB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Fzb2aPJjtcdrvuKZgtW/eyg5sy5OA7v+nI0oYJjDNbUSG8qsNUv0dMSdbKU2Qlne
	 UlxQWf/xBtiRUrJsRESQUG/uQZq4V+aoO4kVtCVD7t5+xDlWozJG4+91geMiYD7eNa
	 nT65qkddLYZ3nb5m635HIEJu9P/gNx51fIRJhc2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 001/336] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
Date: Mon, 21 Dec 2026 16:49:02 +0100
Message-ID: <20261221155103.344068802@linuxfoundation.org>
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

commit e0559bc121228b6b7265cbf0a7749589cbe2b6b6 upstream.

acpi_dev_gpio_irq_wake_get_by() obtains a descriptor from
__acpi_find_gpio() without holding gpio_devices_srcu or acquiring a
reference to desc->gdev.  Because acpi_get_gpiod() releases its
gpio_device reference before returning, a concurrent GPIO controller
unbind can free gdev and gdev->descs before gpiod_to_irq() and the
subsequent descriptor configuration helpers run.

Expose gpio_devices_srcu internally within gpiolib, guard the
__acpi_find_gpio() lookup with gpio_devices_srcu, and acquire a scoped
gpio_device reference via gpio_device_get() before leaving the SRCU
read-side critical section.

Fixes: e348544f7994 ("gpio: protect the list of GPIO devices with SRCU")
Closes: https://sashiko.dev/#/bug/linux-97d822c4-1532-47ad-ab8d-717448607bc1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261213164134.3360665-3-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-acpi-core.c |   15 +++++++++++----
 drivers/gpio/gpiolib.c           |    2 +-
 drivers/gpio/gpiolib.h           |    2 ++
 3 files changed, 14 insertions(+), 5 deletions(-)

--- a/drivers/gpio/gpiolib-acpi-core.c
+++ b/drivers/gpio/gpiolib-acpi-core.c
@@ -1016,10 +1016,17 @@ int acpi_dev_gpio_irq_wake_get_by(struct
 		struct acpi_gpio_info info = {};
 		struct gpio_desc *desc;
 
-		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
-		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
-		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
-			return PTR_ERR(desc);
+		struct gpio_device *gdev __free(gpio_device_put) = NULL;
+		scoped_guard(srcu, &gpio_devices_srcu) {
+			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
+			if (IS_ERR(desc)) {
+				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
+				if (PTR_ERR(desc) != -EPROBE_DEFER)
+					return PTR_ERR(desc);
+			} else {
+				gdev = gpio_device_get(desc->gdev);
+			}
+		}
 
 		if (info.gpioint && idx++ == index) {
 			unsigned long lflags = GPIO_LOOKUP_FLAGS_DEFAULT;
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -100,7 +100,7 @@ static LIST_HEAD(gpio_devices);
 /* Protects the GPIO device list against concurrent modifications. */
 static DEFINE_MUTEX(gpio_devices_lock);
 /* Ensures coherence during read-only accesses to the list of GPIO devices. */
-DEFINE_STATIC_SRCU(gpio_devices_srcu);
+DEFINE_SRCU(gpio_devices_srcu);
 
 static DEFINE_MUTEX(gpio_machine_hogs_mutex);
 static LIST_HEAD(gpio_machine_hogs);
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -283,6 +283,8 @@ static inline int gpiod_hwgpio(const str
 	return desc - &desc->gdev->descs[0];
 }
 
+extern struct srcu_struct gpio_devices_srcu;
+
 /* With descriptor prefix */
 
 #define gpiod_err(desc, fmt, ...) \


