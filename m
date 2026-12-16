Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445022;
	b=EJc1d/4fe4mmxRkqZYegdM1G5Id2RFhgXEJsu83+sxwKQPjlK/7juagJz7Mf6KZ1MpNF
	 Dl/K8ZoyMSSWAJ8EMZ7to/sgMexC2CvhE3eRddlLfb/Kd6iZlGOEmYZY5nJEZjd7Q/IH3
	 3kC/G+wfnIayR24wGXwtT+HfV6VjstvywGJtvWTOEKBrFFUDU1bGUV+Q/FxmNM+Clsfbi
	 8xNyDBDPuleiPWIbrNO7zWI6ghrPqlem50ptA4A7o7KG43tnwcXsp+MTZnBG/XTKehD3x
	 0VPKw/lJ7GGXsVWurNqp23swdVo7Lk353amL9bfvo8frvFnuveOfj4Hcc2JoJFeCOvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LkJEZkhExFd0kBygUVAxppiDRgbXYqbPVxPjsVS0aLc=;
	b=Y7mkW5VjEKXCZqa6SAwoEyriCGUrduycOtuoYIKR9nkrtGW1hw3F1ZUKF4x6g9OkglWU
	 hVxgpige5M2Ec8zj9yPKF8UoF1DRGdZXOmSZ9u+Ezhz/zui14UnXoetaKx8u/TZJj9K30
	 +wWPLwPNVLDvMUWEzuDz8Mcb4HuvsxdqJy4628VjNDhrKejXDCV8xg3+BCEoMOs6gATgs
	 hTR+CWjgD/mdSGTM5MHNbO1qnukYOSqOQWvklLpRZcGJOgBkg+S5NF9qpY3ggZqIqaZwL
	 c6aNK81ZFGWOt3sSUYbT4UJmgFUOuXOukqqcY5c6Nv6Q7Ucc3e7Swdv4JM7LikGmveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qTmUw01Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A3A606A339;
	Wed, 16 Dec 2026 18:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qTmUw01Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AF8A1F01562;
	Wed, 16 Dec 2026 18:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445022;
	bh=LkJEZkhExFd0kBygUVAxppiDRgbXYqbPVxPjsVS0aLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qTmUw01Q+HpbsC4rjFDCK8bgjyEX6bmM/Ilwr0LEyB6+mbr2ntix3/EfQWB/YsWJu
	 65B1Xo0Q7aKnxc1QgkRY9P9p1eOxtB3UXsisThzQg6n/M0Tm3eXuYCxeB8HVBjBc6+
	 nufmo/sIO6epo72VlsTNLM8uEm2gatbfu7IrN9Mg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 314/540] gpio: tps6586x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:49:31 +0100
Message-ID: <20261216145254.928916970@linuxfoundation.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

commit 50bba14282a4310dee292d6d915454bac4a94825 upstream.

tps6586x_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent. This avoids
mutating the registered platform device during probe, preventing
re-probe reference leaks and platform_device_set_fwnode() warnings on
software or secondary nodes while remaining backportable to older stable
kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-2-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-tps6586x.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpio-tps6586x.c
+++ b/drivers/gpio/gpio-tps6586x.c
@@ -77,8 +77,6 @@ static int tps6586x_gpio_probe(struct pl
 	struct tps6586x_platform_data *pdata;
 	struct tps6586x_gpio *tps6586x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pdata = dev_get_platdata(pdev->dev.parent);
 	tps6586x_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps6586x_gpio), GFP_KERNEL);
@@ -90,6 +88,7 @@ static int tps6586x_gpio_probe(struct pl
 	tps6586x_gpio->gpio_chip.owner = THIS_MODULE;
 	tps6586x_gpio->gpio_chip.label = pdev->name;
 	tps6586x_gpio->gpio_chip.parent = &pdev->dev;
+	tps6586x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	tps6586x_gpio->gpio_chip.ngpio = 4;
 	tps6586x_gpio->gpio_chip.can_sleep = true;
 


