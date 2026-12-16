Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440045;
	b=kpdugzUbtEmyhchDNJhCAEc68w232jhFJtMFHcBX0tEu5mQV4v3fjHGsp/NIL7aSI3Q0
	 QdvZobjJM2XrfFHYcwk1hAX4L6bTgP8PA+wyU1XxyaYYJRry0GVC8WvjniZn1h3vbNrUU
	 yOoT1VxUTYUzKbj6oAD2RWrA0B6RQ3zIXXo5DwRMl1W58vgdFcr7N8NMJ7va9cufGp1rs
	 0iwSD9A5k29KjevifRqf6vPgnS4NPh2XBXJiqbcdJLnXiaxNb7yd0vRhRf6RhDlby9u8z
	 O/wUCdljO/b1irDq6jne3OJLlhhlB+yVzwNMuiZ/G50RPufrWG+39NqtkdzauDx7ROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V+9ugYC4M2oGJ3EMzuMuJT3rq12dktkzuoY+WaMHakE=;
	b=4FPLgp+3BSY2bpcla7Rrndq80J9I6VEXyAYaVljziEGqmLvBy6oDHC7Xfg7nf99ijW6t
	 RDcpJdmdaLjS+bEfHr+tLvF04ortcgam2XP3AsfboPsITm/vHbOY5yWQthUViXEt/qISQ
	 c5bheNOxKVdHjHJCPxCj+9rVd06ow1MV7X7/zBs80CNahzo+m7yo9jbszcYZMjQLwUtzA
	 jUrnD8QhtLkqOshhmlImD+Mry6lQgFLa28KL+kICqVPuluWsFwcN3Am4d905QCuyKK1Ok
	 mkSJ/73Cb/0M1rB5sT31V08DXbY0P4KmoEMyeu0mjMIQhWlO+pskbYdFipa6iQU4XNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ch5lo/OP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCF7606A31D;
	Wed, 16 Dec 2026 16:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ch5lo/OP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A686A1F00936;
	Wed, 16 Dec 2026 16:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440045;
	bh=V+9ugYC4M2oGJ3EMzuMuJT3rq12dktkzuoY+WaMHakE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ch5lo/OPyYayZl+ndsJAkhDcUY0Xm103jeKQ1Frcy+ypI88Pfq6egodyB+Rknjjud
	 Edl8gCYR+jLwxXpPkqn3qM3vzFt8WxacSRg9Dt/Z7uDpupYYLFKuap+w5z1nSiy43d
	 czKWLweqGYTs89pjzo+uAinAaGRR7xzOzUkg1BUs=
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
Subject: [PATCH 6.18 912/986] gpio: arizona: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:52:51 +0100
Message-ID: <20261216145350.832848589@linuxfoundation.org>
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

[ Upstream commit 8edce2e7f1d290d35a51655346ac688586626085 ]

arizona_gpio_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Pass the parent device's firmware node directly via gpio_chip.fwnode
while keeping the platform device as the GPIO chip parent for runtime
PM. This avoids mutating the registered platform device during probe,
preventing re-probe reference leaks and platform_device_set_fwnode()
warnings on software or secondary nodes while remaining backportable to
older stable kernels.

Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Reviewed-by: Tzung-Bi Shih <tzungbi@kernel.org>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Link: https://patch.msgid.link/20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Adjusted context for devm_kzalloc() instead of devm_kzalloc_obj(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-arizona.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/gpio/gpio-arizona.c
+++ b/drivers/gpio/gpio-arizona.c
@@ -153,8 +153,6 @@ static int arizona_gpio_probe(struct pla
 	struct arizona_gpio *arizona_gpio;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	arizona_gpio = devm_kzalloc(&pdev->dev, sizeof(*arizona_gpio),
 				    GFP_KERNEL);
 	if (!arizona_gpio)
@@ -163,6 +161,7 @@ static int arizona_gpio_probe(struct pla
 	arizona_gpio->arizona = arizona;
 	arizona_gpio->gpio_chip = template_chip;
 	arizona_gpio->gpio_chip.parent = &pdev->dev;
+	arizona_gpio->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	switch (arizona->type) {
 	case WM5102:


