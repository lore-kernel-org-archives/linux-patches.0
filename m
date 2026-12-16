Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436517;
	b=0RXBo2jve24MYBKMWQO5uOlEc+NQ2GZW0EP+mL6XxoFLRDDkRy8tY0xEegJxGlLM7aS+
	 yQN87z8leLznrHIEGidc9yUCVMq9cgOfTk4qHl9gUZ7g7Hl8NDMmgqpY3Uhs0Ve8U+K1+
	 tejnVusVa32my9LuCtXoAAgvTyeVU9lp7VkqqwUhR27Kp7uhV5gZ0WiygHRqYQfi7cE4b
	 +F3ob9vRJYQIujjPgI/qmO72KBKi+LYCEF2PvBk2J8wFSoUZqXVx5VNpf+hq8JYZG4PA5
	 +2KrYghHnGf3UrV3ZH7/LSaduE/79iqLZl9U9o+IIRbeUNKaTRQzQZdPSZiAKBtrt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RPtxXSAvBtFIhPEfFpRV4I1IgQeVnf2iB/DSHyukpGY=;
	b=GuyLgoH5qqhqImY7RfxPY92KRH+07sQDWonJr8eoANtlxUQFOoYt6Tk2H9xPUwiXliOd
	 xdyqF5h2gHKQhcOTzbdiV1FivM7C5CzjumA8lOM/t8zBuuzbmSMMMWeLZ2dHrssPKwTxC
	 jJY3TPB+kGq0GU5KBEmnglkvEXIKtM23lW95GgVRdHY0Wb0OzMijUWc8YBM7zWP3ZTiif
	 04XtUmvmTogkvVFTi1pfSpFZEiGf9ejsxk0LD81DMNNQnrkbf3vG2tV5+GpgFb/hOrap6
	 0ZAywUhM7gTauk+RHCik3+liYWQsI4HlQ451RiM68Pukp+GGBcaEDXYUPVecDk8OVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYzzEdYO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDC8606A326;
	Wed, 16 Dec 2026 15:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UYzzEdYO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2BC1F00936;
	Wed, 16 Dec 2026 15:55:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436517;
	bh=RPtxXSAvBtFIhPEfFpRV4I1IgQeVnf2iB/DSHyukpGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UYzzEdYOtow0FnFvOA6Shsh9abcGqLeWInFUXaa74PIBXZW91aUEX9fU6qzgJmaRS
	 T3rbTllnJGCtKtv3mZTjn77LlUvwAqMNZ/tNNf6lbSLThWy8gRFD6GmGF8edIbo8bK
	 zKPIlkuh5rTRRwZ/4bSzX2bRfGaroaRsxi03xAHA=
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
Subject: [PATCH 7.3 1084/1124] gpio: arizona: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:53:45 +0100
Message-ID: <20261216145409.971143524@linuxfoundation.org>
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
[ sashal: Adjusted context because arizona_gpio_probe() still uses devm_kzalloc() instead of devm_kzalloc_obj(). ]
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


