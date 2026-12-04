Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385022;
	b=ctDii7sX+H50JLBvXDDzoim8PwDH1diIO8dILnExKD60PRGxCIN4dPcu8MDKJc2xWJSL
	 a5uzf3rYM7fRPdg5KE1oH2AvKHYWUKn5grDhEXpTDQKEJfR8YuLBfUxYCPK/TSC67yaXj
	 ZRlPw/v7k+wj09wtDi2yi8PewD1QMj8ivJ9IoL5e6gjTfDs7cd7lMrqIFXNNmGpEvGqTY
	 2tluTE92Kr40h3W28hAeP0VdPoKfckFbk2aXeELiNXb9B9J+YZ5T7dfBpzXO31p3F5E2G
	 dvLCDTMdTWWnBEX9S91CTYy6/f79fFAm60BNGomGHho6CPZC2+9klEOyioyntLbYRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UXuiiqD5oVBllr86k1uyAmy85d5Vu2qsD9rwsjtlj4I=;
	b=b+RLEsUuHzp2kovkOs0IsHp6iikmu0DDc2jcboCo5mKZGPEl6oKp/CkBnJ4NaeNKzoum
	 KA6da0vRRffOtKzACadglfrtysonwT4pWtW86mD9tklZkxG54XEWAq4RZpWkJvMYd1gx0
	 qcubBqqUedwzAfBJamUVKiUKlPOWkNMIxVHaOD7VBO94OUEken81C0Yxzf1A4vk3VWkri
	 Uwj9/Kudp/28aXKsd/oh09CnHnRsnDlhYU+dq3Txo6x5padVI/ssRb2j193cTl32XieJs
	 pMxtG13MIO3/i7X8nMDTUZnGlxI6hgaLM1abCIwvTh458yZv2oaq6CPIvMqB+i368Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sJ/XgrST";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A22606A682;
	Fri,  4 Dec 2026 11:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ/XgrST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719CD1F00A0D;
	Fri,  4 Dec 2026 11:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385021;
	bh=UXuiiqD5oVBllr86k1uyAmy85d5Vu2qsD9rwsjtlj4I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJ/XgrSTQ/WxeDx96YcHFUv6EpJydAGYNC8udRYfr79lzET26kmZsN97xWs+141Tz
	 3BQVM2o1yXtvLaO7bxo5AQ4qAr/YaCZfMF6JaFP0c2/HF8Tcqb2cmDCEJCefMpOBt9
	 Y6npOqwpVrgO9zLu3XHYedT4qiMl0t3cGs7Ii6cU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal@nozomi.space>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0387/1167] ASoC: mediatek: mt8188: Constrain UL8 FE to its back ends capabilities
Date: Fri,  4 Dec 2026 18:56:54 +0900
Message-ID: <20261204100712.104885372@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Michał Kopeć <michal@nozomi.space>

[ Upstream commit 76775717c4adc283d5e7aed469468c8fa1ada4a7 ]

UL8 advertises up to 24 channels, but its only back end, ETDM1_IN,
supports at most 16, and its bit clock is limited to 24.576 MHz.
Without merged constraints, userspace can open UL8 with 48 kHz, 24
channels and 32-bit slots, which then fails in hw_params:

  mtk_dai_etdm_configure bck rate 36864000 not support
  ASoC error (-22): at snd_soc_dai_hw_params() on ETDM1_IN

Set dpcm_merged_chan/rate/format, as the DL front ends already do, so
the FE only offers configurations the back end can accept.

Fixes: 96035d46d4b4 ("ASoC: mediatek: mt8188: add machine driver with mt6359")
Signed-off-by: Michał Kopeć <michal@nozomi.space>
Link: https://patch.msgid.link/20261003194501.832558-4-michal@nozomi.space
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Kept the tree's .dpcm_capture = 1, in the UL8 front-end entry instead of upstream's .capture_only = 1, and added the three dpcm_merged flags after it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/mediatek/mt8188/mt8188-mt6359.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
index 61813b658e3b4..835b683d9108b 100644
--- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
+++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
@@ -900,6 +900,9 @@ static struct snd_soc_dai_link mt8188_mt6359_dai_links[] = {
 		},
 		.dynamic = 1,
 		.dpcm_capture = 1,
+		.dpcm_merged_chan = 1,
+		.dpcm_merged_rate = 1,
+		.dpcm_merged_format = 1,
 		SND_SOC_DAILINK_REG(capture8),
 	},
 	[DAI_LINK_UL9_FE] = {
-- 
2.53.0



