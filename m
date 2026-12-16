Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441491;
	b=RUf7Hskblg9vxhNCBSDqV4Olw0bUZawD5F1WndUJkFt+/V33cxz5ojOtoUzRFQfUogeH
	 WlZhH/3h61KWxtAkVfkTe+1BpkX30yMI65GqZmKC5NigGPfbpd7qJdi5fWvAmloEY6PKA
	 PSAF9lXJV4D/IKu3DpTztYl7iq1HpsP2VOant6taaXRPvThghbgYbdyfv/a6ZkMIN7k4X
	 Sc2rlcL9zq4pNcCeynnuqjvBtVuICQpOi/s7dhUSdJksHmN5ingX3ypWezF6otzv1UiPT
	 SLGBucu/VaGbJJEzFIQQRMwtowpxgkki5hkgR/Wo0vqCtmM/m/QArEF1QMzo1rtSQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QM6G5qDcLmcEhj12ymZedI0UiAJ/OnyvSXVc3bYwxEI=;
	b=zucjgTSuCsvpqi3ue8qoCcOkXkQeb3OGOOuhNXsLsIuo6OTt2RE39ojlMTUcfYwsx9IN
	 w9FkKH3ihUUIGvo/thTmB+Gw5bVTPftEDimEsjGAF5ds7AM2oK5kl+HzhexpEbTbnPCpp
	 edmQmKzZsDyzEkjeN01RiGqcA9cN2RIzEVoFODByhkrG4/7hZYB6RG5RvtpxhCSS1wLqk
	 DggqTGK+RK24phC+izE4c7quETWKipAdkgS0uZ/Hyi8hYWWev2avAGiZ2AntrxllQlDci
	 C7sPhrh2jJiqkq0O91E7+1qthdbhP/K+eptK8lqyafqVwiNnjsYcbiclntSZy5PrTrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P47Y0haS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7E2606A321;
	Wed, 16 Dec 2026 17:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P47Y0haS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E1B41F00936;
	Wed, 16 Dec 2026 17:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441491;
	bh=QM6G5qDcLmcEhj12ymZedI0UiAJ/OnyvSXVc3bYwxEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P47Y0haSkCXOO7lMyXyBh0okLkVi9aj1QxeOe3VdmLSXwVksfASTbBWpzPMIlPXmN
	 uhf2NE2O1sdmGRSMs+xc1Yl7Svsq7jXUyYv3RS3F6INSy4QrTqrLIiRle8Uo3IiZW+
	 Qe2IGq4fqhNbknlcRBAM9BQniQkgwulxwcCI/UwA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 444/747] gpio: tps6586x: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:48:34 +0100
Message-ID: <20261216145318.090971457@linuxfoundation.org>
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
 


