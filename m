Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440042;
	b=x8QUYgWWBh9YOtjsuF2T0Yy3H5DyJpFczxFVJVHsFZsl0JhRJhIHDpn1XYDAKHAX2hb3
	 c1rudvq7rV986o18PLBJ+vNXo5bGNKnwMb9rDZdfeX9cqg6Mn7L835xo12T826azmlysl
	 CwJGACas2TsFIEnxYlSJQaDveMM8B/hyGLxxdPLh2i67Y8E8C33LCBjZgimCZZExTL9tW
	 35zQeLCOBv4jqOFERDNvLeJLqE1a7endGMfY2u3rqfHjSw4/EVFHEznYdd56dEFZtv/5D
	 gvZfpw82p1YYlM2y78dB/aV1EfQCJ/voqIRUCLfsTVK4RXDT8mCJb3vGwm34LDrWz5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kFZFGhBAUz0Dc46K2JhnGNAHGFn330qj3iplHjytNQU=;
	b=YJbjJdwHlQn8rngG6lErzrZVP/8fe+sz5L1PTfcWAzD79dAK1+p/GufpJdHPGRNO0IeZ
	 fJjyfkaQSot6kriAZ3/VDJhBpMIUlc8Oe+Y4wjrpERhMzlXG+d0iseLHY713RhhDm2BqJ
	 naNKbSzlsZIh9H9ymH1zOPcfxnYbjCDFPKYpR2Qh+sAdt72XmxADPWLIBw4o3b22gFI4Q
	 wek8eWZT3hzWsy+I5Owcgx4QqbIG93sbwknJU5zgvsZ3qPSolD6SKxB2m2Nqdx2nh6k4a
	 H0zYvSIg5cgdWrZYLmlNaGSdbiZTHkm4z9ZHqiq7h4QRXtPswgGvveMjpsOaPKl3smQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwoEuzJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E93F606A31D;
	Wed, 16 Dec 2026 16:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwoEuzJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19DE71F01562;
	Wed, 16 Dec 2026 16:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440042;
	bh=kFZFGhBAUz0Dc46K2JhnGNAHGFn330qj3iplHjytNQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zwoEuzJHQQJo7W2MQug7KJF5CC4cF7X8m5yIRgW5DQs6ul6n31tHgN/XwrQRZXD0m
	 8zpBtn8fLI4sRwtYXOgjHzHJujnch5h6oT5Iz94m3DakglAlE9KX9Fkn0Ks122L6mp
	 tED84rLUjZL1XybEuM15OAjGA1Kqif4OQrAELhNw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 911/986] gpio: tps65910: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:52:50 +0100
Message-ID: <20261216145350.808656386@linuxfoundation.org>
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

[ Upstream commit 00fdbd466ed9d96d7e4b3443cf616e222118bc34 ]

tps65910_gpio_probe() attaches the parent MFD device's firmware node to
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
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-3-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-tps65910.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpio-tps65910.c
+++ b/drivers/gpio/gpio-tps65910.c
@@ -114,8 +114,6 @@ static int tps65910_gpio_probe(struct pl
 	int ret;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	tps65910_gpio = devm_kzalloc(&pdev->dev,
 				sizeof(*tps65910_gpio), GFP_KERNEL);
 	if (!tps65910_gpio)
@@ -142,6 +140,7 @@ static int tps65910_gpio_probe(struct pl
 	tps65910_gpio->gpio_chip.set	= tps65910_gpio_set;
 	tps65910_gpio->gpio_chip.get	= tps65910_gpio_get;
 	tps65910_gpio->gpio_chip.parent = &pdev->dev;
+	tps65910_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	if (pdata && pdata->gpio_base)
 		tps65910_gpio->gpio_chip.base = pdata->gpio_base;


