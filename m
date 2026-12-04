Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388660;
	b=1VFM8BYiQT4WYjsSR0dqoXyVNNqVLoS4Z5gyZJcHctHrMgsNEcV/unmCCtXeHRa2HBXq
	 0pIgRvss5/Rb8O9beI+zMnV0W+0iT3nxgobGcpHy9/J0Yx5G1Ng7x3l5D//g8lHQkyBLO
	 e+rky3dQpqiD0Rck6iodam5AxGBbaCfzN9xa22nO7VjVJnaC1EMJwOFS6vE8wmrfkJ3O1
	 VaS7niFBOq2z/rhC6lxIXT0GnQBYe5kPWyEedmNesSc7m/7OCpashWWx79MlXqKEks4T1
	 6ruXjCGxfsm4yI4yU3kD4YIOS8GMZWLcmoNhLhGnqI8fJnDAypRS4Fp/YZCBJ6P2lxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n/+EfUw9bpgHKhy7kz85Zj7Xgsg4vhaNdzPUyTcmvq8=;
	b=ZniaJjaDXlcraViA8+ao5bWJpu4ZA00twtO4mY2lF8s/h7SX4gUGqL/sTiMjSDZYFqB7
	 1dDsHKH6e7UkpDqSXUwAMjMjRv+8YC221cNNtOwWheIU1XcwLTw3mWOLkVYa6d63Za1vD
	 i5oUZdxxz6VuoKbZU3xtIfnIL3IOSkIPPtLg1p9R55zegUi23yeZEATqd6+tancrAdpqF
	 /VP8C1f74+C+Q1PeMR5vIsrkO5HlQLh9L0moEXIz5M7UAR/OdAPyVUhNg+Kerl0jlD3Tv
	 rrqzyZSlDrYZrqZc4JX38Cz3MzPAlrkGBQao3dGN67u8glOyzjZ1u9OrZnA2ff3F6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lJ9Gg+WA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69619606A339;
	Fri,  4 Dec 2026 12:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lJ9Gg+WA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6858B1F00935;
	Fri,  4 Dec 2026 12:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388659;
	bh=n/+EfUw9bpgHKhy7kz85Zj7Xgsg4vhaNdzPUyTcmvq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lJ9Gg+WAhs4uc5T9jgg1/NslJ/IOcYUh8P+9scHzSXx20g00sHRdSMsRiCzVQd5Ec
	 hgRPAA7+aUDQnTmvh3EyumUP97ZPANn4O8xqHrheAy5AlXsyAjgG2q08R32yIaVm2H
	 zXy8fimrRhzslTI4jNdpG8ylXzvPrUtOjRL6pqNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0703/1059] mmc: sunxi: fix clock and runtime PM leaks on probe failure
Date: Fri,  4 Dec 2026 19:03:54 +0900
Message-ID: <20261204100702.185353938@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Anfernee Cao <anferneemelokc5@gmail.com>

[ Upstream commit e35e360bd66898a977c296ab71fe4bae17ddceb7 ]

sunxi_mmc_resource_request() enables the bus, card, output and sample
clocks before returning. Several failure paths later in
sunxi_mmc_probe() leave them running:

 - If devm_request_threaded_irq() fails, the clocks enabled by
   sunxi_mmc_enable() are never disabled.
 - If dma_alloc_coherent(), mmc_of_parse() or sunxi_mmc_init_host()
   fails, probe only frees the DMA buffer and the mmc_host.
 - If mmc_add_host() fails, runtime PM has already been enabled, but
   pm_runtime_disable() is never called.

Besides leaking the clocks, this leaves the clock enable counts
unbalanced, so a reprobe (for example after -EPROBE_DEFER) calls
clk_prepare_enable() on the same clocks again.

Disable the IRQ and the clocks in the probe error path, and disable
runtime PM on the mmc_add_host() failure path. Also handle a failure of
devm_request_threaded_irq() in sunxi_mmc_resource_request().

Tested with QEMU's orangepi-pc machine: with forced sunxi_mmc_init_host()
and mmc_add_host() failures the MMC clocks stay disabled in clk_summary,
and a normal probe with an emulated SD card still works.

This issue was found by manual code inspection.

Fixes: 3cbcb16095f9 ("mmc: sunxi: Add driver for SD/MMC hosts found on Allwinner sunxi SoCs")
Fixes: 9a8e1e8cc2c0 ("mmc: sunxi: Add runtime_pm support")
Cc: stable@vger.kernel.org # v4.18+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Changed the dma_alloc_coherent() failure goto to error_disable_mmc, keeping the older dev_err()/ret = -ENOMEM code instead of upstream's dev_err_probe() form. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mmc/host/sunxi-mmc.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mmc/host/sunxi-mmc.c b/drivers/mmc/host/sunxi-mmc.c
index e7f3240a53d87..0105654ec6c83 100644
--- a/drivers/mmc/host/sunxi-mmc.c
+++ b/drivers/mmc/host/sunxi-mmc.c
@@ -1355,8 +1355,13 @@ static int sunxi_mmc_resource_request(struct sunxi_mmc_host *host,
 		goto error_disable_mmc;
 	}
 
-	return devm_request_threaded_irq(&pdev->dev, host->irq, sunxi_mmc_irq,
-			sunxi_mmc_handle_manual_stop, 0, "sunxi-mmc", host);
+	ret = devm_request_threaded_irq(&pdev->dev, host->irq, sunxi_mmc_irq,
+					sunxi_mmc_handle_manual_stop, 0,
+					"sunxi-mmc", host);
+	if (ret)
+		goto error_disable_mmc;
+
+	return 0;
 
 error_disable_mmc:
 	sunxi_mmc_disable(host);
@@ -1390,7 +1395,7 @@ static int sunxi_mmc_probe(struct platform_device *pdev)
 	if (!host->sg_cpu) {
 		dev_err(&pdev->dev, "Failed to allocate DMA descriptor mem\n");
 		ret = -ENOMEM;
-		goto error_free_host;
+		goto error_disable_mmc;
 	}
 
 	if (host->cfg->ccu_has_timings_switch) {
@@ -1471,7 +1476,7 @@ static int sunxi_mmc_probe(struct platform_device *pdev)
 
 	ret = mmc_add_host(mmc);
 	if (ret)
-		goto error_free_dma;
+		goto error_disable_rpm;
 
 	dev_info(&pdev->dev, "initialized, max. request size: %u KB%s\n",
 		 mmc->max_req_size >> 10,
@@ -1479,8 +1484,13 @@ static int sunxi_mmc_probe(struct platform_device *pdev)
 
 	return 0;
 
+error_disable_rpm:
+	pm_runtime_disable(&pdev->dev);
 error_free_dma:
 	dma_free_coherent(&pdev->dev, PAGE_SIZE, host->sg_cpu, host->sg_dma);
+error_disable_mmc:
+	disable_irq(host->irq);
+	sunxi_mmc_disable(host);
 error_free_host:
 	mmc_free_host(mmc);
 	return ret;
-- 
2.53.0



