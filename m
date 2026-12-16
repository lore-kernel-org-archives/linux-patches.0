Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436509;
	b=lZct/LxjsIbFuoSL5tZQRpVIb8tQbb61DbhHsAt5RLucQSDYhYXIVquwnYeV/q9K+74F
	 0xJ6qhN2+tESump/pSJ5zEZuceUdMDvBEdYbQObknDXP7QNbge+zD4hF2iYqI+zboC0qF
	 s5nfuwPGZwjgvGk+hkpncFfdJofIgs1xsupzVEPe7ymQvfKiTACpb7ltRkcmrzDx4DWR/
	 LlYKem9ANHLTnqQzA1Po5iCEMiox73ahuUsIhEuekKaxKeOe84uLVMrkztoUYgnPxMOkI
	 mU4GOb2EKtAcVoSz4CM8RWz1nksXiWamoxAkYwoQhRVAQoXQfDXeZUppVVZoFvZhmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HeaHp0bnhPyqzyV0/FdI48b4EYD6MSdBIaa0MYGdg5c=;
	b=yZZcHw1CI+up7t7ifEfhpi7RWaj7JeQJSSzHYSKe6OoArv5goSgUxqsjGLQHK2RU9l/N
	 VdmcK0/whT/AaqrZADIbWTMP1POOSpgkaXjj2wWO5QnLCHqJhd6yX3F3dBYSNCul0qe0Q
	 JEAwZJcrXzxlrT5ANlCG4VQAqhe0Lha03phPZLjfE4Vu66232+nhNqlCnKUT6YBQztqqC
	 NFafibB/DFle7iioDqXzZiHBnSF+p7hJ4xrwtlb1xK9XhM793b+RrLMfIZfiexMW4Aov8
	 V9H4PHcrjHyOthh7AbRVeRhIm+M2aHeWTZZX/ORVkzyHB4PmiSDlv/ypbkxwJkFbpQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYbFEXFW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762CF606A31D;
	Wed, 16 Dec 2026 15:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uYbFEXFW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05501F00936;
	Wed, 16 Dec 2026 15:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436509;
	bh=HeaHp0bnhPyqzyV0/FdI48b4EYD6MSdBIaa0MYGdg5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uYbFEXFW3nP9I6ddpFt57Mk/w5jxBqz7BDzN4y0uVe7wyGocL4zdaHz2UQ3KoHY49
	 OOM/A03/UZ+e77ojAT9cVJXG9q8xtz+TC+QzM/CgZsBLgMsrpclGKu0b/gycP1uLco
	 GGXUz0JcOcqbjLvdPc7TJVggNz1khVsRGJ6d47EE=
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
Subject: [PATCH 7.3 1082/1124] gpio: wm831x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:53:43 +0100
Message-ID: <20261216145409.916768468@linuxfoundation.org>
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
[ sashal: Adjusted patch context to match the existing devm_kzalloc() call instead of devm_kzalloc_obj(). ]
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


