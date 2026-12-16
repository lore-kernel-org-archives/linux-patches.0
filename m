Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439418;
	b=Sx/hRiopzk1v/gCBOKCQmXh9X9pvbaGLikIQqDX1ev0M7TGFW8cssBPfA61a8yZn2d0z
	 6Mte6iVGBwVem8fap20e50n0ONw/8M7CAm9EuholjwdtpUaiiVfOzb4sYLMlLTopuNnjM
	 WaVcXXNcu6WKkF0t2BUdYo9ak3AYDqKcsrJYYSGlBPrpL9gDQvyu+0Cr/D1mpTPcxbp9I
	 Jd+CJqe7mifwKLoQqvXPwHH1GmqynyCPTmK9z+8qMLOAwI4VYS7P27iX4YWwMNUReag+y
	 jcZbEzdzvcpXnq28R1OBAF6CwgNbwO0DGgAO5AxZNmW5L/n9jPs1k/I4VtezyXp2J4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MY30Op5M6QRNTmdownJEH+IuBWj/rF5vnnItMtijBw8=;
	b=ZVJ1pG4PZzX2XQ01/WMMtEEZIbdOu0nZc+tZcvVG/4/XP/9Y9Pr+Lw60MOQev5Pws24i
	 fs0K9aQgoKbLnw2cufbl66RF/uLI8N7HK5D58hP9P1Un6RbFFCOMhqiNR7ylvBSwgEvB4
	 OEBmy0ZDGe5dJOSku7dam/BtMLi0qVxcUXw6DefFgfXHKPKMQR9jquCZadx1URn+aAOAi
	 ElQB5DBKmtfWk65FAf/AiGOIWHuAdph+11h9i55qtHAn97dqHVz0dAy/l9wUGLwcrvS7w
	 ie5PNaI8IjaOITOdcykNZSpPfgEleb7fyb3MYc3zlvKhr/DCrGCXisNTxH6dLwlv6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQefc1S5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06403606A320;
	Wed, 16 Dec 2026 16:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQefc1S5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597AB1F01562;
	Wed, 16 Dec 2026 16:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439417;
	bh=MY30Op5M6QRNTmdownJEH+IuBWj/rF5vnnItMtijBw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQefc1S5hKh+r1bw23iQ7enpen2eqnCi+NVofGXpoDbIaSJTHzpSIAG3Ex10zbcDv
	 JVqMUHSblxzxw0gaADpxvDWI8ufo2JT8rcbm3jyZGxY9t2UhiUVxBkXZpNfz6JWD53
	 Tg9FykCMTRUB5BEnetvOXFcRmB7KvY9uYRY0xFSY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hyunjung Ko <hj351016@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.18 691/986] phy: phy-bcm-ns2-usbdrd: cancel extcon work on unbind to avoid use-after-free
Date: Wed, 16 Dec 2026 15:49:10 +0100
Message-ID: <20261216145345.474140476@linuxfoundation.org>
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


