Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443820;
	b=BG2bN0a27XrvUd58zJkim9BRIF6WUDucFFDgapGagfiWndyfiLg757xxsi1ILtkskhvQ
	 wid2ZWvzQVM20aSO9AcRQWrr1uSpnOQ4XYiZfYRrF2FTaKir/x1hkDWXqR4tXFOQozjpq
	 //WADRLL1Lhq8JOFZ6sKgTvckY2Gu5S8wRL2725V7fRW9j6iO+/ucALVBTvKd+2nAkChb
	 IrQKsQDJa4GUEnYzqYE4mnEel/zoMLFyyxOGxSrJOy0HuL7klT+GobNHUhfl0jOvEE/ys
	 A3ru2alQuYuvT977fbRsPR13zLm2Vv7XRrDMxvN4zE+kcMzusFlQhtt1+mjYwf9uAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Aac+YOmOBkeETZ+wKlzCkRvk6fWFSM0qHtkXgC5sXmY=;
	b=JuJ5s2wORgmXUPq1whqdDBVhVml5MslwsLvk1ftUFWvmojrf+vKODUzGCrXPRq7SomCg
	 SgeOSJy1jhSwNJ+5SSpaqFR5DcUIlFv4UgJYpBrXaIDVpWqLWp6/5fxayI5dcv5PJKWz4
	 OR+XmKKdulGBDm8g40Hgt0plbCQf6tmuKCUwyv3IYjEeWtxfcIkecyDbcqZdFPqMmc4OX
	 KD/DR5pgRnQt3H+im0wsh+B5l+WNiQKjifYJhbsWZt+8CpP2wTheG0w6HDnapyhqACbiE
	 Ymfj+s/+zDM5P5Nf6B1jb23+QH/CQ6o9R4HXPO8sttCggKnK/P9/zMCpnpHfbH6erkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tCzH8oh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E45606A326;
	Wed, 16 Dec 2026 17:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tCzH8oh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E42FA1F01562;
	Wed, 16 Dec 2026 17:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443820;
	bh=Aac+YOmOBkeETZ+wKlzCkRvk6fWFSM0qHtkXgC5sXmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tCzH8oh0xQDZph0UWHOntz4nqNqswCTRwGteAsHdBELOwMmuXCvIiDN+PNQwOs/ke
	 pTbE8PVjqORl/Pli38cm9IE3LYiVrjUpNtGLz3J/8iwZ1vLQxydHu87+3nTFyj+0aw
	 lfxS8Gj1CUfBFWWdHGDAcRS5u8Vu0YcavR6qeTf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.6 521/631] phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free
Date: Wed, 16 Dec 2026 15:51:37 +0100
Message-ID: <20261216145308.051407514@linuxfoundation.org>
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

From: Hyunjung Ko <hj351016@gmail.com>

commit 7a14efb16083531e442de4c7897bce74ac8635e8 upstream.

ns2_drd_phy_probe() schedules driver->wq_extcon (extcon_work), which is
also queued from the ID/VBUS GPIO interrupt handler gpio_irq_handler().
The work handler dereferences the driver data via container_of().

struct ns2_phy_driver is allocated with devm_kzalloc() and the driver has
no remove callback, so on unbind devres frees it after probe's resources
are released. The GPIO interrupts are requested with devm_request_irq(),
and so released by devres; free_irq() only stops further interrupts, it
does not cancel a delayed work that is already queued. probe() queues
wq_extcon with a debounce delay before returning, and the GPIO interrupt
can queue it too, so on unbind the pending work can run after
ns2_phy_driver has been freed, dereferencing freed memory (use-after-free).

Register the work with devm_delayed_work_autocancel() instead of
INIT_DELAYED_WORK(). It is set up before the GPIO interrupts are
requested, so on unwind devres frees the interrupts first - after which
the work can no longer be queued - and then cancels the work while the
driver data is still valid. extcon_work() does not re-queue itself, so a
single cancel drains it.

Found by static analysis and code review; not runtime-reproduced (needs
Broadcom Northstar2 USB DRD PHY hardware).

Fixes: 787f24543c4a ("phy: phy-bcm-ns2-usbdrd: Broadcom USB DRD PHY driver for Northstar2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunjung Ko <hj351016@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Acked-by: Ray Jui <ray.jui@broadcom.com>
Link: https://patch.msgid.link/20261109170223.1829473-1-hj351016@gmail.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c
+++ b/drivers/phy/broadcom/phy-bcm-ns2-usbdrd.c
@@ -2,6 +2,7 @@
 // Copyright (C) 2017 Broadcom
 
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/extcon-provider.h>
 #include <linux/gpio.h>
 #include <linux/gpio/consumer.h>
@@ -340,7 +341,9 @@ static int ns2_drd_phy_probe(struct plat
 	if (ret < 0)
 		driver->debounce_jiffies = msecs_to_jiffies(GPIO_DELAY);
 
-	INIT_DELAYED_WORK(&driver->wq_extcon, extcon_work);
+	ret = devm_delayed_work_autocancel(dev, &driver->wq_extcon, extcon_work);
+	if (ret)
+		return ret;
 
 	driver->id_irq = gpiod_to_irq(driver->id_gpiod);
 	if (driver->id_irq < 0) {


