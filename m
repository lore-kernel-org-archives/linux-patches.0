Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435893;
	b=jhKUSZ1mI7ZEXiY1lgvCrmLRtGB3TVG6PFGej/o3XJ2PbEpdbegXZHE4D4s0M0TW542h
	 pRhj4c19RlgU2QN2TFNJIIY7SWXT7oJvh1qQSkoEaD5pMPLIdjArwCt6lt5tC1lzyO36c
	 tejUjjMPMY+VIevc1UmKsnPcMObazflikyWmXkrc4t0eZW753qte8kBTG/B7NU79OVh41
	 wRw6uXzr+tmPQ1iIhhGRArVR+MezsmCZz1D++jcNOCQGR8jzXl05ZXP7cvYCIwKAwFM1P
	 4CS8Ms9KUQP5fDDWnsAKoyhEDbmXfMGko4CNwOVO1PvdSk+6eLGY7BYiPablERB5yhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNRl47Mfnb3rlU6PDbgK7Ni3idlujHkt8MEyeAYdy+I=;
	b=j7Q4kkpnLG/fhWSLY0UffdBGNeHP041iVVQGjYHt65uzVXWTCjhWEC0iaub3jlt5Mded
	 J3saHkPXMyykCxElh4MVhEweb8VSp+pHhChD5WbWgHx+KD+B3h1BBhOLK+7Hsh/qF7Wnj
	 md2pPM0q/leHS88YWIn6Rsk71v7eay6ogHDDus9x5cNnKtCBAnsCnYFE7CwF4iC5TYhFU
	 fBAC7PSHNRqI3ycOZufONz3op+Ql18pQcbK0W6Em1pdNJmzTG9rWgiBV4+uc1KYQscByq
	 5yQHchRv7KE4lWw/2lVUuhdiiNWdvpfQG+aWxOU8Wi96gWk3BV5SBAvS77H4rMzQrkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zoiG6pzE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2375606A320;
	Wed, 16 Dec 2026 15:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zoiG6pzE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9ED1F00936;
	Wed, 16 Dec 2026 15:44:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435892;
	bh=gNRl47Mfnb3rlU6PDbgK7Ni3idlujHkt8MEyeAYdy+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zoiG6pzEI3sxNBYo6UGvokdf/rRG+4tpBv5HposZkuDdId/Yzu1TG1m75gz+B+/d2
	 hHEQRwKPNLlaoJlfOUc6gNxywJvRUjO3ZjOeucx+HVvsAv/x3GxOaP52Ut1GqnP4Qg
	 M+/U1twq9AeEsDNdAVn7Rk5o3/KsUncwBsyEG1sQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 7.3 0823/1124] phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free
Date: Wed, 16 Dec 2026 15:49:24 +0100
Message-ID: <20261216145403.442688982@linuxfoundation.org>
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
 #include <linux/gpio/consumer.h>
 #include <linux/init.h>
@@ -339,7 +340,9 @@ static int ns2_drd_phy_probe(struct plat
 	if (ret < 0)
 		driver->debounce_jiffies = msecs_to_jiffies(GPIO_DELAY);
 
-	INIT_DELAYED_WORK(&driver->wq_extcon, extcon_work);
+	ret = devm_delayed_work_autocancel(dev, &driver->wq_extcon, extcon_work);
+	if (ret)
+		return ret;
 
 	driver->id_irq = gpiod_to_irq(driver->id_gpiod);
 	if (driver->id_irq < 0) {


