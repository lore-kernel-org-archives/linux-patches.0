Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438890;
	b=kjEBUeQYD1EmohGTeXWe5yg5gFH5cMnva6T+fESE2ocVwQDO6IRUMPJ2xKFsUvhSdZR5
	 UoQAU/zcV8gH5wyFuL1c3ynULgZ/0i2k1FXciR6vdhVcHocHD3QkmaY1ayv3oJAD5k1HN
	 qu2+JSXpU+ra9s7JJjfwd9hPsne7Q/MhtfWVMsiBXEQzIQL5qF5n5gxEfNA+8JY4vC0Y8
	 HNStYJRYnE5tuhqMDL+iOvpzAu2XobUQLnBTxqVRxLy4YpugRLeUZpeV7DqjK+QXoTm2e
	 bh72wVRDxDVRw1tJ7vQD1hya3mLLqX3+EURxT1X098uUX8u56hjzNx5L7AMh0rntxVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkLZWGrKbscQ89Y1RerXYH2YWRk01o8rzrsWknkRZ00=;
	b=rwRVzHw+hXFzXrI1SAgtMxtXUQu87b6kgfeu8wB3FtDxgzPkbpaNYS6pUyXzLMruxWWs
	 fmvJUVAy+EyLrijKFGrI3DZ/26mUbGp/dOkMK35MGPiu/dCTb1cFP9IgPp9MADkDuyGMg
	 lweMbHkFOXhnmcRIRwgQH7bkjl0lf/fJu3MM8xfsoCf7HK46gqaKAWUr8Su/JEjCfzWAA
	 gvJsGQECZn6E+VXsgSaIUvA47vYw1gq34Oy7Qo+DAjTtroHmGbLxwY9NHOa3BLjEcX7Gb
	 OhOCg7jtCzt4aRkSL6wnotwTpXFXeydk0pwKVx6LlseX4cBG2AnpYk4vG2Xnap36qkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S9bf6W1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA348606A31D;
	Wed, 16 Dec 2026 16:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S9bf6W1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E7E1F00936;
	Wed, 16 Dec 2026 16:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438890;
	bh=YkLZWGrKbscQ89Y1RerXYH2YWRk01o8rzrsWknkRZ00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S9bf6W1nmwQEFJjbseauyFdvbnbwRIS6xGArQWFAMPqvjdKev+di/uJft+wq361QU
	 jHIjsCnsC+Vaif3a4jDbAiKfSSzhwjLsprrMeSSP+cN/2rbKCosMtvUI35nLdb+ENj
	 6IfENzoxxcP8UlPGqJAo7DN5FO4E3Ki56P0u8rW0=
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
Subject: [PATCH 6.18 502/986] gpio: cros-ec: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:46:01 +0100
Message-ID: <20261216145341.049236862@linuxfoundation.org>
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
@@ -156,18 +156,39 @@ static int cros_ec_gpio_ngpios(struct cr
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
@@ -181,6 +202,7 @@ static int cros_ec_gpio_probe(struct pla
 
 	gc->ngpio = ngpios;
 	gc->parent = dev;
+	gc->fwnode = fwnode;
 	ret = cros_ec_gpio_init_names(cros_ec, gc);
 	if (ret)
 		return ret;


