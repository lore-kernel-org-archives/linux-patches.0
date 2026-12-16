Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441577;
	b=gxipbBJbM1NedXGf5wgRlAOU7K55nKq6d0rkiVy1gW0u5rK/NuyU2ni1xzX4fh/2AeI0
	 GcZL1LLOvXWRXVrHY7fo1vjWyNOv/5nryY88xFI37Ou+3dCvPoIPazfMAIOBsPF8BDN7i
	 AmLkyikszPOgkxpg3erRvzMUz414Lbs9qSauHOnwdSmXDTq6T+CzzPvn6PQxlI1JOMzvq
	 1vJ4Yxf4jGVwh2Cl78baiflbf6Ul/D1k4dWLu9X4Zo/RzZibPuFAjayU8MaCzkGxckX1v
	 mzn5XCwbTwh0WB0L82r8mLrOhIdJH7s5lIiXx4RY6xS/d2aXfWQ5CwJEB35R+Ml6xfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=76ERCzd/rg+eAGzeborJ9lN4ySJqAr3UYpOcouxzbGY=;
	b=5k7aGIBJkCzV5hi8M2w4RM14fbdm5LM57pfHT4h6IO1vb8fMILqJ0Mw90r/v0g3f39xE
	 IzaL1mn063OD4HrGjTFOwkMEKtkvqHmoyWVavGX/M7GvnL77ittu4oDY12zBsp+ag/CAG
	 RcyaeHE44JfGYDbbDFPcQZJZoaxkBW4CIEVdWTlT4nOZ0jW2R6k9BmxDh3A9DzJBrDp/S
	 9ilw73BX3DLC7xqj38Cl7LFSMYGE1tRpR2UcTXo+EHZAw5JtUByeNTCwE9INBNXLONmor
	 7/KECdAeMPpvn7YYQb3QRO73XDh3R5w/lY0cuhXtnl8gKY00Mf6Y/fDKuWAOcE3C+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQ2qPhxY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBC3606A31D;
	Wed, 16 Dec 2026 17:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tQ2qPhxY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE05C1F01566;
	Wed, 16 Dec 2026 17:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441577;
	bh=76ERCzd/rg+eAGzeborJ9lN4ySJqAr3UYpOcouxzbGY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tQ2qPhxY/Uk7yXcX4B9z+Y6PRI8HfHtjh0G+YWCsRcUZ6xMdTjYJN38c4NPfSSSRn
	 rD/9pAtrMMf6DKXL1YckliH9+k3QlhrvfWcOkacgtT8c+ABbyS5YQj6tJd7+/+fZ+y
	 6Zf6Z5xOXUqC66mY4NLChdTrty3cu/5OjESQM2v8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andreas Kemnade <andreas@kemnade.info>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 475/747] gpio: tc358762: fix reset gpio handling
Date: Wed, 16 Dec 2026 15:49:05 +0100
Message-ID: <20261216145318.857763004@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Andreas Kemnade <andreas@kemnade.info>

[ Upstream commit 4d6d0a4639a335df10598e6a4373299bc3f167c0 ]

Reset gpio is asserted when the chip should be active, deasserted when
the chip is enabled. That is the wrong way. Apparently users are working
around this by using GPIO_ACTIVE_HIGH to compensate for that bug but that
is not correcly describing the hardware.
Since this chip is used in a RPi Touchscreen hat, apparently with
devicetree overlays floating around, add a gpio quirk.
Also prepare for using the reset-gpio driver.

Fixes: 3355f4ee561d ("drm/bridge: tc358762: Add reset GPIO support")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261125-tc3-reset-v2-1-32eefcaf1460@kemnade.info
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpiolib-of.c         | 7 +++++++
 drivers/gpu/drm/bridge/tc358762.c | 6 +++---
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpiolib-of.c b/drivers/gpio/gpiolib-of.c
index a1d5767f2d1e8..8a2b25a15a57e 100644
--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -232,6 +232,13 @@ static void of_gpio_try_fixup_polarity(const struct device_node *np,
 		 */
 		{ "ti,tsc2005",		"reset-gpios",	false },
 #endif
+#if IS_ENABLED(CONFIG_DRM_TOSHIBA_TC358762)
+		/*
+		 * reset is active low, but RPi touchscreen overlays
+		 * specify this as active high
+		 */
+		{"toshiba,tc358762",	"reset-gpios",	false },
+#endif
 #if IS_ENABLED(CONFIG_SND_SOC_WSA881X)
 		/*
 		 * WSA881 powerdown is always active low, but some device trees
diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
index 46198af9eebbf..c90d75c99e5cc 100644
--- a/drivers/gpu/drm/bridge/tc358762.c
+++ b/drivers/gpu/drm/bridge/tc358762.c
@@ -164,7 +164,7 @@ static void tc358762_post_disable(struct drm_bridge *bridge, struct drm_bridge_s
 	ctx->pre_enabled = false;
 
 	if (ctx->reset_gpio)
-		gpiod_set_value_cansleep(ctx->reset_gpio, 0);
+		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
 
 	ret = regulator_disable(ctx->regulator);
 	if (ret < 0)
@@ -181,7 +181,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge, struct drm_bridge_sta
 		dev_err(ctx->dev, "error enabling regulators (%d)\n", ret);
 
 	if (ctx->reset_gpio) {
-		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+		gpiod_set_value_cansleep(ctx->reset_gpio, 0);
 		usleep_range(5000, 10000);
 	}
 
@@ -239,7 +239,7 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
 	ctx->panel_bridge = panel_bridge;
 
 	/* Reset GPIO is optional */
-	ctx->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW);
+	ctx->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(ctx->reset_gpio))
 		return PTR_ERR(ctx->reset_gpio);
 
-- 
2.53.0



