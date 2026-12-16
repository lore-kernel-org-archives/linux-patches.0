Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433735;
	b=DEbHxVNwlF7QeUyl0QBuIYGoDtqbdvPurlpnPb45ZYqcP8iaoK9AN6GFluB8TmQZZH7M
	 NVDgOIVwlSeDs8m2/kZ7R7TFKcHP1ss455qJm9NZvVeZCIlBjv1bDU4yfKmOtMoy83Fne
	 Og7xRAV93mVc+wxUEhFWSvZM1PdTeIT4kV9c9eDwZKBVhSMTOOYeb8cFK5TZR8lOjU2Zq
	 Yy24V76iq8zJ7XT1HXTPoMjcxnHVWCrjXFWN9aZcZ3MRU4FDYYZ9NVLQdpHSr0A14hVD5
	 qFCQe7cKOSi754iLHhMjqvAL32RQcptOvWJ2YHlgVilfsVI7EIPutTdWwWYhg8GQj9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0h8UV37RY9GwvDeYIuOkhijli13NUz5ZzWuyroMTXw=;
	b=WfTzKnj769W1FclsokN52Du6a334wH7cpvULVc1p1Aj+KfLcEChzc3jM04iYqkDsSxSP
	 14SZPeirnRDGVa4wVrNZHSGOgvISvRBCRgUdx2m1CLlCLVOq5JJwE6/3ARYi+pqrz9fvi
	 6xZyLM20GJtOjRNrn8GQeshwYfYf4dTA8suKuRUEiNKFERFR782Y91n3SxBXsA55C9yJ5
	 oalBn0xYVa6K5K0fTA3ikB+vPb5S47xuJvgigwQfmaQjI4UxvE0SkcFAYMqlihA5Z2Sj1
	 CAvi/MzTsJ2etwUdHIDkUCq9NrVKUzqbyQQYM0+k63Pb2uqs/DaN9uBDQums9dbB0cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Gg/45FKs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C1F606A31D;
	Wed, 16 Dec 2026 15:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gg/45FKs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40E701F00936;
	Wed, 16 Dec 2026 15:08:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433734;
	bh=k0h8UV37RY9GwvDeYIuOkhijli13NUz5ZzWuyroMTXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gg/45FKsUYMVbUNIPe9e5yKAoeCUpMw+aKBI4Gt/2+volEI4SDiHDWigYRBUlOdKE
	 X9WxyuFNzKJYfhww0cVNpJBxvGAmhoE3WPEk0NmMQDP3YVjxY/Rbz5OKjc4rssMekb
	 lumeQ7A3xURX8ZIEXWlA1Cb6iOxWoH+qioNuLVxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0310/1124] ASoC: mediatek: mt8195: Fix ETDM3_OUT DAI startup error
Date: Wed, 16 Dec 2026 15:40:51 +0100
Message-ID: <20261216145350.217589648@linuxfoundation.org>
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
index 8fa830a575029..b0c4c3136147e 100644
--- a/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c
+++ b/sound/soc/mediatek/mt8195/mt8195-dai-etdm.c
@@ -2355,6 +2355,32 @@ static void mtk_dai_hdmitx_dptx_shutdown(struct snd_pcm_substream *substream,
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
@@ -2541,8 +2567,8 @@ static const struct snd_soc_dai_ops mtk_dai_hdmitx_dptx_ops = {
 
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



