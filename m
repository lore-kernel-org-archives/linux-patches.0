Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441149;
	b=AynMwpDO/j8npQmPsdpWckr9iTUcN9wNErpAdigzC6tICR9FUYlknBxzIUf6eubsOmUk
	 b5AaP43PkREaZGWOJzk9QEgP4JbK/GF3bOa/VnTb+qoBhLg4QmtE5tZ8nF5JADImza3pU
	 EM21ExB6xwwgnx6A1ctw9wwT8KcgMhE2vCXbl8bqvlF4mVOvcs1zGQIhN8eTnvL4//UmS
	 CXkaLgGxL1GxKAsmR3Z9Tsuj5j6JwpKI2ZmxE1wADPLk2tthG9jQ64XF2X5a/sg7U8ZWQ
	 7Ts7gt8/HUBSN4/GTZ/npGGyZL4jlbWtWkl4BCF2VsB7v3oX2Moz16s/AqaOJAxHXMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441149;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zbAOrdNQASlh8H0X13DxhimmzwCSx/8WA1VBTcDa3Bw=;
	b=l0w9dRzCuDBoLBk+Z4kSyvyvA0Ojsbk88J0vtpu+l9F/7IcKAX/V+ZIxlhENKcwm3vfT
	 lE+lENtuI1IAmOf8zIkAbu73y/VFMpe/s0yv7pS6dd/eZK0hW+5otbcKCYIuNO65nIuOF
	 zjvowOEiJvDncjEMMs32hyI0JrGhpxGOhXM5wEVN87+E+n2Wu2s8L2twz36wozjS1bCMG
	 kVmocorcj6xGa1xeYqz0G4R8Ti5q5N/7pK9/DocT8sZ4fv/m+gWEg4HF+nvDj7JyWaKlq
	 Gjww0eI+Oza+4UHZ07+0WjWtqGE9etnwDUDWxn4kco978xa1qqVv42AAYy4I/vkFkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fbe5DUHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75528606A31D;
	Wed, 16 Dec 2026 17:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fbe5DUHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62711F00936;
	Wed, 16 Dec 2026 17:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441149;
	bh=zbAOrdNQASlh8H0X13DxhimmzwCSx/8WA1VBTcDa3Bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fbe5DUHbGSfepDnfF8t3EB++0u8bVw7lj6aq/M7fwsme9H8BdEJQ6lpTLaJAKUCTD
	 OnrxKdDlAgecJXvAW3FHm9IVonZNtZz7cBoZufJiJtDzq0vC7gXwT6szVfKYiqny+h
	 Sk5unFrFgBe3qHevsNvOuITCrRAC7HDE+7vu52zo=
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
Subject: [PATCH 6.12 304/747] gpio: omap: handle debounce clock preparation failure
Date: Wed, 16 Dec 2026 15:46:14 +0100
Message-ID: <20261216145314.142252988@linuxfoundation.org>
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
index a808ddbd8773c..b9d7b45434b6b 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1455,13 +1455,11 @@ static int omap_gpio_probe(struct platform_device *pdev)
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
 
@@ -1485,8 +1483,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	if (ret) {
 		pm_runtime_put_sync(dev);
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
@@ -1507,8 +1503,6 @@ static void omap_gpio_remove(struct platform_device *pdev)
 	cpu_pm_unregister_notifier(&bank->nb);
 	gpiochip_remove(&bank->chip);
 	pm_runtime_disable(&pdev->dev);
-	if (bank->dbck_flag)
-		clk_unprepare(bank->dbck);
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
-- 
2.53.0



