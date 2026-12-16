Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438374;
	b=eQZihQlIiP7JDwYEaLKEeoL7CYoOMffUo32R6tDwAuy3b4/5u5KCF53XRHmzFf5nfZF/
	 tt8sVkCCI4XLRskUOYNpVXDZm27khTDZVXopxuOaazi2Snr1BOCE1vl3pxkPvBu9MCXuq
	 K7cTJCkdKpgyJZILRjHC7oqgbhw4slyEONxCnvCfWdyTdZ21qEEf6rRRojJp0RUtjpdmw
	 L0mNLct4WzPIk1fgR0aH4ZLGkr3aBbY19Z/s9a7o9k+8/bsGcrW2egOSGVcpR3LqASWhX
	 0lLsDGAp0X4WSsqvmwmR7VDz4jKEKfzIQVrpjdBumBUsGhNf69oZK0/sJEpMs8mjnfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438374;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iEnvnAGOjchh5DNydDH5sYK1Erq/6KU/avJflkG+X38=;
	b=K6Cytcswr4OdTFngZoxTv4j8HJ42ogQZkZ7s9fSQQ/pEe7GtPQrkU1apG6MeoiebUKqU
	 0F7vRQBmi79q9I8+wp3AMDh+gCOHjEvDHI+2sBuyzdU1bjeweaq2yY924bcZCG0XUD4jx
	 xIyxRlQdit/FY3bD9DS5DHrVeyxMu8rk4OwQNFXCCb5xvm846LGN/r46ygi6UBJ3oikFP
	 DMwBjPAhqajhRwjRCjEBLXY2HmCgR78ECRRGDUDBrwom8ZzKWdMlTMiiGOwvpRU28w6Uy
	 Z5Z5BGcb00MXwcII5nvi+A8Q9pM8PZy2s1oAqTreuBSSoxTwofiaXVycxfL3Nmdq/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKVAGOb6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E952606A31D;
	Wed, 16 Dec 2026 16:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKVAGOb6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B603D1F00936;
	Wed, 16 Dec 2026 16:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438374;
	bh=iEnvnAGOjchh5DNydDH5sYK1Erq/6KU/avJflkG+X38=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKVAGOb6vhTnuG9jF+txWaF9sofNM/Hekf9pVIMnrA9k29BTjjX7xwgXZQjTm1jdv
	 7AOixUZOlIIFlXGA+Omlr1szW08NtrYR505eu9h9Z/Sa1kV9G+yXy4LqFUc6KFw1cF
	 5OLf79vuZTZ01AHAf00755SaNtgCNIqdpkZmi7/I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andreas Kemnade <andreas@kemnade.info>,
	Jiawen Liu <1298662399@qq.com>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 321/986] gpio: omap: handle debounce clock preparation failure
Date: Wed, 16 Dec 2026 15:43:00 +0100
Message-ID: <20261216145337.023266957@linuxfoundation.org>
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

From: Jiawen Liu <1298662399@qq.com>

[ Upstream commit 9df982f1f283d2f2a9aad764dff92e36ed764e16 ]

omap_gpio_probe() ignores the return value of clk_prepare() for the
debounce clock. If preparation fails, the driver still treats debounce as
available and may use or unprepare a clock that was not prepared.

Use devm_clk_get_prepared() and disable debounce if the clock cannot be
obtained or prepared. This keeps the existing behavior for clock lookup
failures. Remove both manual clk_unprepare() calls because the managed
clock is released on probe failure and device removal.

Fixes: 5d9452e7c52a ("gpio: omap: fix clk_prepare/unprepare usage")
Suggested-by: Andreas Kemnade <andreas@kemnade.info>
Link: https://lore.kernel.org/r/tencent_B4F504456790E8BA3C4EAB80F4BFB6954E08@qq.com
Link: https://lkml.rescloud.iu.edu/hypermail/linux/kernel/2412.2/00414.html
Signed-off-by: Jiawen Liu <1298662399@qq.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Tested-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Link: https://patch.msgid.link/tencent_D8A4B6EE90931660EB6F586543FD58110E06@qq.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-omap.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/drivers/gpio/gpio-omap.c b/drivers/gpio/gpio-omap.c
index 2ebef18c37abe..07487424f4da8 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1459,13 +1459,11 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	}
 
 	if (bank->dbck_flag) {
-		bank->dbck = devm_clk_get(dev, "dbclk");
+		bank->dbck = devm_clk_get_prepared(dev, "dbclk");
 		if (IS_ERR(bank->dbck)) {
 			dev_err(dev,
-				"Could not get gpio dbck. Disable debounce\n");
+				"Could not get or prepare gpio dbck. Disable debounce\n");
 			bank->dbck_flag = false;
-		} else {
-			clk_prepare(bank->dbck);
 		}
 	}
 
@@ -1489,8 +1487,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	if (ret) {
 		pm_runtime_put_sync(dev);
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
@@ -1511,8 +1507,6 @@ static void omap_gpio_remove(struct platform_device *pdev)
 	cpu_pm_unregister_notifier(&bank->nb);
 	gpiochip_remove(&bank->chip);
 	pm_runtime_disable(&pdev->dev);
-	if (bank->dbck_flag)
-		clk_unprepare(bank->dbck);
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
-- 
2.53.0



