Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869237;
	b=Ior9JavanFROsugl0Em3AXYhXNd6EIopBxruD9V2XIj9HNoewf9EJ7onGphemOdK7AiS
	 vtV9rhPv0tszU5XXSKKBq5NImfAP/atxMFMyU+Guba8pwQf3akIFpLb3OrS/gRr20/Fnp
	 LqejlZPaHSmhWJoEw3jeClYGXsXs59zYPZ03WRSvnlHrwLJCYDO6hWZc81wg0xGAPq7q9
	 r6/spw6hsH2bPqGocDj1kfKuOH5rnBdKUUFOZFoqfR2ojy/PCTNlS/ol5IEmOJRAiLC24
	 OdKjUfwRx6yBKNIMXPNn5G4BpL/cnY/Joxsk9J08f74mWMj7yS0VMPRQDdPzt+Ty9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SY9TN13aoqyMmtv1gyeKTCGGXQspmB9s1I0dipRgRPE=;
	b=GH0K/cf5+WQBosQTlxiftwJUXkRO3upcAKOnd7RJiyt0Ve4q7KxdeYlBWbX88jJ6Hbwt
	 yG6wRkS8CTtQ71qUWzZAWAIqSDYy91dg6eS+lhx5ziQBFrsFrDQKDDdH0kUb3X/h1PyRs
	 KMYubeE8m0lewNGjqVBQKvlZMipRx88BP4Ly/vltFZNLBBquXiB/f3DODXUu/Y+LsIAPz
	 Iux4oNjyirDviAurAjc7sPXDDhvNfwLgndjJXcJNyseXFmO2G+Gdayv7IZ8XyJBE3uR6b
	 jpE4VciUP3QiK0t4wBG3fSvkq1iuJ4G/UfArIwGV39+jtTo0UmLKBDGnRIKi5NFijBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1hjFE2hZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572EC606A31A;
	Mon, 21 Dec 2026 16:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1hjFE2hZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9BF81F000D9;
	Mon, 21 Dec 2026 16:07:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869237;
	bh=SY9TN13aoqyMmtv1gyeKTCGGXQspmB9s1I0dipRgRPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1hjFE2hZOCPY0QtbCLI7l4JBjHsIuro2OmmL4A+1SnahuXkWngk+uCuYNbPSJuCkp
	 sFONviXIjLnENn3YzJDy+3UjZ1UTaHIAnRDl1RQ+zVcSfouw8DkYcA907AwKjqUPsl
	 m6aX/8j37jVkkEBScYYX/YjXgnj2ymM2a2FxRPHY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Valery Teslenko <teslenko.70@mail.ru>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 271/359] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9
Date: Mon, 21 Dec 2026 16:52:51 +0100
Message-ID: <20261221155112.343776688@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Valery Teslenko <teslenko.70@mail.ru>

[ Upstream commit be5c4810e92e3a5e68109f9a45a13cc9d5d3e284 ]

On the Huawei BOM-WXX9 (M1010) the headphone amplifier enable GPIO
(_CRS GpioIo entry 1) is active low, while the driver unconditionally
configures it as active high. As a result the headphone amplifier is
driven with inverted polarity and there is no sound from the headphone
jack.

Add an ES83XX_HP_ACTIVE_LOW quirk bit and enable it for this model.
Speaker GPIO polarity is unchanged.

Tested on Huawei BOM-WXX9 (M1010) with kernel 7.3.8: with the quirk
applied, headphone output works.

Signed-off-by: Valery Teslenko <teslenko.70@mail.ru>
Fixes: 54fcd9dd44b2 ("ASoC: amd: acp: Add machine driver that enables sound for systems with a ES8336 codec")
Link: https://patch.msgid.link/20261211-for-next-v1-1-17a958c7598f@mail.ru
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index 80985d044896c..0ca461411ef3e 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -30,6 +30,7 @@
 
 #define ES83XX_ENABLE_DMIC	BIT(4)
 #define ES83XX_48_MHZ_MCLK	BIT(5)
+#define ES83XX_HP_ACTIVE_LOW	BIT(6)
 
 struct acp3x_es83xx_private {
 	bool speaker_on;
@@ -237,7 +238,7 @@ static int acp3x_es83xx_configure_gpios(struct acp3x_es83xx_private *priv)
 	priv->enable_hp_gpio.crs_entry_index = 1;
 
 	priv->enable_spk_gpio.active_low = false;
-	priv->enable_hp_gpio.active_low = false;
+	priv->enable_hp_gpio.active_low = !!(priv->quirk & ES83XX_HP_ACTIVE_LOW);
 
 	priv->gpio_mapping[0].name = "speakers-enable-gpios";
 	priv->gpio_mapping[0].data = &priv->enable_spk_gpio;
@@ -364,7 +365,8 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BOM-WXX9"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1010"),
 		},
-		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
+		.driver_data = (void *)(ES83XX_ENABLE_DMIC | ES83XX_48_MHZ_MCLK |
+					ES83XX_HP_ACTIVE_LOW),
 	},
 	{
 		.matches = {
-- 
2.53.0



