Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869925;
	b=tHbN1IRvH0/gsaABWm2FfJzYKg3lncFFNw/2VFSQCN5jW1uUMt1N/ko9qUq7WzSvgZpy
	 tTqo94gIzzSUTo+bRU5LK2d/ugDOAdOvghibGAR6iJ7vje8h2gVdCpE+7LPabM6BUtphC
	 RlPBVAatnUaIuMvvArWA6BMC6YFIX/FXZJl8EljCv4A8/Wb6HRCkDlrSG50pMn+e2UzPU
	 XaRd7swiWPB+LzG7rLmUrOU3ZCGDSwgEt2IUqNGBFCX8M1erjOYztzRUSUy3owGtbvW3g
	 Ng002fEe42t90JkEDd3B0sRiz7ICD8aXGvP2/MmFJpznWc5t/dFNeEd5bwqa5dVW5Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WF61QDETN0RkaN/PRYuTa66LHCv53pnWJoxqeS8WFOE=;
	b=2DGmKFD4l5g5Z2EBEMZ1+1isooW+DqoAMimqjczOoQtE6unXSZ86A4eRfGyVFNLY9uZI
	 dK+PAnj/LT391X7iWQn5WPP80+hVma77lT2ukKwtjkyLqZhnPFtlep7N3Ad6JOdPReADj
	 +NJmKJiUaUUbcVDpD/Yyr561WU/Dkzx3g01AV47ZjHV05tlkOGa0ECgeoNV62Jkl3FrrL
	 SR6rmCR9oeOOV5bvBI2y+Sfsmgu7P7sI9vcH0SwNeXbjYGsPiPZdRghIesiBazFpslB9A
	 HDXGZDHedptJMBk90pVtYa0GGzbpEgWbej9/iCi3fWxMCpMhxPVDKsG1f8J3Xgnwt+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fl8UDXYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 134F9606A31A;
	Mon, 21 Dec 2026 16:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fl8UDXYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369C01F000D9;
	Mon, 21 Dec 2026 16:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869924;
	bh=WF61QDETN0RkaN/PRYuTa66LHCv53pnWJoxqeS8WFOE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fl8UDXYktDTggYBxbSO389TTm5owLU+shBPR/szrQPW+/1FOS7U0/HnBCqJCnTRV2
	 ys9r/YZ+2evUgAtplmbB9pNPVvLmk1ZTtkYQb6k4KvzqprF0vF/sNeIT4LlKPQWwxY
	 cl35VmCJn3svmlNLhqxNyLgqQ0tGFYZ+f5vVQvWM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Valery Teslenko <teslenko.70@mail.ru>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 232/336] ASoC: amd: acp3x-es83xx: Add HP GPIO active-low quirk for Huawei BOM-WXX9
Date: Mon, 21 Dec 2026 16:52:53 +0100
Message-ID: <20261221155108.768065833@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index 56a733a1ba9be..d48303ab0360e 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -31,6 +31,7 @@
 
 #define ES83XX_ENABLE_DMIC	BIT(4)
 #define ES83XX_48_MHZ_MCLK	BIT(5)
+#define ES83XX_HP_ACTIVE_LOW	BIT(6)
 
 struct acp3x_es83xx_private {
 	bool speaker_on;
@@ -236,7 +237,7 @@ static int acp3x_es83xx_configure_gpios(struct acp3x_es83xx_private *priv)
 	priv->enable_hp_gpio.crs_entry_index = 1;
 
 	priv->enable_spk_gpio.active_low = false;
-	priv->enable_hp_gpio.active_low = false;
+	priv->enable_hp_gpio.active_low = !!(priv->quirk & ES83XX_HP_ACTIVE_LOW);
 
 	priv->gpio_mapping[0].name = "speakers-enable-gpios";
 	priv->gpio_mapping[0].data = &priv->enable_spk_gpio;
@@ -361,7 +362,8 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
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



