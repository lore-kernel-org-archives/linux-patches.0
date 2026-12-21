Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868493;
	b=lIvAPoog5gYEkwDrpOdJ6dGSQEkKxN3+fMdZewoGRYnn1JnD3NEYjCxyc6alL6ZMkzms
	 NH9cre8U38fH/oOR1lVhngG3ukofDbQEco3/mxDnZQJrtruExjalmVAXx1m9ZHP0FfqU2
	 grJNdRpWt8qHiP121w6cGyKNX9umNuNk2Mq9ksvEH963EKHH/LbTKgvDkYKYV32UJ63pS
	 N2wGpddqC7/L9OWXpJ/L0id7z3zeqxtDSx5H9VOigPBpKvBgOVQmwDiTr/p6zx3NrDgDC
	 YWAn6+YoAlZaBisrIF8wavmYHZhJug67g9fLU2BRnYjGFXq57GO8pBAf48T0xlKkP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EOq/rjuwXSL04fz1zFNMiIQCowIgkAygxxUisQsDHaU=;
	b=bfDfkanDyA9hmNIQRL4gwUg1EziH1ohCUkgondrsYxcKYVeo0no/VRvFcGWKauwzZmKV
	 1p56lqK8QtTm8PJCrAtuoUBbgwFVcBq69dc4xHgamRZH6LeGeJebRf63xNs9jwYAObzFE
	 JoPI4NZqjekR/lDpKxdPi92FO4PZb4UH+Wpk5aumXKAd5h2GCLkmSYXRj7U1CCLtKqeyw
	 RuO/u/coVmyoyfNOUK+waaQze71jQxAoRHvEazdBOG9dut6RYoUzUyZM+Je3QpXKMWPvj
	 9hCtJSv3+pvfgYOkkby4N4FSDdzJrGwmfvqCCeOlo8DbU6ISSw7tQpINoH2BrbKV3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUS29Ze9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0691606A31A;
	Mon, 21 Dec 2026 15:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CUS29Ze9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6C6C1F000D9;
	Mon, 21 Dec 2026 15:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868493;
	bh=EOq/rjuwXSL04fz1zFNMiIQCowIgkAygxxUisQsDHaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CUS29Ze9JJGZP/brv4cKW2coJ3SMALKs+14bs+nRnhDfjymZyb2/S/v0Qc68RRyy4
	 Mc5Zjiipw9Q1e9wgCklssG3rBVPZB+jC+js9IUjT16ocfz5geAYLqmTk16Zovg3W+x
	 PpzebSPaP47VBv5xvhBeYo8OyFM8pvh0hMtH4oJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 002/359] gpiolib: acpi: Hold gpio_device reference in acpi_dev_gpio_irq_wake_get_by()
Date: Mon, 21 Dec 2026 16:48:22 +0100
Message-ID: <20261221155106.056260347@linuxfoundation.org>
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
@@ -1027,10 +1027,17 @@ int acpi_dev_gpio_irq_wake_get_by(struct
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
@@ -102,7 +102,7 @@ static LIST_HEAD(gpio_devices);
 /* Protects the GPIO device list against concurrent modifications. */
 static DEFINE_MUTEX(gpio_devices_lock);
 /* Ensures coherence during read-only accesses to the list of GPIO devices. */
-DEFINE_STATIC_SRCU(gpio_devices_srcu);
+DEFINE_SRCU(gpio_devices_srcu);
 
 const char *const gpio_suffixes[] = { "gpios", "gpio", NULL };
 
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -283,6 +283,8 @@ int gpiochip_get_ngpios(struct gpio_chip
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
 
+extern struct srcu_struct gpio_devices_srcu;
+
 /* With descriptor prefix */
 
 #define __gpiod_pr(level, desc, fmt, ...) \


