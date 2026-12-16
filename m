Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443452;
	b=QG1euPSKiMAF7SPIAZ6ShZL/xzIYEUjhAwAXyjzpQMRdeNufQ5V+VeTTTQVyn/Zlj2gA
	 p4bH9Lh76eBEomi5NHRv2Vd+NzT3QYu+ItkfyQqy87iFdiynxv7usK+fj1h+wqA6szmBQ
	 BQTOC+gLQ+6vR8LC4cGYetVuvTmfFs7URbq6cnO7pWvBmw1z36VnF0lF1pQeSefdAMJ3v
	 CXYI2I7FDtZyfzfQ12jlq/5/p3YXD/6KHcFYzFWbNSAjgAUDBXndspofqgnDj4A5US+9G
	 0KgRFgWeFc5THYk9B9ArvnosEOC9cN14RUWTVEBOKnqsCkR24vb8pEe2hurhGWkTEdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pN2BicgWc7K9vf5GIbJOYm+ubs63bNBBdWgTUYezIDI=;
	b=brtJ692xTUnQ+ZhHkmWhCW64Z8Eladm16cNP+AI8d4gT5q8X+JP4QZMAH9B7ani7pyIu
	 7xV4XdrSSloRgxuq4yFhVH+Diq3BjjqGEv+EhXbrjquG9GMDfOzc+sF4mVbHg1e0e8i2+
	 8Sg93y2O9PfmGHHD5QV/McMrwcmWhBxacO7Ni2Cpiuliznyc7LrHIiPftLlc4bq19xvZ8
	 AwRHQxp4IbcchmEbAL4brjNrbcvI7XIq97pUXrDE/ecuJFzvuXyBz8+D8VkQpGFk8T8oD
	 9idkmLex/8om0mwEJ0jPIWcFa5b/CuhYj2E5XjQzPOZOJmdQ9a/kbnkQnTT1mqnq16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HhXn3wP7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05568606A31D;
	Wed, 16 Dec 2026 17:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HhXn3wP7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F631F00936;
	Wed, 16 Dec 2026 17:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443451;
	bh=pN2BicgWc7K9vf5GIbJOYm+ubs63bNBBdWgTUYezIDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HhXn3wP7tuI3+02xf49Lnx6SwitMKqNXbIo+tRaAamNFEHzRQ+aRpuA8w8Euupfta
	 yvBonhJM7AC07FWpXge4sIVbTaqiq76m0o3SL/ABrzVqmiwWfrwrNDImpfs1Qfmod0
	 EX7XyB0EikYlwf3LNn2VIAn4uJsfqLHQrUG7//jQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 390/631] gpio: sifive: Unregister the GPIO chip on unbind
Date: Wed, 16 Dec 2026 15:49:26 +0100
Message-ID: <20261216145304.397534155@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 842e752b40bfd8c5becab4edef14e87194abc88b ]

The SiFive driver registers a GPIO chip embedded in managed storage.
The chip remains registered when the driver unbinds and that storage
is released.

Use devm_gpiochip_add_data() to unregister the chip on unbind.

Fixes: 96868dce644d ("gpio/sifive: Add GPIO driver for SiFive SoCs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261128110229.875394-2-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
[ sashal: Used chip->gc instead of chip->gen_gc.gc to match the existing driver structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-sifive.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-sifive.c b/drivers/gpio/gpio-sifive.c
index 4858353427183..3fc13302bcade 100644
--- a/drivers/gpio/gpio-sifive.c
+++ b/drivers/gpio/gpio-sifive.c
@@ -251,7 +251,7 @@ static int sifive_gpio_probe(struct platform_device *pdev)
 	girq->default_type = IRQ_TYPE_NONE;
 
 	platform_set_drvdata(pdev, chip);
-	return gpiochip_add_data(&chip->gc, chip);
+	return devm_gpiochip_add_data(dev, &chip->gc, chip);
 }
 
 static const struct of_device_id sifive_gpio_match[] = {
-- 
2.53.0



