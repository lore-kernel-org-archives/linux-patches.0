Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385199;
	b=XV0JSPHyWbVXlgQBpf+KZDe3OcK2vA6x6yeUQ7ITJAarua4/pL3w0w3XDjOgbrrDtEqs
	 xsUdfD3IixSoGGsEuEgH7mlQhAyS69ERr/H5/KYQU4ZGWQNROZLgCMYdfq4Gw5XO8q9IR
	 S+IBZAJRuTwiDZhd+G2Ji8IkpyDXVT0QgqIBfQdKfV/FsPAzYqoKaqL5w0xrSYhKHnqgr
	 PvyPH+LJafriZJjJv+LQOAsT3OxVLeQs3A1uNUzLypR26aEhDMOI8h3LizruSHEJa9nyj
	 2BF1OaOiVPHzHSTcXOo7GLUC8ICcsc5UtEIOK85EpEiIszSC9M4Co6Ez+ptHTqgzbUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385199;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XH6TRPq7ZPyDui0LaLfhmllDhEjPzheJ5Ne2D5zLG1g=;
	b=FLgpLQTr9CdSzO1FcB+IEHrTtWzEIERGgEfz7x2aQ5gSB4zInSwna7vsZoWidF3bmayP
	 5mw3RqKZFS7xwyNEpHARqJ9jOmFJUfc1fjeYG7AqoNYujWU5OIFSxJHr9M55JHuUa4T9K
	 S7TkS39XlRoHMTGApp23JLLf088AnnG17gjoNQwP2YpGam3xkIku1CYmzrkioR1JCRslo
	 BNsdfqfl3FilhMMyc9NAHBDDHz67vRGsFLa3M69LdaUKk8bv+o2FNki6lO1S2PniJvk1d
	 dUTWnkU9lULvbeZE40EjE0MrTnOboA+r8Oih8p1RVVrXNdaggot8jIaqogrN4XPejNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xTGDyGDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EFE606A32C;
	Fri,  4 Dec 2026 11:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xTGDyGDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20171F00931;
	Fri,  4 Dec 2026 11:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385199;
	bh=XH6TRPq7ZPyDui0LaLfhmllDhEjPzheJ5Ne2D5zLG1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xTGDyGDQsHVRFaEAxlxEj37WwVKoxhvSkJ63HebQ7ZUrTwywROkGBHkGiGROLcz7S
	 0VHqZDLk9EeDSxQfvZ4oHlQWpEk38K51Y5GanA52kqcSuxDYvjDoCRYEwjrRi/8LBE
	 h+KImzxt/yY4S3iB5uv/M7Ngu/k31S5grzqEcsqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haotian Zhang <vulab@iscas.ac.cn>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0419/1167] ASoC: rockchip: fix device node reference leak in rk3288_hdmi_analog
Date: Fri,  4 Dec 2026 18:57:26 +0900
Message-ID: <20261204100712.935615626@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Kept the existing dev_err() calls instead of dev_err_probe() in two hunks, and used .remove_new rather than .remove for the void remove callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/rockchip/rk3288_hdmi_analog.c | 36 ++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index 0c6bd9a019dbe..58b2dbea473da 100644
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
@@ -243,17 +245,36 @@ static int snd_rk_mc_probe(struct platform_device *pdev)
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
 
 	return 0;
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
+static void snd_rk_mc_remove(struct platform_device *pdev)
+{
+	of_node_put(rk_dailink.cpus->of_node);
+	rk_dailink.cpus->of_node = NULL;
+	of_node_put(rk_dailink.codecs[0].of_node);
+	rk_dailink.codecs[0].of_node = NULL;
 }
 
 static const struct of_device_id rockchip_sound_of_match[] = {
@@ -265,6 +286,7 @@ MODULE_DEVICE_TABLE(of, rockchip_sound_of_match);
 
 static struct platform_driver rockchip_sound_driver = {
 	.probe = snd_rk_mc_probe,
+	.remove_new = snd_rk_mc_remove,
 	.driver = {
 		.name = DRV_NAME,
 		.pm = &snd_soc_pm_ops,
-- 
2.53.0



