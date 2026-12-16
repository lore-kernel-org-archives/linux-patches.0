Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438299;
	b=36a/87JMYYVtjXQqpIAMOkYTCWgbhs+/BgQVEdW89tf5xhlcxOkO3MlJLufnudPi+h98
	 wdNhmgaiDx3CeiNePotgDWZzAbIxqB00R1AjB+0om79omDLIGBO7sVQxAQGNGHzeidV13
	 x7qc7h9jNMaAXSzeuO9E9dSeI7KLIhb2KAvhhNGBy2ccF73dwQSydXhh2q7sW9TiQbsYH
	 8IEA3N8XczDa4qcPXUAv0LiW3ipbAt1tL62Wsjn/FKjMfaU8nYLFPR0je1R/oKiUm40fg
	 0On1gNkwVma2EB9x+kfS8vtyofgYxg4M/9yRH2pYmu7TieoAJ0ymgvTWezXeCL3V9Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gfohZAoR+EzQCO1rb+rke4s7eLY75ednLpmAdb/01ko=;
	b=PHmnkUgNH72xyNvqLlMGEPf4fOY8xsw/KPaV4oNgj8t6b7I7Bj9Sbb0AJeQXWbT7mtlz
	 BHdGh4yz5zcCaOGgbfnKhg5nb4cHNnokhlhok93wgDiXMG9GuckcF/+MZ5N+pHfk7XBh0
	 I3guSiiK0gsGLYX4/vJ70sSnLZUacGgHBhql0vtTnyTpgoeO/wUjj6oEOaF25r8d9R2up
	 e1GKfow3/5w1vgY4k12EEajULQCF1Q9Ntva6NPHN+lTJYNxOIFPYLmYSiCJvWe86eqbM0
	 +9zPAJ5KbajbdWaOJbbT6ySo948m7mdN8vZjtJFqUOndZEr3wFQ6ncRQk+vasAQOY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0RDztKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA37606A31D;
	Wed, 16 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z0RDztKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1CF01F00936;
	Wed, 16 Dec 2026 16:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438299;
	bh=gfohZAoR+EzQCO1rb+rke4s7eLY75ednLpmAdb/01ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z0RDztKDECCqC7lHEJky0lSOsDXxwy7B3yTa+CscY6kDnnGP4Kfs5hRV9yOOXOhEj
	 2w//5Arpslc3wilSdKmzimbVA3IE2lqeJzbvIiSp6MyhjYmqiCQklhHAbnxdijmN0E
	 GVWEupcupV5S7UcafrMXMq3Qaz5dIzP3OoZmWkxg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 293/986] ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error
Date: Wed, 16 Dec 2026 15:42:32 +0100
Message-ID: <20261216145336.350986339@linuxfoundation.org>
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

From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

[ Upstream commit 1d1b67dcd40ae9a8dfcc823d913852b2ead05bcb ]

mtk_dai_hdmitx_dptx_startup(), used by both ETDM3_OUT and DPTX DAI as
startup callbacks, calls mtk_dai_etdm_enable_mclk() to enable the MCLK
clock linked to the giveb DAI.
For ETDM3_OUT DAI case, mtk_dai_etdm_enable_mclk() always returns
EINVAL error because no clock divider is mapped for this DAI in
mtk_dai_etdm_get_clkdiv_id_by_dai_id(), contrary to DPTX DAI that has
one mapped, and this lookup failure is processed as an error.

Since commit 1d6f1785d903 ("ASoC: mediatek: mt8195: Fix HDMI TX startup
error handling"), mtk_dai_hdmitx_dptx_startup() now propagates the
error returned by mtk_dai_etdm_enable_mclk() and it leads the ETDM3_OUT
DAI startup to fail systematically. The error was previously present
but since it was silently ignored, the startup sequence could continue
anyway.

Same thing also occurs in mtk_dai_hdmitx_dptx_shutdown(), when calling
mtk_dai_etdm_disable_mclk(), that also returns EINVAL for this DAI and
for the same reason. But its return code is not checked in
mtk_dai_hdmitx_dptx_shutdown, so the error has no effect.

Since there is no need to enable or disable the MCLK for ETDM3_OUT DAI,
and no benefit to handle a systematic error, that could be avoided in
the first place, add dedicated startup and shutdown callbacks to only
perform the needed actions for this DAI.

Fixes: 1d6f1785d903 ("ASoC: mediatek: mt8195: Fix HDMI TX startup error handling")
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Acked-by: bui duc phuc <phucduc.bui@gmail.com>
Link: https://patch.msgid.link/20261112-mt8195-dai-etdm-fix-startup-v1-1-2a9fb98b9f6e@collabora.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/mediatek/mt8195/mt8195-dai-etdm.c | 30 +++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c b/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c
index b796c1de70379..8d5b692a90f44 100644
--- a/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c
+++ b/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c
@@ -2360,6 +2360,32 @@ static void mtk_dai_hdmitx_dptx_shutdown(struct snd_pcm_substream *substream,
 		mt8195_afe_disable_clk(afe, afe_priv->clk[cg_id]);
 }
 
+static int mtk_dai_etdm3_startup(struct snd_pcm_substream *substream,
+				       struct snd_soc_dai *dai)
+{
+	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	struct mt8195_afe_private *afe_priv = afe->platform_priv;
+	int cg_id = mtk_dai_etdm_get_cg_id_by_dai_id(dai->id);
+
+	if (cg_id < 0)
+		return -EINVAL;
+
+	return mt8195_afe_enable_clk(afe, afe_priv->clk[cg_id]);
+}
+
+static void mtk_dai_etdm3_shutdown(struct snd_pcm_substream *substream,
+					 struct snd_soc_dai *dai)
+{
+	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	struct mt8195_afe_private *afe_priv = afe->platform_priv;
+	int cg_id = mtk_dai_etdm_get_cg_id_by_dai_id(dai->id);
+
+	if (cg_id < 0)
+		return;
+
+	mt8195_afe_disable_clk(afe, afe_priv->clk[cg_id]);
+}
+
 static unsigned int mtk_dai_get_dptx_ch_en(unsigned int channel)
 {
 	switch (channel) {
@@ -2546,8 +2572,8 @@ static const struct snd_soc_dai_ops mtk_dai_hdmitx_dptx_ops = {
 
 static const struct snd_soc_dai_ops mtk_dai_hdmitx_dptx_ops2 = {
 	.probe		= mtk_dai_etdm_probe,
-	.startup	= mtk_dai_hdmitx_dptx_startup,
-	.shutdown	= mtk_dai_hdmitx_dptx_shutdown,
+	.startup	= mtk_dai_etdm3_startup,
+	.shutdown	= mtk_dai_etdm3_shutdown,
 	.hw_params	= mtk_dai_hdmitx_dptx_hw_params,
 	.trigger	= mtk_dai_hdmitx_dptx_trigger,
 	.set_sysclk	= mtk_dai_hdmitx_dptx_set_sysclk,
-- 
2.53.0



