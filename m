Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441485;
	b=HJEFipuoCX/HmjnwCmHsTTlDtL9CvD6ZSs8+xLadgPDqoLqzKtxwY0AMGUYbYzqsQvHi
	 Vblt2EtnDqi/42d2EuWwNjb1AiumAHe3PgHYntl0MvaxQconbE2qCRwn7L/9O+yIspUp2
	 Ws7B5eiCUzEhhjuxpkWtHsTWFCExRdilzLp5UsVRYIGjwiEW88rmW/8UUUbcYhXaBsxdj
	 1rky1K3ciZ3z4oCr1tFUjWeIxdZdcYJCytxdPCqGzzDcr2C4Bqv92uIkYQd2N0UkNcfhx
	 W+56/rpDmTbhIfR0slMiNxu+HWm3PlIC2usQmlTPhxbum255UHhwnGMQgsu7N7UE0rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWyzwvEq/PmQwDwfX6MDpV2ha/Y7ZmyuMio9UX7f2JQ=;
	b=AIa0t2pZd9KWnZAcRYiiyZHDgmTuv6A/J3mXdVRB5f1lUe61/7dzQR5OMD4kSnfwFLug
	 cvjL2uvMScXYY71lZuf+0XAUtlAi6XvdkGN9JVvGX0R+AUs2N/4rU9bqcbuFbevgQ83j6
	 2y0XPfGcEjg5D1R2bGAjbTiwYYPvQKTnr91R2gNi54+7M6tKEZJ7D/vxY6fL22f0njRhX
	 cqTltnusAfebpzgRdArw9XNeBpxCsbiTwU6Vm2uqkjfb/HjFgufx8+mrYGupLQ1+h9T68
	 zBbDy9mJi8pTTnmyzUKbwu8DuAU2wmBG/Frg7O0sBwny6Iy+88Sn58YU7Fi27D/1m/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fb3Dm3x1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8287A606A321;
	Wed, 16 Dec 2026 17:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fb3Dm3x1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2C51F00936;
	Wed, 16 Dec 2026 17:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441485;
	bh=gWyzwvEq/PmQwDwfX6MDpV2ha/Y7ZmyuMio9UX7f2JQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fb3Dm3x18QA+/xIpNgq+04m0KU37vyDYfUZ4C0YuAiXiF9XPjoFUo9/70w6MFRAQQ
	 g4YDX9b33Adg06UL3aePGellcBKD8PMLKbZskztTLEtMrquR3fFlrEP0Z5fd7NaaQl
	 +VeYAChQ3daxsxDPiiP0OirErUJ9H673R3/RKLNE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Benson Leung <bleung@chromium.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 442/747] gpio: cros-ec: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:48:32 +0100
Message-ID: <20261216145318.034898731@linuxfoundation.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

commit f4ee27857a15981315d22368eada361cc21a988e upstream.

cros_ec_gpio_probe() attaches the underlying EC protocol device's
firmware node to the child platform device using device_set_node()
without taking a reference. On teardown, platform_device_release() drops
a firmware node reference and removes any attached software node,
underflowing the protocol device's reference count and prematurely
tearing down an attached software node.

Take a reference with fwnode_handle_get() when attaching the protocol
device's firmware node if the platform device does not already have one,
and register cros_ec_gpio_put_fwnode() via devm_add_action_or_reset()
before devm_gpiochip_add_data() to clear the platform device's node and
drop the reference. Because devres runs in LIFO order, the GPIO chip and
acpi_gpiochip_remove() on the parent device finish before the node is
cleared, and device_del() unbinds the driver before
device_platform_notify_remove() and platform_device_release().

This preserves ACPI companion attachment for acpi_gpiochip_add(), which
inspects the parent device while cros-ec-dev does not propagate it,
while gpio_chip.fwnode is also assigned explicitly.

Fixes: f837fe1bffe6 ("gpio: Add ChromeOS EC GPIO driver")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Benson Leung <bleung@chromium.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-6-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-cros-ec.c |   26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

--- a/drivers/gpio/gpio-cros-ec.c
+++ b/drivers/gpio/gpio-cros-ec.c
@@ -159,18 +159,39 @@ static int cros_ec_gpio_ngpios(struct cr
 	return response.get_count.val;
 }
 
+static void cros_ec_gpio_put_fwnode(void *data)
+{
+	struct device *dev = data;
+	struct fwnode_handle *fwnode = dev_fwnode(dev);
+
+	device_set_node(dev, NULL);
+	fwnode_handle_put(fwnode);
+}
+
 static int cros_ec_gpio_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct device *parent = dev->parent;
 	struct cros_ec_dev *ec_dev = dev_get_drvdata(parent);
 	struct cros_ec_device *cros_ec = ec_dev->ec_dev;
+	struct fwnode_handle *fwnode = dev_fwnode(cros_ec->dev);
 	struct gpio_chip *gc;
 	int ngpios;
 	int ret;
 
-	/* Use the fwnode from the protocol device, e.g. cros-ec-spi */
-	device_set_node(dev, dev_fwnode(cros_ec->dev));
+	if (!dev_fwnode(dev) && fwnode) {
+		/*
+		 * Use the fwnode from the protocol device, e.g. cros-ec-spi,
+		 * so acpi_gpiochip_add() sees its ACPI companion. Clear it on
+		 * unbind so platform_device_release() does not drop a parent
+		 * reference or tear down a shared software node.
+		 */
+		device_set_node(dev, fwnode_handle_get(fwnode));
+		ret = devm_add_action_or_reset(dev, cros_ec_gpio_put_fwnode,
+					       dev);
+		if (ret)
+			return ret;
+	}
 
 	ngpios = cros_ec_gpio_ngpios(cros_ec);
 	if (ngpios < 0) {
@@ -184,6 +205,7 @@ static int cros_ec_gpio_probe(struct pla
 
 	gc->ngpio = ngpios;
 	gc->parent = dev;
+	gc->fwnode = fwnode;
 	ret = cros_ec_gpio_init_names(cros_ec, gc);
 	if (ret)
 		return ret;


