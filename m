Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443088;
	b=4U+E/ZVsbdyYYmNxRUt+tUc7RKa0sRWvqDRaXbNjAivwf8CZ+jiuYLWKWB7W/0xtH0ao
	 syzsrEGFm1LoPRkqTD/tAKDWta/WuKkqUOx3zCEIOS1fdJ03WRgxK7sfICniNGD11AOLR
	 cPZ4dqjrWgriwUBvHINouuYE4CWtjAEzgiuWRIbDUPAAkZzjF9y4ZpPfRpoqsAqqzQvjc
	 TmiVTvZ/efrT5vCxF6kW6jKZLEjSV2nYXX7T39kRhb363h1wjesX0Yg3m8csFlhRHtEgC
	 0JVlBd/T7dex2cpW2IRf2cvgdZslpUNzR9nJ7BmB7O3n0bv3uX6NgDjqPyw2B+74/Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SHQwQHvn08tXgd6I/SNaPUMxHrjcP+XbdR+me++yu9Q=;
	b=ivubzqdXzn+pkGU/DEPtuAiCitYKqzSahna0XpKvDEt1BGAWAVDKKuFjXlVLgIBPO0P7
	 iyQd71dzb8AheDsrRXkIFnJ6HJDXHNUiD1pMedklv/tr+M+xt3Eck5y2vW7pgvvsr8c4Z
	 d6ANjpX3w90zmkUYzULqn1zyaKYPLs6P421/3II/NNjpo5AB55Z0W40KAfE3TkfwJTwk8
	 j1U6T8DXgM3plKyaHX2ltiEiRR1FbGPeaEsI5iJ6v0UvA93hDFAq7W2yfyLroYNwsx0D7
	 9hCFMpWuTDX11UJRCDeGcID5QkL5aeTQUsNH/8BArXBKFu13/xaR4OvB6GbuM5RAPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwYdM7lp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72965606A31D;
	Wed, 16 Dec 2026 17:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwYdM7lp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C64791F00936;
	Wed, 16 Dec 2026 17:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443088;
	bh=SHQwQHvn08tXgd6I/SNaPUMxHrjcP+XbdR+me++yu9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zwYdM7lpbuLn2WbM4UYTCvsnDtFhQpYuGmRCLM0Jj5jh1+VkeTVqRVhRP9A4I458/
	 sQ0IMFw/iR/52Yu9zExxwL2iRYBEhZt0nfgT4jLSg8Uef+MQ37rZGr+UPwwCVFQHv/
	 m6wS4wm5+wdALN4aP3gZjnINErFvOB26ofHDjtGs=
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
Subject: [PATCH 6.6 241/631] gpio: omap: handle debounce clock preparation failure
Date: Wed, 16 Dec 2026 15:46:57 +0100
Message-ID: <20261216145300.536520598@linuxfoundation.org>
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
index 1deb79f7b6de0..ab5c913f0a3c7 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1456,13 +1456,11 @@ static int omap_gpio_probe(struct platform_device *pdev)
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
 
@@ -1486,8 +1484,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	if (ret) {
 		pm_runtime_put_sync(dev);
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
@@ -1508,8 +1504,6 @@ static void omap_gpio_remove(struct platform_device *pdev)
 	cpu_pm_unregister_notifier(&bank->nb);
 	gpiochip_remove(&bank->chip);
 	pm_runtime_disable(&pdev->dev);
-	if (bank->dbck_flag)
-		clk_unprepare(bank->dbck);
 }
 
 static int __maybe_unused omap_gpio_runtime_suspend(struct device *dev)
-- 
2.53.0



