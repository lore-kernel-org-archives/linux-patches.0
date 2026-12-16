Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436054;
	b=Jf6USfmP8LRqPTRQcTCwcwlFVuYCSFkdYiTk9UgaY2/b73Aa+Xd8mzPC03Atpk5cy/f4
	 3OEE4n9+3tz9qELDoUZfnhpywVDhO/gt7GzH6WqPyAWy/518r2ZXY2chIBspXWQf0Ows7
	 FCQj56Jz0CcrDP2NaCN1LhV7+a/rUNAfkB5fGsMIYEvuez+nNYd8RuRPA31Hjwwgz1q5f
	 U5CdF0igUM3hSSk1P068PrNZ4J9l5K/sFFysFKFFBC8KRuTYvtFNeTiShi/Wj28TSj8Wi
	 YoDGNL8nA3XLo3t9CfAC/yjZVg7trlAQ0C+N9461HUDvDeDlrQv90r/EiYoNK++DuDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436054;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b6ZVnlRvF4gStaOTNVU3/F3+jrno1oz5PvQ3DgzHctM=;
	b=W5zs6mksL5ovOmFR2d0Wwl3i0e7XAzPc71TebLeQrfrym841GngzwOmgmwSTwLoRGm4U
	 CqKxX/5/98a5F5bZNj2XglohsqsxIoCE/oHEHJqTFZCUgklC1ux6JDp+1l+yKRiOFBLy+
	 KsXDcBmbDmGqiyIg9BAdr8HzjmZVG/GdhvC+ai1IfG27bTLu6hVHAha5M75FezbAiQvoN
	 c9QbetWL9U1Xtf5jn23sJFYjNmZgtsygXMOKEhfVvKiwiw8u1DDZvS3ZZ4qG61zEnGb3o
	 XNM+eBRZIPv3BmM2qEBOuR5v+T7hapqylJHfCJ+UG6u6VzOPMV0K5OUd++yJf1lQ9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KtbiayWD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F64E606A321;
	Wed, 16 Dec 2026 15:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KtbiayWD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924C81F01562;
	Wed, 16 Dec 2026 15:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436054;
	bh=b6ZVnlRvF4gStaOTNVU3/F3+jrno1oz5PvQ3DgzHctM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KtbiayWDhsgx8he3oP9Ko942Iv8IfWLhvWW+nnxDqEt0H5pQFaGDTvUdDwVisbgMc
	 P+xo2MZqnAvl+RMmpulPwR/pdEgnIJlTNkqbVNaXf6PpAqGJrlGVF1WjEo4aAy1iow
	 CBp0M8ae0HTSE9gvBcpwY8gDBvQG2j+1SSNHLEQM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	Mateusz Nowicki <mateusz.nowicki@posteo.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0919/1124] mmc: mmci: stm32: use the delay block above 100 MHz on stm32mp25 SoC
Date: Wed, 16 Dec 2026 15:51:00 +0100
Message-ID: <20261216145405.817316597@linuxfoundation.org>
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


