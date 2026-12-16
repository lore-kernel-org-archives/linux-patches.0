Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443057;
	b=G18ivXnKnO9YhMiqqGh0Y+MqxVgrkuV5XJaN0qBr9KmJzQ4M5+IIMnQOtcnjbGk6gm7z
	 XENNKJGL+YdzeLtjMfvnRrI9SkN+NpBgHoJXYtsKexJkYE8Ila9KKhDjJvO0GnKUSX0TA
	 Pm5E/52AzxU0aSQ+XlCwdib/0TcQhRGKGJn4EV0haN/ccd7zsvTEBLFHMlc0CxEi65Ofk
	 E5eGLQsgJwYrMUonv3VEA07fNpBt5AWj67q/ExZXIrsFDA3TcG6WfWrMxoUuAOmlisH4r
	 JpRSDUB9/VDwSP9zwN8vWb1jYvV+B4r6ckcdFN9kEhGEXjvnE4eT02RTxXHbJyUDQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bVFht7FaHe5/pnRVfnCfjkaBebP6zs7etXKvknFCmjw=;
	b=eFEzljuP+d8emSjAMmRhgLYEvAJyX9mJAHQYCsKervv8I2yZNkrtnVMNsek+qiR+4ZzK
	 1p3+KJ8SdFwWgfF31mnx21Ae2yy21ax5/z8/wKqChFhHum3lIAdLjub8qFqBuWGrNf2U+
	 R4doPqgW7e1YETRdBIE6vVFrGNBgVY65CPXHsNYyBOdKMjWLhTL83jROaF2ZoaAed3Qdq
	 zBokPEmUnzUZSNCqRlYae37UottUdVDjz8I3Xlqur5nQsGLi9uEyFesZi19cSnvAUP0VH
	 cJlUg+NTuIX5UYoyHflCoT1iwGsKGmM6ldRSyq01kkjNmPyrsVqKthvfsUOfm1/qs5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XHT1qTpj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8815C606A320;
	Wed, 16 Dec 2026 17:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XHT1qTpj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00EA1F00936;
	Wed, 16 Dec 2026 17:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443057;
	bh=bVFht7FaHe5/pnRVfnCfjkaBebP6zs7etXKvknFCmjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XHT1qTpjpk1vryAtjU+Mb07kTpxXdG+iOPe0me48S4czmgCoUzHmx0YEmG6hXfwCw
	 WOZi7ufD5tJ4OT/u1kJLK0u3+gE6+OuINHJi30yETI0pdLwjCUOvdiFVzNRKuCiibG
	 u4RJqXKknjMtUuLpoHBooyz/o2mR/KwRozXbMqtI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@pengutronix.de>,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 240/631] gpio: omap: Convert to platform remove callback returning void
Date: Wed, 16 Dec 2026 15:46:56 +0100
Message-ID: <20261216145300.511175568@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index a23b3195af1d1..1deb79f7b6de0 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1501,7 +1501,7 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static int omap_gpio_remove(struct platform_device *pdev)
+static void omap_gpio_remove(struct platform_device *pdev)
 {
 	struct gpio_bank *bank = platform_get_drvdata(pdev);
 
@@ -1510,8 +1510,6 @@ static int omap_gpio_remove(struct platform_device *pdev)
 	pm_runtime_disable(&pdev->dev);
 	if (bank->dbck_flag)
 		clk_unprepare(bank->dbck);
-
-	return 0;
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
@@ -1572,7 +1570,7 @@ static const struct dev_pm_ops gpio_pm_ops = {
 
 static struct platform_driver omap_gpio_driver = {
 	.probe		= omap_gpio_probe,
-	.remove		= omap_gpio_remove,
+	.remove_new	= omap_gpio_remove,
 	.driver		= {
 		.name	= "omap_gpio",
 		.pm	= &gpio_pm_ops,
-- 
2.53.0



