Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387897;
	b=HpUYyMegGWNALI9j4WfaCkFgHGjfLSfjjyO0KiKbP+yOGgKahsizjAojoxM9ywxC3Kyg
	 YLlMmTN7kGGIvy16XZTCPyWwoVch7BHtp1DyYBPhjyqZcJc0irWX7j9pfsj2htETzsV3P
	 A7bVBPgTcLXDQi0hIvyXO6sAL4eRUi4KahrUZp6OY4hJmuXdDwv1kJASxjA55eTZCL83S
	 eT23xx2FtH8V6E2BbPPoe1k3prf4Mt2kW2n4CeCLPd4kwQZISHOXst1AdCtJ68yjkpg5O
	 zMIaVOeuKCUBoDcJGDcTug8ZPaWIK8R6iLFhPeN1Vv9THNx4sAQGcL2TvxDKRfLydgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnQ5bWKsEuCdjoq8phUK/WRYWwci7Ohv9q/Wu5DlgOg=;
	b=IGC6yAVj1S0BQpZ4dSdj3NUb3P36R9axTC8JmBAIbaH1MMgTkJMxd+WnClb+o0khuDwi
	 thau4qwtirYQbSDGWYC4JtW9aP/MLgWZ74a6OxvZAspSommnf1DGRLwLUNtS/W5gU0OMo
	 BGTOd/5OHtgZqJWY9SdyPwGJHZTvu7SSv+FomlRbs8x23QuTpdtwswdsFR+B8JZQEFOMk
	 y42p8nRk4dx+OidwxJQDlDgOND4ZG2faqKyKrI1VB11PbLIbDxe8wwE/5qOfSA7jEL+rA
	 ujEGUdfM3tsbF9hCg/Ay3fw4KnMwF0MIrU7E7fcnGst6AXwAgbWKT+aoVDu870B3Cpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+JZBEqb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A51A606A322;
	Fri,  4 Dec 2026 12:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e+JZBEqb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D504A1F000C2;
	Fri,  4 Dec 2026 12:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387897;
	bh=MnQ5bWKsEuCdjoq8phUK/WRYWwci7Ohv9q/Wu5DlgOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e+JZBEqbu7lfqBlYktggO+SQnBTIPqfBVg26afxmYAyzc8mpB1uebSY8oh5tDi5uP
	 VDT8MJ8g/LpaDFJb3272e7p+zQoUWSvWr+h+Knt7gIPtl9XMC9C8PhvjCeKkA/3Uyw
	 a2PdjnhQg0cJY4G7qQxfNXAe2XPG/JOQvAfP735M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haotian Zhang <vulab@iscas.ac.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0401/1059] ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog
Date: Fri,  4 Dec 2026 18:58:52 +0900
Message-ID: <20261204100654.719360610@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Haotian Zhang <vulab@iscas.ac.cn>

[ Upstream commit f15b2df0b940cb2c01797f78791de3279d514086 ]

snd_rk_mc_probe() acquires references to the codec and CPU device nodes
with of_parse_phandle() and stores them in the static rk_dailink, but the
driver never calls of_node_put() on them. All error paths and the success
path simply return, and the driver has no remove callback, so the
references are leaked for the whole lifetime of the card and each failed
or repeated probe leaks another pair. The same pattern was fixed for the
sibling rockchip_rt5645.c driver.

Release the codec and CPU device nodes on every probe error path and in a
new remove callback, and also drop the extra reference placed in args.np
by of_parse_phandle_with_fixed_args().

Fixes: eaae2ea73593 ("ASoC: rockchip: Add machine driver for RK3288 boards that use analog/HDMI")
Assisted-by: DeepSeek-V4.1-Flash
Signed-off-by: Haotian Zhang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261008181459.2762862-1-vulab@iscas.ac.cn
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Added a .remove callback returning int (old platform_driver API) and kept dev_err() plus return ret at the codec_dai_name site, using a goto instead of dev_err_probe(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/rk3288_hdmi_analog.c | 38 ++++++++++++++++++++-----
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index 0c6bd9a019dbe..90fc4691e63a5 100644
--- a/sound/soc/rockchip/rk3288_hdmi_analog.c
+++ b/sound/soc/rockchip/rk3288_hdmi_analog.c
@@ -220,13 +220,14 @@ static int snd_rk_mc_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev,
 			"Unable to parse property 'rockchip,audio-codec'\n");
-		return ret;
+		goto put_codec_of_node;
 	}
 
 	ret = snd_soc_get_dai_name(&args, &rk_dailink.codecs[0].dai_name);
+	of_node_put(args.np);
 	if (ret) {
 		dev_err(&pdev->dev, "Unable to get codec_dai_name\n");
-		return ret;
+		goto put_codec_of_node;
 	}
 
 	rk_dailink.cpus->of_node = of_parse_phandle(np, "rockchip,i2s-controller",
@@ -234,7 +235,8 @@ static int snd_rk_mc_probe(struct platform_device *pdev)
 	if (!rk_dailink.cpus->of_node) {
 		dev_err(&pdev->dev,
 			"Property 'rockchip,i2s-controller' missing or invalid\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto put_codec_of_node;
 	}
 
 	rk_dailink.platforms->of_node = rk_dailink.cpus->of_node;
@@ -243,15 +245,36 @@ static int snd_rk_mc_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(&pdev->dev,
 			"Unable to parse 'rockchip,routing' property\n");
-		return ret;
+		goto put_cpu_of_node;
 	}
 
 	snd_soc_card_set_drvdata(card, machine);
 
 	ret = devm_snd_soc_register_card(&pdev->dev, card);
-	if (ret)
-		return dev_err_probe(&pdev->dev, ret,
-				     "Soc register card failed\n");
+	if (ret) {
+		dev_err_probe(&pdev->dev, ret,
+			      "Soc register card failed\n");
+		goto put_cpu_of_node;
+	}
+
+	return 0;
+
+put_cpu_of_node:
+	of_node_put(rk_dailink.cpus->of_node);
+	rk_dailink.cpus->of_node = NULL;
+put_codec_of_node:
+	of_node_put(rk_dailink.codecs[0].of_node);
+	rk_dailink.codecs[0].of_node = NULL;
+
+	return ret;
+}
+
+static int snd_rk_mc_remove(struct platform_device *pdev)
+{
+	of_node_put(rk_dailink.cpus->of_node);
+	rk_dailink.cpus->of_node = NULL;
+	of_node_put(rk_dailink.codecs[0].of_node);
+	rk_dailink.codecs[0].of_node = NULL;
 
 	return 0;
 }
@@ -265,6 +288,7 @@ MODULE_DEVICE_TABLE(of, rockchip_sound_of_match);
 
 static struct platform_driver rockchip_sound_driver = {
 	.probe = snd_rk_mc_probe,
+	.remove = snd_rk_mc_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.pm = &snd_soc_pm_ops,
-- 
2.53.0



