Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444069;
	b=1KtICB4X7Pd5ecUqJQWTc5nYBwMwN19Bg0nYY2TJkZb+a1U5PjtNQAj3fG+vJri1IiN9
	 eF7XqtqA9nxOj6itmJEFs3ODWVT18yv+Z7P1staac7Vd/kirKml6RueCfxnVwsaiKH3/3
	 rKRH4SBHa4AUyRk47zwKVwIPhAtBYcd/tUQJl26HoqVaU/2mr6VbjCMdPaAXvHFQnYbHY
	 5HHZDIo5IHPi5CNowRlkJpbQ7gK7xtbT5OzdeSwJpgr79L0cTJE/0miekbOgrWM3+8aTE
	 kEoOdinTDjt39NQEwvHNI/Ru6erhr9F7zNbbXjqjNpL0BGGCyzbjoT8O+pbQE4ywNFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444069;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5iCTlOSuiqKzztJtr24nkr9ShaRdZpnSP9yBolp0QKo=;
	b=ELXghuoSJJkwuVxepoqRnj+oJv5qD3NEN7OY7WawrF4m8kT7nMFE5dxukolyM8UCgHEn
	 kZD+a1VcRV6mvmlPHLOLPLaeOx//Qo1w7r9n9wMYa1qoWwTTcSWkzJCJV7Mc2JexHf2hA
	 kfoxLK5yfrjZgtlwgV4e0ndy7E54VSMSE5Hftl8Om/gJKO/8rjlefPfIARQcmtoqzzOgG
	 MuyCNBXG2dS+fSxOuJPaSSE2Sa4SueplzLosrN5Alwh0kesfWY2OkbZvtccLwq9hWWiNZ
	 R5dHoJoqa1cVUKkXocOvwGpmXu7gu8XcbTUxwLKTywNhZBTkR1jQnPX3ldDMidw1tZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Icccf4U4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30117606A339;
	Wed, 16 Dec 2026 18:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Icccf4U4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851C51F00936;
	Wed, 16 Dec 2026 18:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444069;
	bh=5iCTlOSuiqKzztJtr24nkr9ShaRdZpnSP9yBolp0QKo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Icccf4U41GQYd3gWPnu7zbeeCYEkfh7yAS1N2ixDgg2RVyAqFpISQfdVJtaCShfmS
	 b5BbI9iYlgecEg8XYlGcl+m614Ma2LkSOSbZPm7mVAienoeVu+SFtnqMIUXOl5T0PE
	 szH1Cj0G5PJ3Rvz5lPDThnxZMam8A/ebj6H+SOEw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 572/631] mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC
Date: Wed, 16 Dec 2026 15:52:28 +0100
Message-ID: <20261216145309.416521847@linuxfoundation.org>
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
 
@@ -635,14 +636,16 @@ static int sdmmc_execute_tuning(struct m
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
@@ -748,10 +751,13 @@ void sdmmc_variant_init(struct mmci_host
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


