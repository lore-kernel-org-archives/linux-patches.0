Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444765;
	b=hvtg9ENna4reQpO/vlg8tZsrOyGbp5FQWxKS947nGnpEFjDlxe8bzqcPez/RYePPgYxJ
	 QblteCUCj39y3zM1QHie3hb3isF0PNPEAla/19HBjxTShGaKnyqnkx8DnfpQ38N5gclVQ
	 T1WYLqpC5AQrRyeu46HKdjSTZ8cHw7ZSvGYbaJ1beBijWskg/P98R15LrN3J/jmRBLtSf
	 MyK2wwsX8cdA+rLdUfQIsYG+FUnqQm5/Fjsi8gtWQfhF+5hkVw/oiF6lnU4kmZM3L5GTD
	 vZiT2x3WrrZ6BKGC+65hUKMpNxRapyHEhTAEx5Upx8GzDs+EbdF0+59BBsKn3N8McZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pKcTXZ2IVtWFv1urkZ1JkxKBUNDKOooGbYHVbIZjjLk=;
	b=pmxd08Dh2fO/sJ7/PO71djoG/3hnXfUQYFhJUoRQiy1ZUkne5fto6B28sON/mdZc2UOy
	 luAO+CduFDuWJGpPFWLkgfQqgdvuKtomXk1v8yW6Fu8yP6ygLjJZ3qbrqS0VWhjjtY90Z
	 noXsyKoh99w0BOM6ueYzjbPx2QTRFw5ajyGK2mJjuR1Let9SxZjmo4TMQwSyVXnPRghPc
	 f6CDmeafcIAtSVnu/2fwFE9ptY+kckNY6rmKvhdPcJoCTDX0gmclHBVReybvowFL7Zur5
	 28vzjk0bwV1j1pjmjy45ZHJ85PkCP4S8eQTS1HIQIjoU6Gwao/vo0+y+v/NQZFGqQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fpXPj0dU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7F2606A32F;
	Wed, 16 Dec 2026 18:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fpXPj0dU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D061F00936;
	Wed, 16 Dec 2026 18:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444765;
	bh=pKcTXZ2IVtWFv1urkZ1JkxKBUNDKOooGbYHVbIZjjLk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fpXPj0dURPpFWleMu5nGTz6lB4g4DGUvZTcTmpJU0j2n5c41kJHwiZaoWIB12ffd4
	 zleaoXgF3ekSdmNlDLQfHQE9hYnQ2ngldWjnehG1TkNFftynbxC/+7cBlvbV9OVlUY
	 qJQL7MPOorDaJ3VUXCIUNMkkaEFI+oOWitoXdH5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 223/540] gpio: omap: Convert to platform remove callback returning void
Date: Wed, 16 Dec 2026 15:48:00 +0100
Message-ID: <20261216145252.380844112@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

[ Upstream commit f822f46f30893beee6e9a0f4643cefd7d160f6ff ]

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
Stable-dep-of: 9df982f1f283 ("gpio: omap: handle debounce clock preparation failure")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-omap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-omap.c b/drivers/gpio/gpio-omap.c
index 80aa94700a476..472352c341fe0 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1498,7 +1498,7 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static int omap_gpio_remove(struct platform_device *pdev)
+static void omap_gpio_remove(struct platform_device *pdev)
 {
 	struct gpio_bank *bank = platform_get_drvdata(pdev);
 
@@ -1507,8 +1507,6 @@ static int omap_gpio_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 	if (bank->dbck_flag)
 		clk_unprepare(bank->dbck);
-
-	return 0;
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
@@ -1569,7 +1567,7 @@ static const struct dev_pm_ops gpio_pm_ops = {
 
 static struct platform_driver omap_gpio_driver = {
 	.probe		= omap_gpio_probe,
-	.remove		= omap_gpio_remove,
+	.remove_new	= omap_gpio_remove,
 	.driver		= {
 		.name	= "omap_gpio",
 		.pm	= &gpio_pm_ops,
-- 
2.53.0



