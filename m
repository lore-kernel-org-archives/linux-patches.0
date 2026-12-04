Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386959;
	b=1LHKHYdq9V4TGr4tHXUQaxy86ORDFutkGDZ43br4KjRrFB7W6+uiFY8JsvXD6xMC3GMC
	 eCCViP0hJ8jG5itf49ghgNnhgaxBkWP5OiZUsheWNDH9ERcBgXiXZi3do3cDgmTbjuYhr
	 ZTKLjaEBF21OC6+kSZHZr1tqXIK8P+pxmDCcHPSqRPw0zwefACzqS82RUs346frv/fxCH
	 ewzI36DBAqE2oiQckF2sRah2jPlmglQkdpfn15WFXizS66txZ/iDjKhlD1XyWCJLd2SWZ
	 yOn/AgIK8YdX0WzidTH5ZF9GWyBLvEsUjd9zzxbYUQz2Ukiu7bOq5wn5ZcC3UEYg9nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=veNCskEzOovSuQsHtueZ3Y/VKu5Tmv2Kq02HNSJBrKQ=;
	b=zOJrrDB79kcyAe6t8l1KbqWDBgGlKSrQ+c2WhFLrJCpUyH4JDA6FFeWZDdo+T/vucoeQ
	 D+M35gin70GogkDs2XQzmDXqxTvURwV74P+vbh503FEQ6kSoUDmKDWCVdR3DWVbQdKDKF
	 /QHyy1x8ZCmUJK5qzNYXO2bkxuMztPvL0Q9Fj/cYREAIrGOpchhYSO3NZCZYuTAS3TwAr
	 nkWwjhbt/H0T/KhiQTYyCtfLSVjdDvRX3PnGB0BBlg/jVR0reukXKbQctceM9vYyf7rUA
	 igKRa95KV4AR5E0uORhKUahtzcYZT9JwKhCZkbScesbOGFi2GvtfFsLL0fpExRPwFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=US6sGlYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508A9606A322;
	Fri,  4 Dec 2026 12:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=US6sGlYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88F8C1F000CE;
	Fri,  4 Dec 2026 12:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386959;
	bh=veNCskEzOovSuQsHtueZ3Y/VKu5Tmv2Kq02HNSJBrKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=US6sGlYN+3djiOcyZyO/U7P18WazNrFDlY+KzB5IwhBnscW8/EVN1deEbdoZbaz9Z
	 +iFtKBwgeUQffLi3uUOCIu+paNryDSc77Wd5kf8z657Htv9QF/kUJ6k6bDCdtZ1jtD
	 J27s/xPWHQvZPzNw+Ym9QCl6kXkK3h0ZnyzXjMJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0075/1059] gpio: mpc8xxx: Convert to platform remove callback returning void
Date: Fri,  4 Dec 2026 18:53:26 +0900
Message-ID: <20261204100646.044484927@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Uwe Kleine-König <u.kleine-koenig@pengutronix.de>

[ Upstream commit 7a222f57d856c30433e5a526fc1bcc42fc8d92b1 ]

The .remove() callback for a platform driver returns an int which makes
many driver authors wrongly assume it's possible to do error handling by
returning an error code. However the value returned is ignored (apart
from emitting a warning) and this typically results in resource leaks.

To improve here there is a quest to make the remove callback return
void. In the first step of this quest all drivers are converted to
.remove_new(), which already returns void. Eventually after all drivers
are converted, .remove_new() will be renamed to .remove().

Trivially convert this driver from always returning zero in the remove
callback to the void returning variant.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@pengutronix.de>
Reviewed-by: Linus Walleij <linus.walleij@linaro.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Stable-dep-of: 9e4b35c95fed ("gpio: mpc8xxx: Fix potential use-after-free of IRQ domain")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mpc8xxx.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-mpc8xxx.c b/drivers/gpio/gpio-mpc8xxx.c
index 3eb08cd1fdc08..5a91044f86f2c 100644
--- a/drivers/gpio/gpio-mpc8xxx.c
+++ b/drivers/gpio/gpio-mpc8xxx.c
@@ -418,7 +418,7 @@ static int mpc8xxx_probe(struct platform_device *pdev)
 	return ret;
 }
 
-static int mpc8xxx_remove(struct platform_device *pdev)
+static void mpc8xxx_remove(struct platform_device *pdev)
 {
 	struct mpc8xxx_gpio_chip *mpc8xxx_gc = platform_get_drvdata(pdev);
 
@@ -426,8 +426,6 @@ static int mpc8xxx_remove(struct platform_device *pdev)
 		irq_set_chained_handler_and_data(mpc8xxx_gc->irqn, NULL, NULL);
 		irq_domain_remove(mpc8xxx_gc->irq);
 	}
-
-	return 0;
 }
 
 #ifdef CONFIG_ACPI
@@ -440,7 +438,7 @@ MODULE_DEVICE_TABLE(acpi, gpio_acpi_ids);
 
 static struct platform_driver mpc8xxx_plat_driver = {
 	.probe		= mpc8xxx_probe,
-	.remove		= mpc8xxx_remove,
+	.remove_new	= mpc8xxx_remove,
 	.driver		= {
 		.name = "gpio-mpc8xxx",
 		.of_match_table	= mpc8xxx_gpio_ids,
-- 
2.53.0



