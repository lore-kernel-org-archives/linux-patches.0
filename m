Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917650;
	b=kMP5V88ShvRdTbqS4lfZcfLBHVhSi/WpB+92dpjy7xhcGtnzlN/oGBNkxtA372lCqnpS
	 PNRolPC2jQy+3yvlu1LqCMafOeLXne87fp7mkcoNB47vjmP8DsDPCJzYwl6MKXnvnVCI2
	 GMmtDQ07rIld7frmMADj1JoLyigKHJ30oM6fCPhZBuwvMLJzX7hvfVoqkB3X31IAxfvzx
	 87g1EHqRCI8YrK6Kd85Bd+TcmHy/Jz/CSDYN2mpmYNsZBF8MrrlMZkw/yZkK3Dccwz1sW
	 A0A/zIcWYhKJEc4x8u5SFwW3NB7Y6wtn4QTSiWQu5TEYi1BpwhwmLTO5k9w85eZWxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4LKii2OjtM4Q92aePP4vszJexCBchGZDoc4vqILFWbc=;
	b=utKsUzkc0cYB8T9PqKlyxCNUdtiSwyZ/fLypPCXXCRmf/5czAK5mHTLZQFEgWUkRDQsk
	 JSBhoEJPe2Ir3p5wUj2n43D9Qlz4or7fVABry9l8ifqO60YIiW/O1BkBjChHVOh7G6otJ
	 LuuH3sPWCyP99aA/qmebM0x/p75GNEDq3ELlOlMppe/TBumS6hth2iGWe+bgtxXPgyCbe
	 7sz5/phlsW2XkCwvSA9eTARRGJohVOdbnQI8aEAdvMpnvlm+xkROK2ft9vM32Bx+feua6
	 BKfpZWaKXxY+qPCjjGYM1khUKRwUReaYwUvx7rbxErW/Inc1WpDnL2h12g7SzSkNbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rJ83a6pG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE89A606A339;
	Thu, 10 Dec 2026 15:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rJ83a6pG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1272D1F0092B;
	Thu, 10 Dec 2026 15:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917650;
	bh=4LKii2OjtM4Q92aePP4vszJexCBchGZDoc4vqILFWbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rJ83a6pGS9blfq3Hx0OD35jnH/cmDJCWpIcQcRcaPByv4TZMwJCYJvTcfd2PZ9AV4
	 hru0qQb8YvwEY4gxFc0ELEt++T05Tqu+bgsBweUpoDt/1C1zexqizJvLUUOFGzImzS
	 7mvDTTnny5zmS1QuETPgc78/qlDX4fnl5cnF0oiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 304/443] ASoC: fsl_asrc_dma: release DMA channels on repeated hw_params
Date: Thu, 10 Dec 2026 14:38:27 +0100
Message-ID: <20261210134028.189244566@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
[ sashal: kept the older NULL-check form of the front-end DMA channel request and added only the new release_chans call, skipping upstream's tmp_chan/IS_ERR rework. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/fsl/fsl_asrc_dma.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/sound/soc/fsl/fsl_asrc_dma.c b/sound/soc/fsl/fsl_asrc_dma.c
index 7c6f12816deda..891b0761b3a08 100644
--- a/sound/soc/fsl/fsl_asrc_dma.c
+++ b/sound/soc/fsl/fsl_asrc_dma.c
@@ -124,6 +124,19 @@ static int fsl_asrc_dma_trigger(struct snd_soc_component *component,
 	return 0;
 }
 
+static void fsl_asrc_dma_release_chans(struct fsl_asrc_pair *pair, u8 dir)
+{
+	if (pair->dma_chan[!dir])
+		dma_release_channel(pair->dma_chan[!dir]);
+
+	/* release dev_to_dev chan if we aren't reusing the Back-End one */
+	if (pair->dma_chan[dir] && pair->req_dma_chan)
+		dma_release_channel(pair->dma_chan[dir]);
+
+	pair->dma_chan[!dir] = NULL;
+	pair->dma_chan[dir] = NULL;
+}
+
 static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 				  struct snd_pcm_substream *substream,
 				  struct snd_pcm_hw_params *params)
@@ -177,6 +190,9 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 	dma_params_fe->addr = asrc->paddr + asrc->get_fifo_addr(!dir, index);
 	dma_params_fe->maxburst = dma_params_be->maxburst;
 
+	/* hw_params() may be called again without hw_free() in between */
+	fsl_asrc_dma_release_chans(pair, dir);
+
 	pair->dma_chan[!dir] = asrc->get_dma_channel(pair, !dir);
 	if (!pair->dma_chan[!dir]) {
 		dev_err(dev, "failed to request DMA channel\n");
@@ -324,6 +340,7 @@ static int fsl_asrc_dma_hw_params(struct snd_soc_component *component,
 		dev_err(dev, "failed to config DMA channel for Back-End\n");
 		if (pair->req_dma_chan)
 			dma_release_channel(pair->dma_chan[dir]);
+		pair->dma_chan[dir] = NULL;
 		return ret;
 	}
 
@@ -338,15 +355,7 @@ static int fsl_asrc_dma_hw_free(struct snd_soc_component *component,
 	struct fsl_asrc_pair *pair = runtime->private_data;
 	u8 dir = tx ? OUT : IN;
 
-	if (pair->dma_chan[!dir])
-		dma_release_channel(pair->dma_chan[!dir]);
-
-	/* release dev_to_dev chan if we aren't reusing the Back-End one */
-	if (pair->dma_chan[dir] && pair->req_dma_chan)
-		dma_release_channel(pair->dma_chan[dir]);
-
-	pair->dma_chan[!dir] = NULL;
-	pair->dma_chan[dir] = NULL;
+	fsl_asrc_dma_release_chans(pair, dir);
 
 	return 0;
 }
-- 
2.53.0



