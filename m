Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441488;
	b=4Cn5WYAB0paCYswgcMak+yyyRpWmmviHukVt4dTSzZ6kQ9u9tb5Ku3Z7naajX/ZoVWES
	 1/nvReAo30ZB3Xn/EyuGFfmEwaBH5CMzles5+LjYXblA7Equ1GonQKMJHn+HYOpYXxdbi
	 V7OrmjrpA0ht/mJqD8xWnqApuHGT0KYXYFdyPG3SAGyJb7jRAPOTcpsN5SC2J3H0D3olL
	 DTUzHP+EeAjWaEN18jmTf1Wd7gTCMzWdrXxV8+W3e0ifiJ24qp9ZoRi70PZEnZa0Ejfg+
	 gueYwQY6gsmDMbooch2EgyY7r2ITUTuwN8EArCVP3s8GdYCjgbbvyBk4rSict7uYgOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaBTnindnP0r+ykDZLaThOQkoGN5/MPJ7bDwdNdIMrY=;
	b=ZnfHbD4CRWDTtJ+4goaZUD6GkJIKjZHlqY+fFo9MB1B+XI57O4ChwzqGslYVAFwiEJaU
	 0zBp+fwoTihXq3Z5RSEcc/xXf8zB8vqov6Z3n2EFxt8qBoV0riATeTr7zai153dRFQtEW
	 lSq61yrLNDLDIG+ooi4NBHtImIGOQw4htmYcEqlRTXt8TWV6kk9jl5DmCp5dzbTvjt1wd
	 f6GEqUa7qiLEq/qBG+vInSLicpmfHCtm2568g0Va+XHlp0WAKVdi5YfVfqLPfIktL90kE
	 r/YalnLvI9IrTGQUINjUdiWVZmaIvPMZKUROlKDRFZmCWH1j0e5KTlUp4jrH0dvgrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="JjQuAPJ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44584606A31D;
	Wed, 16 Dec 2026 17:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JjQuAPJ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980001F00936;
	Wed, 16 Dec 2026 17:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441488;
	bh=oaBTnindnP0r+ykDZLaThOQkoGN5/MPJ7bDwdNdIMrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JjQuAPJ/PxCuXEICuDb+TNcO2KFmT3bAd6Jxgq/qYxZ266qwnja4nm39lXZI35NOn
	 dYC81uhJs9GXr90KI3I9WvXwxCohr/hfUAhIMaMNMbt3gYv4xtWTWuXEaxCjzwjG3Y
	 BN4//cxNRUCIRtRUqj314Md+rselrpeDFDTCnX3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 443/747] gpio: twl6040: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:48:33 +0100
Message-ID: <20261216145318.064415532@linuxfoundation.org>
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

commit c34e9d5ef37bc50fd37dbb4667c6314140ce8336 upstream.

gpo_twl6040_probe() attaches the parent MFD device's firmware node to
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
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-4-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-twl6040.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpio-twl6040.c
+++ b/drivers/gpio/gpio-twl6040.c
@@ -80,8 +80,6 @@ static int gpo_twl6040_probe(struct plat
 	struct twl6040 *twl6040 = dev_get_drvdata(twl6040_core_dev);
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	twl6040gpo_chip.base = -1;
 
 	if (twl6040_get_revid(twl6040) < TWL6041_REV_ES2_0)
@@ -90,6 +88,7 @@ static int gpo_twl6040_probe(struct plat
 		twl6040gpo_chip.ngpio = 1; /* twl6041 have 1 GPO */
 
 	twl6040gpo_chip.parent = &pdev->dev;
+	twl6040gpo_chip.fwnode = dev_fwnode(twl6040_core_dev);
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &twl6040gpo_chip, NULL);
 	if (ret < 0) {


