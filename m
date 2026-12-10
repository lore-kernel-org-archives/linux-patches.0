Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914731;
	b=jPz6hD2gFW67zgQkUetL1E4yLaCT/MWdmulUy/nuz4AlAkKODDaBKo/E9+Agoqgonz0W
	 yI4WSIEH/eCyFul0IBD+XTbB7uN0n8vJMDZ2l+wTkzLsxKMihns/SdFoQ/4GmtGO617nw
	 xb2pHx8DN3+4vi9xpDyv94Gu6N+rVaEm2oKlTCC6upkTW/ZlWk4lkVuAYEcrq8LIF62qJ
	 7FNTveD+DioAtptWrDe/eh6aXZDm8ZpDdoZQwkH+a9ZZgY1DZK8C6SSKNrDL4Rw0VaxDp
	 JwbyZ0XoSYtMmQJxf2koJJsAo3zUqWZgWXQgOEcNPs/qBmiKg3RgHz0Zsfy5zwb6d6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Arglw5OylqqXr7GAv+MuJcHRyfZ0Oo6nAJ9E1xKu2I=;
	b=abmmJ7HZZQeMvME8CqXwQ0/4gGVXPC0sc4H1Ku9davyl5FsIn5OwhVgHbGQk3oyNZ+4Z
	 ld5N7JiBYRum18x3gahpQmvHDzMsAenHctKoZj6blTWaiDdPFyvR8kc3YJCiQlrdW+chM
	 5GBnNI9Fe9afG8hbXoLHFW7fpkpoAqFKbeU2vi2L6u7z4qCaWs8O8mVlHNIktsSYdg8dl
	 ZGwQ9GBZ1/6Ffq7+SNpdpWwqqXeWoPEwtPKTyDZset2CQE/0xYp1vKcMitrOsxLZPyppo
	 2xHaCUkgmXaFitz8IhBR6xqeby9PQ42S5yQLkp9bEXZ//tQX+J700O/c4FQHNaxVZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gScxDf2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0297160A5BC2;
	Thu, 10 Dec 2026 14:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gScxDf2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F3F1F00A2C;
	Thu, 10 Dec 2026 14:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914730;
	bh=8Arglw5OylqqXr7GAv+MuJcHRyfZ0Oo6nAJ9E1xKu2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gScxDf2UI7QH5aGj3zQizL2rkZx9c3j4kx4T/momfealRI9qTAkHzV9MR4wqkgxjJ
	 4COKedQOL70w9FiumJqWS/A81uofPEzuDsbs/EwGPX/Gih9l0enH4I5L2odXOxWKox
	 HFo5JyPBk4KEqKcqVIEIRP3CTubxqMmr9bCC+nqQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tyler Baker <tyler.baker@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 372/592] ASoC: qcom: x1e80100: recreate the headset jack on card rebind
Date: Thu, 10 Dec 2026 14:37:23 +0100
Message-ID: <20261210134041.775747328@linuxfoundation.org>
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

From: Tyler Baker <tyler.baker@oss.qualcomm.com>

[ Upstream commit 704251f9dad3cb5f93ef64ff2d547868d42de319 ]

The headset jack is only created while jack_setup is false and nothing
clears it, so after a card rebind it is not created again and the
codecs keep a pointer to the freed jack.

Clear it on link exit, as sc8280xp does.

Fixes: 6b9dc2da6657 ("ASoC: qcom: Add x1e80100 sound machine driver")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Link: https://patch.msgid.link/20261106054333.2748248-3-tyler.baker@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Replaced the unavailable qcom_snd_headset_jack_cleanup() call with its inline loop over codec DAIs. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/qcom/x1e80100.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 3645fafcd45a5..712b9071fc720 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -50,6 +50,26 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
 }
 
+static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
+{
+	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
+	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
+	struct snd_soc_dai *codec_dai;
+	int i;
+
+	switch (cpu_dai->id) {
+	case DISPLAY_PORT_RX_0:
+	case DISPLAY_PORT_RX_1 ... DISPLAY_PORT_RX_7:
+		return;
+	default:
+		break;
+	}
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai)
+		snd_soc_component_set_jack(codec_dai->component, NULL, NULL);
+	data->jack_setup = false;
+}
+
 static void x1e80100_snd_shutdown(struct snd_pcm_substream *substream)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
@@ -150,6 +170,7 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 	for_each_card_prelinks(card, i, link) {
 		if (link->no_pcm == 1) {
 			link->init = x1e80100_snd_init;
+			link->exit = x1e80100_snd_exit;
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
-- 
2.53.0



