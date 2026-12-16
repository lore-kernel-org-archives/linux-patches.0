Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438870;
	b=21unPsX3XjfKz4VGPIaesB6QGD3QHWCuLc+COeN40xlxK2KoQXpyHd1XFssJvxJxRmmM
	 ifGO8tO3NkGSWsSdGNVvFHXeBSv6G8CcfBKeUVpPtC3yta2C9tRwbBcGks4C45ARk6cPj
	 45Y3qZyl6ilM3H6xIAx9QpU1WAKZ13RnYt7zunZkPHPD73bZhdh1q0xDbVyF0F2650c05
	 0GD2/qR3pRaOwa3X5OiWRSBa5mBwhRXtRceY6SLUAIwn18LxH1OE9HWmNqIMkiWFiDDua
	 93nxV4XgGwhtQrsiJznAyXMfOA8vSbAR05KP5gWqSr7+NMbcTAMJ4hsl0tfFruiTmqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p1xnohq8/0BgSbELiatREKpnddCFHt6RHzdaQ92ygdY=;
	b=Aqia6aZ7q9GHbjepj5iWIk9j/wKvusWawtXW/LrFMlywQ+MGphaoUk61/XW4zzO+J97n
	 Wdw1XWXN4LwtWRGYhVvbmgUUr9/KgFeJOdCnJOXD08Seg0MnacV9BqZLvxcpwPAKXf+4O
	 tNDjuAtbDq6tMpjee4+gCk7rT8vjIzqwYyL0uaolFEV0AAi+aomCitYOgSgDdRsOEQxcP
	 6ADaEDn8pn9q+JvuIYh3amscravZmna4hUgbhSfChvBU/dvwsZNKKpAE5XDCPyJRRwznz
	 L/mtxyMcqf2JY962Y61+0aiDgL6YXFJCrbPpQ9qD7Mhp1Sq9lzXBpVzhBm9Z0nbn0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yr1tQEog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DC8606A31D;
	Wed, 16 Dec 2026 16:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yr1tQEog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13A831F00936;
	Wed, 16 Dec 2026 16:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438870;
	bh=p1xnohq8/0BgSbELiatREKpnddCFHt6RHzdaQ92ygdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yr1tQEogBWuCAKHPV72c6s9ldjH7g+OIXsXSXIK02VR7oHPpSyVDCDPVhywe8RmcS
	 TAQDMe/UP404T4itl7JrI8qs7talAnv2J8eFtvFZOv1oqFZxzDaG/EQXpXWVxVqB6o
	 cA9PhfR79LEduXZ6XwElHwKMPS9Rq2qpmWRupLDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 496/986] gpio: virtuser: report the right dev_name before the device is live
Date: Wed, 16 Dec 2026 15:45:55 +0100
Message-ID: <20261216145340.910427602@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

commit fdbaf1a87ee0e66dc226f8349270ff9281a4349e upstream.

Until the consumer is enabled, dev_name_show() prints the name the
platform device is going to get, but it uses the gpio-sim prefix:
"gpio-sim.N". The device is registered as "gpio-virtuser.N", which is
also what the lookup table built for it uses, and that is what
dev_name shows once the consumer is live.

The wrong name can also belong to a real device: with one gpio-sim
chip and one consumer, dev_name of the disabled consumer reads
"gpio-sim.0", the name of the simulated chip.

Print "gpio-virtuser.N" instead.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Link: https://patch.msgid.link/20261201142649.900883-1-rongh7426@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-virtuser.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1413,7 +1413,7 @@ gpio_virtuser_device_config_dev_name_sho
 	if (pdev)
 		return sprintf(page, "%s\n", dev_name(&pdev->dev));
 
-	return sprintf(page, "gpio-sim.%d\n", dev->id);
+	return sprintf(page, "gpio-virtuser.%d\n", dev->id);
 }
 
 CONFIGFS_ATTR_RO(gpio_virtuser_device_config_, dev_name);


