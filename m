Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435146;
	b=jk3wRLhsEm03rkJXYo3X4/JnoJ9lwQh6sGlPRjsTJTDTF9vGxyD0SKvCmWwjbGWhpJdG
	 ygeZeKPywVLY4hYkdwHtwOs9gTlm8MWEoy1M4zBVFl2wODU2YzvzE4kofPk6ll/dh+j0E
	 CwSuExZ3AnnnyRZCRxO6iG/8cH+C6IwemLANbD0xBdHuhKW+0mq8cChVn8GnHb//NY2xO
	 iY0K9EOpSL/VjegFcFoHSC2YryE7cHjA1Pye4CMaQNO7+9zuYwmMD6jDB6Vu6dfqlPxyN
	 mmA8L72wlQTcGHzTpFEJA9LvqoMuBhG8s6UazgfWjRdUYTrLLtVwYrWs7dna03+ul6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvHlCh2OboSmdZuzz0thNOHx98nxCJtGx4siJvFhsDw=;
	b=WXmMmSgXmy76/OQoW9QbvDWU7sfHgHIHHamyS1DVVQ1DF9wMkEmbH3RHboM+Ne46yhnZ
	 JcxEGZ7J/FIQ/Ukdd4irLUNlTMUYhJoEsNiady2U9g5kxiQ/6dg919dhHeXy7siyvKfRF
	 sYl72/YOlIKUsumOIuyh6uLEFCmzt25jINO7hGSvXiOzXIaTg90IJCdT/Zo4jLiUXU61D
	 zXQO6LhIOL7EtE/Oy4VqMigPOxredu3OzIKSzlu0Pw1lFbL9uzNtKlXROsoaKkOZ4mWKW
	 YzIWNHsKhYy+EM4ICC9S3epI+s6aBWPulPmvDxnK6Hgzboh3830MCYVFAY8PbJFyQJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dcst9wbi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B346606A320;
	Wed, 16 Dec 2026 15:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dcst9wbi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C481F01562;
	Wed, 16 Dec 2026 15:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435145;
	bh=HvHlCh2OboSmdZuzz0thNOHx98nxCJtGx4siJvFhsDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dcst9wbilTUhInpUotOMuYSDEVV48PszKUBuLMbOFbrcLPYqS4T6CXEsVE/6tY6LP
	 /vbUt8vC0hnrIXhN9/kPPhu8eirL8wzRdnEntsVz7tRdxB46LwVWBoAYDpaqCo82z9
	 0OdCXKAlBoRG7qkJvs0goZpfFRRCkfZRHxJN1Tx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0596/1124] gpio: twl6040: Fix firmware node reference count underflow
Date: Wed, 16 Dec 2026 15:45:37 +0100
Message-ID: <20261216145357.543832849@linuxfoundation.org>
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
@@ -81,8 +81,6 @@ static int gpo_twl6040_probe(struct plat
 	struct twl6040 *twl6040 = dev_get_drvdata(twl6040_core_dev);
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	twl6040gpo_chip.base = -1;
 
 	if (twl6040_get_revid(twl6040) < TWL6041_REV_ES2_0)
@@ -91,6 +89,7 @@ static int gpo_twl6040_probe(struct plat
 		twl6040gpo_chip.ngpio = 1; /* twl6041 have 1 GPO */
 
 	twl6040gpo_chip.parent = &pdev->dev;
+	twl6040gpo_chip.fwnode = dev_fwnode(twl6040_core_dev);
 
 	ret = devm_gpiochip_add_data(&pdev->dev, &twl6040gpo_chip, twl6040);
 	if (ret < 0) {


