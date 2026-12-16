Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443349;
	b=nfJLIidkNczF18USyZ3/ZfVOBdgXeyZV2/X5GUq9KJ8dzDSin17BU8lPV++QcR0UHJ1c
	 EcpsY+Z3lVxjXaemprLItoeVL7R3kXupXAAiQY6CT5gx9grr1Q+FjLfH89nsNqcmFnzIt
	 zAWPDJud8CHTeKtzrEF5TAI1ui3jMC00ezz/Zm1qeA4BW5ms+VGZYQvRbKVbkel7Loqtg
	 36sjMRVqKbGWBoc82jRY7XHMzE6CckAjIO9szwQynCvELgfRipAI6EufW1hseWpbhCxB6
	 NRxxGHjNz1mhvKjzhdN73b814xY5NXEr/czR7hSSE4op1/oVE1kLAcVidQlA3rUqFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IqNKPGxVQDMYI6wW3ohE6dPwh1iu3v5JQDSy94Xyg9c=;
	b=HpHV5SrY6Hljps4LTKwKMMlkjFiVFrVqB4AvzlppuIMYRQZYp/FelUlC2gFAZjsbFXwG
	 iDGdgoX3EiL4ov0JjEyXHHXX9VjW4jRxU+Atz5FPDb8/iHqM0feP8Fd3LyvF0kF5+tbla
	 KUFlpIpbWNoj9RsMkESvndUiuqreQFNH4R3WjYY9gjfxilO1pONstkDiz+bE56sNBQNAK
	 EBAbERBErZRvOQ7sCy3didIRrcziXODvgRgH+uXJ4eAXop1ZaPQ3oLuOlTzc+zE3rkXa6
	 0RSWnAmo9/l0HeZR6c7wgJclwdX2cXok77fbHq+ZpnTWK4J+melYReo5zSoO6srGDNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UoIogoQh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC679606A322;
	Wed, 16 Dec 2026 17:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UoIogoQh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBA91F00936;
	Wed, 16 Dec 2026 17:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443349;
	bh=IqNKPGxVQDMYI6wW3ohE6dPwh1iu3v5JQDSy94Xyg9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UoIogoQhUIgPOz0LvZrdVs81S6TQR//PHTqGkrXyXrQUYajHCqdJi9/BW/dzFEXGK
	 EhDt0Gk+RDQsAlK9q1Ax552ZwDw1iarTD3Tjh/O6C0F8eiwigHmkzv2CKaQohZG+ir
	 jwb8RQQtfGmGOle/xs2w9+8bxZc0vcXYY3eEqgyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 353/631] gpio: tps6586x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:48:49 +0100
Message-ID: <20261216145303.475671811@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
 


