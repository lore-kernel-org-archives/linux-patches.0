Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442243;
	b=19S8f8/Pv5JFBf46V2zDeWQixGuFmv1AKyIlFMlhJUX24+Y3XhxQbDCik/iTjX5LdhV9
	 Rz5gfeKZfAwI/9/q95zRJgqRH1EcAPSZ7uJ56u2TvC0/CQRFSVLl2r1Y8m3GG6EwONOLn
	 SXWkcb4xlfVzHCoiYlgWyYNJ9LacZ45J1dGlcEiOLLfvFWrttAYi56XnFe0vp9wq/D5eT
	 2Bxo/OVWRq3/2QK/Dq7LVNdnAddky5Nd0jHVWXfuD0I4HX6yuNFRMkjsUwdZeFx9RWo/5
	 qgFAz3gdJauc/D6wZEXfnc4n59ZjgfLW5Wpa5eucz9/1mqerwdfCL4By8ROcszta9TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442243;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FFfkBq/iCumVH0iSIfLN5qiL9RFtQUcxNEahL8DaP/0=;
	b=IoiDF8po0vn5k8CJpaOK1bpT/ljWfW2vGyRkd9RPMtHFZw1Hs3yfJJyT1dJ9+RaDYMCH
	 Akh16TwPl0e5xA0G2nV1DVlGu4JpzyM/nWItPfLZ8tzb3ylEOyDhHG7JGKSE791n8Jo5W
	 SmKppSUsYzDBSZ5yffpkrPQGzomU2AkDWlyvQHLoXmltEiVKz35b9oa7gUhMHg3SDnlyD
	 f/JreAuz0HmFF9VjlazxVOXzRPoxgrXWZGFIDKxrS/l+EL6Cd4Mf8H8gMx7P2yPzYvyMK
	 aJJMRD0leU8CIA+PAwaU4icxvt0CywH6X2mq8muUU4FuPn1V9pOdzxq397Jeh8T6RYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ernd5sI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541D0606A33A;
	Wed, 16 Dec 2026 17:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ernd5sI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAB0E1F01566;
	Wed, 16 Dec 2026 17:30:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442243;
	bh=FFfkBq/iCumVH0iSIfLN5qiL9RFtQUcxNEahL8DaP/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ernd5sI/CXV+Fy2lS81mwgdJ/jsXRBjxV1d7+/Tmw1GWZhqwIdk7Ym0/kOzD/vDDK
	 xR+C3P67rojY6ea+BqdTba+C5vW7we1d/IyJKXm1eYOILdYgWf57EE3JCOk8di16OF
	 RB3gWDJJLZ54L0qHPomcwOTAtYGVcijzcPN1skHc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 674/747] mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC
Date: Wed, 16 Dec 2026 15:52:24 +0100
Message-ID: <20261216145323.544063423@linuxfoundation.org>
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


