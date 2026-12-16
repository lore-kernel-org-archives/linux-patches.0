Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436515;
	b=TM4i7I2eixkJ77Nx/FLSd0HIjsflWL2dEWxC5cZbUbXdpZbFqBwSFiodhb8w9PLJuI05
	 hwt5TA8XT/hchtMIr2dRi2zdZelGddtoBoT3IXVAFCeaoW5xTXu6bHIL06E5T+XGCHxT1
	 kmyY5OprnvlMH5nbJz02wHuGPj781R2FRvJ7PKVPOa0dN+dUzN42w9bdEf1Dqz1HHVo2z
	 0kRoNiTPY5hG/CuhPN9MAgqE3gILSG4E6WWav6ZmIvdXksAC5zdN3Wl7n4RxkQKxmsjjD
	 oEx3MC200uMfMV71GqlbaELqCBWYOkCyOJQDCxmr/buSyks5SApQsYKjzkggBdw9GkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B1kCW/CyJ4oH8RTMRGTJmx23RJZ5sBD5N4brgIjXLnw=;
	b=fyupQxqKBoaYzne861rR71HZg3ivfaOeiSlNF23v/ut4PY1IknWPGjm5XbSKToc8s8FV
	 dnElLrbyuaEdUdwtSoooMcbwkzzMDjkFnlCHNo1J3eJHpCDJRQV+GDpMwJa/o7dP3eoG1
	 46mrBdnlIcpOLefFomLJ6gj1keC+y2Pi0kZPlg88QExuoyN41qePaHNidwaSwKboYz1ZT
	 a6p+c1Kcqvh9zKtFZNfk3mzeR52HxK//fLduYPrxR19tnoixfLLhgw71A8zNikkIVNfpU
	 3SWgKLteUC5Q0AijvZbT1dHGoG94wq+e+UtVIid+zMCmQlS+xoa+o5IEPdvgxlnKgqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TFBD8ftO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAAF606A338;
	Wed, 16 Dec 2026 15:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TFBD8ftO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D3E41F00936;
	Wed, 16 Dec 2026 15:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436514;
	bh=B1kCW/CyJ4oH8RTMRGTJmx23RJZ5sBD5N4brgIjXLnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFBD8ftOPBeCIiVgVkJd/qOppIio6jVKLFrgwb17SuRG5/jKxLnlLUeTBcTtkfl8x
	 VjftmIfnnwSWutyM+jSbIz+lCAow6vcRjvW02zDJJLUTHzRgbBnTo4/JLrx/hn//eb
	 W8VmfRVikQXSsBwqvlZPT67XMX3eskeXNkr0N75A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1083/1124] gpio: tps65910: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:53:44 +0100
Message-ID: <20261216145409.944351615@linuxfoundation.org>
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
[ sashal: Adjusted context to retain devm_kzalloc() instead of devm_kzalloc_obj(). ]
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


