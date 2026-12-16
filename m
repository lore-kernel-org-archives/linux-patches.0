Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440040;
	b=Fi2YTeLVMVHq7M/zxrb10h48NxegIkKXXONnoncVKkVNuPDKU8cmyw6XywI0U+LPvAQv
	 aqAtlciNX1gv/74zpDNmRbk5moNScVRNRodSOpwX4O390IZIO1zjA/knkL2ASN3waEg9p
	 RgnaGsezKqqSl9tW7s5LXB434YLgKNW7YNUyErvdQSxcUCF80SwbLL78YSP0+dkPwS23w
	 mzkesBg/f74/l4NYecyzVMrsbBeuZ7IG+SmG/XwJKk6Ygff9bKJ+7jMWAt1CrOCuI+gJr
	 lOj++jUnqF+eFKCiT/xXc4SmsvqDMPo9tgshGfSNuhXUdcTJ8quw5nSt+B8h4YG4e+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hc/dFpFH8epbj1kyvo4Ct9Iyc4dNHYThNEQD9ooZBNc=;
	b=QRZUNE1J0Y5W4ZHvbPElr5csK+AmhGgomDto00Xq2DZMlXDQQUJUea/E4Q4QJpPsy9Qx
	 5zk7qEP59cvieQjQv14ebAe7CYer1e+u+M5ik3JU0/KToCdN55Xk6/NVOFf3HXKDIEDHe
	 GBLmgip2m1WVsN1WRDFlXVrvKUjYpUoUBJKKivEjML7DiUVqkuVn5RQNi5SX0FvtCLOnH
	 loy+se/aSw20TCYRmbrJVhDQPrBQP3WeImPFnfg/sWuMI2TKEYVLwgmst+OjTZFuX61h7
	 7rpUm56tcIBNYm4dpV8ON80Errp1C16TucEYxjC/cuAKFswlpnGYJJg2VfWlP5S4f3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JOqHCws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD66606A31D;
	Wed, 16 Dec 2026 16:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0JOqHCws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4562B1F00936;
	Wed, 16 Dec 2026 16:53:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440039;
	bh=hc/dFpFH8epbj1kyvo4Ct9Iyc4dNHYThNEQD9ooZBNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0JOqHCwsRr0ok02p0Egl674xWTRnYC8QnVSnkc3bu4qAZgUjkrDTeljSPvBP2W0s/
	 PvYTZ16uVuoDBE2HMZHgOH+X+4drZ/g/RifdcufeOlMIn/z0lpelCUJkMKYxhsJ8DI
	 6Y3vl1own4qdi4NmYd3tU1a37cEkV8osU1vul5DI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 910/986] gpio: wm831x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:52:49 +0100
Message-ID: <20261216145350.783909479@linuxfoundation.org>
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

[ Upstream commit 6c1b116560b1173598d32418526df872fc77c861 ]

wm831x_gpio_probe() attaches the parent MFD device's firmware node to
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
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-wm831x.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpio-wm831x.c
+++ b/drivers/gpio/gpio-wm831x.c
@@ -265,8 +265,6 @@ static int wm831x_gpio_probe(struct plat
 	struct wm831x_pdata *pdata = &wm831x->pdata;
 	struct wm831x_gpio *wm831x_gpio;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	wm831x_gpio = devm_kzalloc(&pdev->dev, sizeof(*wm831x_gpio),
 				   GFP_KERNEL);
 	if (wm831x_gpio == NULL)
@@ -276,6 +274,7 @@ static int wm831x_gpio_probe(struct plat
 	wm831x_gpio->gpio_chip = template_chip;
 	wm831x_gpio->gpio_chip.ngpio = wm831x->num_gpio;
 	wm831x_gpio->gpio_chip.parent = &pdev->dev;
+	wm831x_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	if (pdata && pdata->gpio_base)
 		wm831x_gpio->gpio_chip.base = pdata->gpio_base;
 	else


