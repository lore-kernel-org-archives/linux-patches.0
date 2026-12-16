Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433870;
	b=GuCajzWVwYtG/Go+gVZjLLJvOWiRkk7Nwadu8KX9A2P2qwSAjz8O/Rjd/QkeJINdR8kn
	 Zx1NR26SIHfDNi1F44qhcrJr4IytsbxBge+2oGxmr7Yfjjhh+hMj34bDvyaOltbgXa59+
	 bly/LsJoDqYJ0OenVOk4kTOufQpsgIfysArI0SG2AnjSGXI5pT4mS+8fuPKlfzJMvF61J
	 mBDfm4uaHwnm+IUMuElbwXiiXYhCNoV0eSXzWIJGHD0bkMVzKFWfg/VmMYMTBINXm7MEQ
	 044PSqepDQ+ZaCQNPyPOHoEiCZv4e31ygafXqZ+pBtG8QlUsgrIfbY4Gn7IMa8gYmcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IVxIrx7I0AKO4j4taSuYUKdZqUO/v1nnbQd9tT/YGr0=;
	b=Q2XY5x/9nrcwjc6T6gxgh/RZzc2jDKDHo8eN3W1Y6T5Eh1ri2u89LpqpANpL90y3qi8Z
	 poIabPi0Lv/OlsWHZ7S4GKdKndLCjgQvFoz3tjbe8lyCokyIGLB/L3e7qQMqIAtLoPvRk
	 Hvbgqec+uACI46Eh8/JVnLuDIER756oVOBWa28Ywsie15FmC08B6WowSsuEQ5M6DmuNpY
	 TSLTaAQZBNzYYfCQnaY8r/I+nSStMn6h7B+PUlTJ4KGVvpRJclsrDHXVgDBaJT2G2XX1w
	 mZ3R7RsDb6BC8z9pG4QKVOqLFVrLKd94nB1wvU+o0XEbfvAQWMo5bK9blB0TKCJv5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T4kZGu9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD5606A31D;
	Wed, 16 Dec 2026 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1T4kZGu9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4AF1F01565;
	Wed, 16 Dec 2026 15:11:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433870;
	bh=IVxIrx7I0AKO4j4taSuYUKdZqUO/v1nnbQd9tT/YGr0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1T4kZGu9x00s5j61tVfle4swJ6dus+U+P7ZO4MVl9fPxP52tEFrFGPYQjzzhXPuMt
	 E0S2GEPxcjxdLSwP2/k6wF7Q8lpZZZpALspMBPCBaiBi0VPrjIIUTmJ/NQYcI3IpJJ
	 wg/PNevyYlCnjkyBw50kMQJWBd8IWzgHhUfKlU2Y=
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
Subject: [PATCH 7.3 0350/1124] gpio: omap: handle debounce clock preparation failure
Date: Wed, 16 Dec 2026 15:41:31 +0100
Message-ID: <20261216145351.198956286@linuxfoundation.org>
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
index 98a88dfda1954..f646b8513db50 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1458,13 +1458,11 @@ static int omap_gpio_probe(struct platform_device *pdev)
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
 
@@ -1488,8 +1486,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	if (ret) {
 		pm_runtime_put_sync(dev);
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
@@ -1510,8 +1506,6 @@ static void omap_gpio_remove(struct platform_device *pdev)
 	cpu_pm_unregister_notifier(&bank->nb);
 	gpiochip_remove(&bank->chip);
 	pm_runtime_disable(&pdev->dev);
-	if (bank->dbck_flag)
-		clk_unprepare(bank->dbck);
 }
 
 static int omap_gpio_runtime_suspend(struct device *dev)
-- 
2.53.0



