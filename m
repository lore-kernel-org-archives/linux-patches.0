Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441946;
	b=RIr6tvXSbp+iwjnSNFYNL3DLTL8j61ZQeGPW7IfmV8/T6fZmZDrJnVJgudXAshSDwMwk
	 cGmpy0is6mE8UUTlR31lddNU5Wjm/LbvqB/uMrXube//orTPoD0tb2JhWiCu7KLXJfTVk
	 4X07BNxGOnIMPz8aVSTUnKFGIjn8rUUBlzTsi4+6m0vICzUa8HVoSCkrkMdN/sBMoGIHI
	 UKxq5meBWjexmgHcEnDoqOI1G8E7Z5fI/GEu0aMr5Wf+oFBDF9d9wZuzWloL2/bnnMgk/
	 7K1yA2JqpPO8pdVHS017Tlbuqom/KyDpcXf2Mf24lEzYhadW7cTkA8yUsHxlFyUZudQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h6arLlymPBvdws6fFcipeFCzK4ZkPeAdsFodJaoqzLU=;
	b=qPRbvuguf9EFRJYOZ+raRKItY36h1lClyOXAq1jOIPmDr84l5Qxp36xeXRJnFXRDsBm8
	 cI7dTRSJgxk5yWrFDfRuwjaJqN5lEhplxXnDpnh2U9uKjD15FcKPL+AeuEW7nAvqAmfkW
	 QbQMatZhwksHXpWWXs9YzztYQD9E1vh9pUrrwlzBYYuzaPt6zIIwXARYtXRXOOIrCYMqy
	 jJD2W9YE6uIFXuCfgkfvw++9TeiVfSqg48U8eksdDgTkgbRlM7a5ALc6siOTNno7WbWzI
	 YqOSSCz/A01R0YK6yXSIe8rY0ivCr8bmntSlZU9nev1yv7TKMDY9q6eRLfox2Huy5Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YQkr3xbI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EA5606A31D;
	Wed, 16 Dec 2026 17:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YQkr3xbI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B8571F00936;
	Wed, 16 Dec 2026 17:25:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441946;
	bh=h6arLlymPBvdws6fFcipeFCzK4ZkPeAdsFodJaoqzLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YQkr3xbIgWjkcV+8Tg9SRAQtA9tBPp8gGaWRnnRtnWEEZueivjfxrA/EitKOLnHAt
	 TG7C8P8ugvWLyOa7w4wbPDHy4j7Qhfs3BwIFyOXkAYUz9QZUSdV4r5uELO3byTMxnT
	 wCGMmWqMYBQLyTv2wrSb6d8AuJ6qa0R7LRd5x3hY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.12 606/747] phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free
Date: Wed, 16 Dec 2026 15:51:16 +0100
Message-ID: <20261216145321.940744275@linuxfoundation.org>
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


