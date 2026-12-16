Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444768;
	b=vxv4MbAEWZsXVNM8Cb2alcg5cuHJTIKc6gSUmj5QUscnttVjva/yy4uHF2z4sXh+D4Mz
	 OLYMDNLdIadG1kUUeYSeMapT7yYWluFzbk8J3SY3yJBBDKWGrUg+aWG5lvgVjEWw/YE9/
	 vpdBGsThc/i5q4/RBJVxd/qY3kjQfMInDY6Mna7agS+qmTCPAZKaxLrifYZ2bop0YhUmE
	 c10FkE149vHLojWkkyKVG9Tf6m8fuKU4zxQgfKWXNQs77R/qHZHwx7d5B2y9oz6tRyoZO
	 V47XhmuM5TGxOB/z0FwgCn28nS//j/FVOJ7vh/6kDBYZkWIr1UVGefdBuDAFGybIrAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VH59ORFO3hezt9pNN1L32WUETw4RsGiedCad79E+2P4=;
	b=x0DZJTOX5DEUUXF3fuFlrDHI2xV1A0R8ksipH99rw65KOWrIXnFhVAbxong0fnLL1hh8
	 Y+dMUGKQRvj5YGtmcQJ8lmPYqbArM9gC+Ib9T5A72xnFIbgSb7hH1Irj8OGLMD6ybUNnW
	 3ABg4K3Tr4tqcx9whF7aXWyHLcmU1U/783bY0pqckRNY1m5NVzxLb+FmIbBPTJT5p4oTD
	 8RKqGDqp9hQ3laXMIfH1mYzxi45IeDxrHwo5Sc05v0CXpCi4putZYTmhLi8kiqHPlfHez
	 d94ZNXvJClpt524OWnnVOqnnBfdwn65M8EBozr8zrPlRjV6oSsDbdsCxjBOGdN4x95A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YziCGe5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B03F606A33C;
	Wed, 16 Dec 2026 18:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YziCGe5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15101F00936;
	Wed, 16 Dec 2026 18:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444768;
	bh=VH59ORFO3hezt9pNN1L32WUETw4RsGiedCad79E+2P4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YziCGe5ooqs3ZeT9GUhCG+DK0ngm4z0hK4e957bOq8MEjEiBnyse/nJsNi+mLxbr1
	 79iWdX+VliUXDNjONd7zBASUwkffpeXXCs2pCgbcSSi0oV2PEmhkWsMtOSglg7ixh9
	 dg4KthRGxh3IAgDGQVUtZ9n7AB2a5svHolBt3Zfk=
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
Subject: [PATCH 6.1 224/540] gpio: omap: handle debounce clock preparation failure
Date: Wed, 16 Dec 2026 15:48:01 +0100
Message-ID: <20261216145252.431070259@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 472352c341fe0..c355b3bb308f1 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1453,13 +1453,11 @@ static int omap_gpio_probe(struct platform_device *pdev)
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
 
@@ -1483,8 +1481,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	if (ret) {
 		pm_runtime_put_sync(dev);
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
@@ -1505,8 +1501,6 @@ static void omap_gpio_remove(struct platform_device *pdev)
 	cpu_pm_unregister_notifier(&bank->nb);
 	gpiochip_remove(&bank->chip);
 	pm_runtime_disable(&pdev->dev);
-	if (bank->dbck_flag)
-		clk_unprepare(bank->dbck);
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
-- 
2.53.0



