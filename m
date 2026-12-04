Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388853;
	b=LHQ2TdIgIqYi4XQewRK8rJNpH/YhUnKI44JPeMv3TsoPe7GZq/5mLCz2awLO4HhRbILJ
	 1pmixmggN4bh3TM6QrbCkPXUSAsIkLjXt0PqYQG0Cu7EPGgmsaUEIcQetzlfX0XwIq5Kh
	 9qZlMS3Nzzv3WzMopdm3EXakirapzGyyII993PX/2SxFr1wC1Fj9AbdNd/aO83glrLyv5
	 xRYf/sUIk3QhuBGPVjy0SRI9+SF3SYLTYGyorixCvCLjyfh+P4F6hOVCe9G9ZclilPGpT
	 YAOhSac22qqLIWfDSuKRpspZdSqfi4EI1OlUHwniUqpg1KaoR7zy4DrXQFSJaqQD2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eKnGNBSY8MVniGqBhBwbp8qRh1CyQoqHgypXxyzibnc=;
	b=Qjd7olt69WLB1aHu/J0tJJavg6kZYmFjfjO5fCZ824HYfRTnkL+hVx4FDAX5BTuzG7k+
	 1ZZt+aH0U2AsrXqpTYdsJ9+aGFvJk8fdtzrER8VUJPGAaKUgeC0p3dvA8Y/xl/kBskpB6
	 pHNBdWLkVYQV1kV4cLv+o5brzEeOTPW8tNzxNyy+v0ZiRMY0yaHjVZUnM+3lhjzNoGVHj
	 HsTAtE2umrFMGTfJAuJ0ZUR+oviZaWTmbzlG/oDX0MhMZULSEsHlLRPkf82Vd7LdM8yn6
	 VobRmELZbVNSKrWwFx/9TEWXmfHheaU+uQtreUeSYUPovR+uKF8pMp9sulv1qplKTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xMEp+bK0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2927C606A32F;
	Fri,  4 Dec 2026 12:54:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xMEp+bK0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 293731F00A12;
	Fri,  4 Dec 2026 12:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388852;
	bh=eKnGNBSY8MVniGqBhBwbp8qRh1CyQoqHgypXxyzibnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xMEp+bK0s7h61TWDP73jakTVrnS4rxwi0h+0V9X/qTtA9zx3DTaM9Jq9eC8DNA2F4
	 vumNHR1U4KPe02Iz8xZQ5fVXXDFkfHzBB1oJ8sbE+LoDLnChVwthv6lnQX6z1VvXHY
	 pYXZMLr8wy+uX9h5I+F+gD/jMTumYID/KHnyaU08=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0776/1059] memory: tegra: Shut down Tegra210 EMC timers before teardown
Date: Fri,  4 Dec 2026 19:05:07 +0900
Message-ID: <20261204100704.116071225@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

[ Upstream commit c5f343c189aa30285e7c73dbf2f185720467794b ]

The training and refresh timers can outlive the EMC state on removal
or probe failure after clock attachment, causing use-after-free.

Shut down both timers before detaching the clock provider and releasing
the timing tables to wait for callbacks and prevent rearming. Initialize
them before clock attachment, since set_rate() can start training.

Fixes: 10de21148f7d ("memory: tegra: Add EMC scaling support code for Tegra210")
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-47538f77-fb50-4a06-b49b-92dbee8b538b
Link: https://patch.msgid.link/20261015002852.2159841-1-mhun512@gmail.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/memory/tegra/tegra210-emc-core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/memory/tegra/tegra210-emc-core.c b/drivers/memory/tegra/tegra210-emc-core.c
index cbe1a77235145..ee37d9e590df1 100644
--- a/drivers/memory/tegra/tegra210-emc-core.c
+++ b/drivers/memory/tegra/tegra210-emc-core.c
@@ -1959,12 +1959,6 @@ static int tegra210_emc_probe(struct platform_device *pdev)
 			config->same_freq = true;
 	}
 
-	err = tegra210_clk_emc_attach(emc->clk, &emc->provider);
-	if (err < 0) {
-		dev_err(&pdev->dev, "failed to attach to EMC clock: %d\n", err);
-		goto release;
-	}
-
 	emc->clkchange_delay = 100;
 	emc->training_interval = 100;
 	dev_set_drvdata(emc->dev, emc);
@@ -1976,6 +1970,12 @@ static int tegra210_emc_probe(struct platform_device *pdev)
 
 	timer_setup(&emc->training, tegra210_emc_train, 0);
 
+	err = tegra210_clk_emc_attach(emc->clk, &emc->provider);
+	if (err < 0) {
+		dev_err(&pdev->dev, "failed to attach to EMC clock: %d\n", err);
+		goto release;
+	}
+
 	tegra210_emc_debugfs_init(emc);
 
 	cd = devm_thermal_of_cooling_device_register(emc->dev, np, "emc", emc,
@@ -1991,6 +1991,8 @@ static int tegra210_emc_probe(struct platform_device *pdev)
 
 detach:
 	debugfs_remove_recursive(emc->debugfs.root);
+	timer_shutdown_sync(&emc->training);
+	timer_shutdown_sync(&emc->refresh_timer);
 	tegra210_clk_emc_detach(emc->clk);
 release:
 	of_reserved_mem_device_release(emc->dev);
@@ -2003,6 +2005,8 @@ static int tegra210_emc_remove(struct platform_device *pdev)
 	struct tegra210_emc *emc = platform_get_drvdata(pdev);
 
 	debugfs_remove_recursive(emc->debugfs.root);
+	timer_shutdown_sync(&emc->training);
+	timer_shutdown_sync(&emc->refresh_timer);
 	tegra210_clk_emc_detach(emc->clk);
 	of_reserved_mem_device_release(emc->dev);
 
-- 
2.53.0



