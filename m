Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439660;
	b=sMimvJ9hyXwpebhwugVUutljA5Vh4/CumhQrn0xwVR24LNbtxid7wMV3xMS+2UHKRTMv
	 vPCkksMH7ed+Rno54ICJ9FOUZ2R9SZu6E9X6O4l+rMUGGjWazeiSvtsKXFykF7nX8T2xi
	 oKAU7GSXvfa+MhE8ODByFkV6E878NspKnKQLcS9bfrDKoC4u/I7lcu/1gSnvw4c0luHkt
	 HYhPrkQNF4mWlxAJ3f83jP+el2clHFLW4A5skA0UKA3RyZ/V5hGtxFY0HjQfHRe/BBuKf
	 17FoGZr7+PHDwT1a0XNFNTvacPzJSgoxuSCqsaGyoXmCuU3HvDjIwev0+Tnk4e4+1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439660;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=obhNnwik5n5/ybfUQQS6ujFz8Y8AMOxIt7hLuX3QqmQ=;
	b=O6ez/BzLQNpGjzmSAUqizjYFOiT+B1t4gTKPti2k8IgVWANJOAomn3OTnwkyvoljfHqP
	 Rlf4P8gopqP4BRoaSwnmeO9NfAws5MINqvrb/jeCqu75qWk71BjssmNLI/tvOPrGbFXRe
	 d9+ORVOafGLleXSUoeEo5+wmjkquqBsZSRZZhlXOcztCxGsa2sxf9pxmo6HzfRT89q63k
	 JNshKRkF4uzcm/Kd4GziMgQu3Y1dsknmFBP1YSCYfmn6+7xPIFNSoOZ/EtStF3eczXKfx
	 v/jW1kYJPjXE1r0AI5TzchDSmncPDaFfJFG1wFuobMwXE7QtiPqfhjdRHFLsvc9aLlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VrJo1Q/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F106E606A320;
	Wed, 16 Dec 2026 16:47:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrJo1Q/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E931F00936;
	Wed, 16 Dec 2026 16:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439659;
	bh=obhNnwik5n5/ybfUQQS6ujFz8Y8AMOxIt7hLuX3QqmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrJo1Q/3BMd2wFl+Ldi2QN4EMVI5eDRzaVgYsfnllRhxh2yVdn2Habd1AcujqdIGY
	 dNTbgjBDs29gJ2hdTNwR2Lxda3ttCgLqjE2zS7mVnNmyPsxT1ucj+yWRQH8b9sKpS2
	 JFwr/GtCP1+bYXNSC4HyLIutAe6e5s0NmkUxHo+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 776/986] mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC
Date: Wed, 16 Dec 2026 15:50:35 +0100
Message-ID: <20261216145347.515748858@linuxfoundation.org>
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

From: Christophe Kerello <christophe.kerello@foss.st.com>

commit c2edaf1c2c273f863c254531e858f14026f8a1df upstream.

On stm32mp25 SoC, the delay block has to be used only for an external
data frequency above 100 MHz. Skip the tuning up to that frequency, keep
50 MHz for stm32mp15 as before.

[Mateusz: reworded the commit message, check dlyb before reading
min_freq, added Fixes and Cc stable]

Fixes: b5c3eb385797 ("mmc: mmci: stm32: add delay block support for STM32MP25")
Cc: stable@vger.kernel.org
Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>
Signed-off-by: Mateusz Nowicki <mateusz.nowicki@posteo.net>
Reviewed-by: Christophe Kerello <christophe.kerello@foss.st.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci_stm32_sdmmc.c |   16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

--- a/drivers/mmc/host/mmci_stm32_sdmmc.c
+++ b/drivers/mmc/host/mmci_stm32_sdmmc.c
@@ -75,6 +75,7 @@ struct sdmmc_dlyb {
 	void __iomem *base;
 	u32 unit;
 	u32 max;
+	unsigned int min_freq;
 	struct sdmmc_tuning_ops *ops;
 };
 
@@ -636,14 +637,16 @@ static int sdmmc_execute_tuning(struct m
 	u32 clk;
 	int ret;
 
-	if ((host->mmc->ios.timing != MMC_TIMING_UHS_SDR104 &&
-	     host->mmc->ios.timing != MMC_TIMING_MMC_HS200) ||
-	    host->mmc->actual_clock <= 50000000)
+	if (host->mmc->ios.timing != MMC_TIMING_UHS_SDR104 &&
+	    host->mmc->ios.timing != MMC_TIMING_MMC_HS200)
 		return 0;
 
 	if (!dlyb || !dlyb->base)
 		return -EINVAL;
 
+	if (host->mmc->actual_clock <= dlyb->min_freq)
+		return 0;
+
 	ret = dlyb->ops->dlyb_enable(dlyb);
 	if (ret)
 		return ret;
@@ -749,10 +752,13 @@ void sdmmc_variant_init(struct mmci_host
 		return;
 
 	dlyb->base = base_dlyb;
-	if (of_device_is_compatible(np, "st,stm32mp25-sdmmc2"))
+	if (of_device_is_compatible(np, "st,stm32mp25-sdmmc2")) {
 		dlyb->ops = &dlyb_tuning_mp25_ops;
-	else
+		dlyb->min_freq = 100000000;
+	} else {
 		dlyb->ops = &dlyb_tuning_mp15_ops;
+		dlyb->min_freq = 50000000;
+	}
 
 	host->variant_priv = dlyb;
 	host->mmc_ops->execute_tuning = sdmmc_execute_tuning;


