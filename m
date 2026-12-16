Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435149;
	b=GRyjaKKbGmPHxgIK+2RhjwRgcDakTLv4AEayh1CUNUdKItQ1f2HW32/I5rAeR+IJPM3r
	 rJyT+/QkNE8/pLpycwZ7VbcR/ZghixnvjNYx6+UokjFvD48vwrTRG0B8EbtoBv9MnP9Xi
	 Mv/c1a2NRC/vG0lz7OYdVU6nfBGxOcvZ7t3+0Ung0hEEfP/kan76R6l1Lr71Z07BLynhe
	 m+fi8CdV4j/AYdlOv71AZobAzlF6z3RKk/5Rz0lGkEsGg+nIIPOEb3SkPV6tKKT5J4kGa
	 uz0DQ1t5eCyliuFkEdIXqrQQglDXidvFKUf3LxuiZR4ixMf8usQ5ruanlnLXa+Oapig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kyHwCzhORFnnP0wyhRzfmsg1su7gCSY+JAG3GeA/7gQ=;
	b=QxEEzeOOVcUgfSmE4ouNBYzta1JEulfcqz7T5LrUjZnRwJQPLpMUlQKAjcIKD56OvY5X
	 2tw6XoqEgyMy+TOWi7bPqMRPwhEHfqC37Az+74jD0lURIhP2plxCas2gC353e2vNVHf9L
	 Vk5N1jlojOuNkLRQnEZQRbt2p4FuQjQJ30Trdr3n7xTDtrl1aIVuMz+9JMYKNxRAU6gmI
	 bxPFLZHIlOjdN4CgmvhSpLvz//EhBeR/iVRBNZxNeLnJZFW/a2QF5TY07aLPdt7uSrBgg
	 2ELVyH2Tmn/wUvGyiHa4gfxGnJIXd2jnsGjwFWOebaVs4Cqd1TTCLw8Y6oy2cMWA0VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VSHFqGg7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11116606A326;
	Wed, 16 Dec 2026 15:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VSHFqGg7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3037E1F00936;
	Wed, 16 Dec 2026 15:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435148;
	bh=kyHwCzhORFnnP0wyhRzfmsg1su7gCSY+JAG3GeA/7gQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VSHFqGg7V78+T9NQMbQYxaZEySWPZmxQc3N9UH4z0/OHBezU713FPSUN1Dw8+Te5R
	 pH7lasLsFPfbluOkY0c+iymlHnQnmD3QZYQsumtceSEW9NVu3r58EF4BNSyxKWHAJp
	 x/lni0bgu6jjYavh0nNZoOBixm/G2mcKG4ZghbIQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0597/1124] gpio: tps6586x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:45:38 +0100
Message-ID: <20261216145357.569421908@linuxfoundation.org>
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
@@ -80,8 +80,6 @@ static int tps6586x_gpio_probe(struct pl
 	struct tps6586x_platform_data *pdata;
 	struct tps6586x_gpio *tps6586x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pdata = dev_get_platdata(pdev->dev.parent);
 	tps6586x_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps6586x_gpio), GFP_KERNEL);
@@ -93,6 +91,7 @@ static int tps6586x_gpio_probe(struct pl
 	tps6586x_gpio->gpio_chip.owner = THIS_MODULE;
 	tps6586x_gpio->gpio_chip.label = pdev->name;
 	tps6586x_gpio->gpio_chip.parent = &pdev->dev;
+	tps6586x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	tps6586x_gpio->gpio_chip.ngpio = 4;
 	tps6586x_gpio->gpio_chip.can_sleep = true;
 


