Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915012;
	b=R7vME7DG0wJzzRaRaM1CC7T0SGjxCoGNSBJOlrVlkbAOwf5sJHohrpLHGpb3IP/V19Fq
	 FTiYdC2z7HrqJdLHtetZjSv31l1GkcGnn31vPuHe0w1y2RN30bcM5su0rdt35oTJb0agg
	 XppALJmPUvohhEJEswErl8iI8ivgvFFnnkMZcRdlJJ3pYGfiVMl2k7eA63MHhlPXv7VZ5
	 mL8aOYJRfCo4tkZ5jKc+C0cFbtOj5A+ttlIM/hbBrbW9S9Vf/oNuwYG62a/q+xv7VWKzB
	 YJ+favS3q29ycCeXXzdcj0U220m8rY6L8htOkSiuJwnALRVoYO86zOUMcasL6+Vu7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GxT4aFYxBOmxXeI8kFSkX9B6v5xLS8v+8I3HzyFiVUI=;
	b=Gv/YGtgQMSbF1sruieT9FUeIAK5X8T3R7M2zooAoExsVLb57OEAI4HymKLI5dH+g4gX6
	 b93ztH/UmLR36rkGUdcwC7FZsJ8B5sp8drvqGhKWC8q9ZcWoAj9sUjf3hUyGSwJkMF5fz
	 HuBhuTSboadiq6+Qu5yrzBAFvAFrdCjMty52cVpV7fRKHiJcBEb+pg5BR6sI8OV8Ev4du
	 fM3U358MjIS2AcCYh12Tsc6tBOLv/ShZRp9tALK9o3Z0BSpXutatc9Cut3X9hVwE2yDEY
	 zN1kBsv5oFNMqUvIjmis/+bJ0AkfmC2u0m1KpiTmuqh+5vRRzgjdX1V1dKNtDSH/GuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U5DKmDdZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABADE606A31A;
	Thu, 10 Dec 2026 15:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U5DKmDdZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7911F0092B;
	Thu, 10 Dec 2026 15:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915012;
	bh=GxT4aFYxBOmxXeI8kFSkX9B6v5xLS8v+8I3HzyFiVUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U5DKmDdZuD1N/AE6AB8FLQYiFZYsFWKeRr3aUBLBGrLJ84YcVmvIFsKkhSbgPrBG3
	 E7fSgnuKJ0gtFAArBlkLkwj15bUsZHfgF4DGMjzuEngR9/zlAfTOM3tRWFk1ol70go
	 NaIt4tmYobdsF3dgzQ7xoiikMTQKl55qlHJe67mY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 434/592] ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params
Date: Thu, 10 Dec 2026 14:38:25 +0100
Message-ID: <20261210134043.262008621@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

[ Upstream commit 0d02516a94b47637acaad8e7a83c3a810402e70a ]

fsl_asrc_dma_hw_params() requests new DMA channels on every call and
overwrites the previous ones, which are leaked when hw_params() is
called again without hw_free(). Its Back-End error path also releases a
channel without clearing the pointer, so the following hw_free()
releases it a second time.

Release the channels of a previous call first, and clear the pointer in
the error path.

Fixes: 3117bb3109dc ("ASoC: fsl_asrc: Add ASRC ASoC CPU DAI and platform drivers")
Fixes: 36124fb19f1a ("ASoC: fsl_asrc_dma: Fix dma_chan leak when config DMA channel failed")
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://patch.msgid.link/20261116093751.138455-4-stefan.ghetu@nxp.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Kept the existing NULL check for the front-end DMA channel request instead of the upstream error-pointer check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc_dma.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
index aba20404c7d71..32f503b5598c7 100644
--- a/sound/soc/fsl/fsl_asrc_dma.c
+++ b/sound/soc/fsl/fsl_asrc_dma.c
@@ -124,6 +124,9 @@ static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
 	return 0;
 }
 
+static int fsl_asrc_dma_hw_free(struct snd_soc_component *component,
+				struct snd_pcm_substream *substream);
+
 static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 				  struct snd_pcm_substream *substream,
 				  struct snd_pcm_hw_params *params)
@@ -190,6 +193,9 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 	dma_params_fe->addr = asrc->paddr + asrc->get_fifo_addr(!dir, index);
 	dma_params_fe->maxburst = dma_params_be->maxburst;
 
+	/* hw_params() may be called again without hw_free() in between */
+	fsl_asrc_dma_hw_free(component, substream);
+
 	pair->dma_chan[!dir] = asrc->get_dma_channel(pair, !dir);
 	if (!pair->dma_chan[!dir]) {
 		dev_err(dev, "failed to request DMA channel\n");
@@ -337,6 +343,7 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 		dev_err(dev, "failed to config DMA channel for Back-End\n");
 		if (pair->req_dma_chan)
 			dma_release_channel(pair->dma_chan[dir]);
+		pair->dma_chan[dir] = NULL;
 		return ret;
 	}
 
-- 
2.53.0



