Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435169;
	b=UZ/A9rxnsuzbkFb7upnCczAVaSRksrWmZ0feo1lGmPH+4n21pGDFjrtQ/fW26s0ztIsu
	 V8RdDMaf7QQrYW2boL9rliQcCXgZ7IMiBQoR0x5JcNJQMuv6URL372ok0peVwatGs6jEJ
	 vlBFMeYTHC1FyeNwI4Zkk3UZx3+7DktCblg8p/VRafLinHY5J5EzON2s2ZVo4TnsQ2iyS
	 apANsFKxxoIEv/YfzIQkYc65JTMe9VMyvSc+xTdNDyjnWMKHvHjJeF3xtD3RCXXp5JUBZ
	 /qdw/yzsyA7PJ490ZXnqUYdZ9+yQkTOc1ulj9OKU+9abKZwWG1Ox+YZqS9cxPbVjy3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wEiScwyvkVQoSQgEhkYl23vljhVldzRokw/v6k2zzYg=;
	b=pwQM6AwuIHqwy3IWqtjY1bAcIBrTa+Gz6nAuTDTQ+aH+VqSgQdeB1DQcR6nrJLDHBR3q
	 Q+OB1zw73tIE/cwCpuvSoVFL59Sy4qyAEWwf1eRWDNosyVgRD0IO+hH315k7kAnXGN036
	 +F4U1wSFJiV8fQELUW/S4ecraGfvQSh7yQ7jNIPfP9F9aa8Pn7v8r8AyBuWmbjpCubfd7
	 Qkqja2kmPYaYmnXecJJ4vE2xTSLzTi6adRInOX6QCTIhlQxXC0plkmjbPxckKckS8FsTY
	 hzWr+aHBMmVmeZsEcFMsnp4WiZfSHboXR11AR0cf5wn4BLlbEH0WrJ/gU32EI1UvVxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BtbMaxaw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08472606A321;
	Wed, 16 Dec 2026 15:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BtbMaxaw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241A31F01565;
	Wed, 16 Dec 2026 15:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435168;
	bh=wEiScwyvkVQoSQgEhkYl23vljhVldzRokw/v6k2zzYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BtbMaxaw0QtJwc96HmkN9lhaVoclivEDKEkXGLvDjAvSCP4e6auD6r32orQKW9l4h
	 uN52Xde+FkGbrSOzP90eA1LfyGCfKuVfOGprTltQC0w46KBWmUFruItQCR0EPFwE50
	 ddYkLsITpRKLVkXrhfz8ftA9VpejXLT+Uh3MLWm8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Cercueil <paul@crapouillou.net>,
	"H. Nikolaus Schaller" <hns@goldelico.com>,
	Linus Walleij <linusw@kernel.org>
Subject: [PATCH 7.3 0603/1124] pinctrl: ingenic: Swap ID_X1600 and ID_X1830
Date: Wed, 16 Dec 2026 15:45:44 +0100
Message-ID: <20261216145357.715962037@linuxfoundation.org>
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

From: Paul Cercueil <paul@crapouillou.net>

commit 9a046b52ee458a276d4ecf5732142b90e45f3184 upstream.

The X1830 predates the X1600 and uses an older GPIO register layout.

Swap their IDs to reflect the hardware evolution. This allows
is_soc_or_above() to distinguish newer X1600-based GPIO features
like X2000 (and X2600) from the X1830 register layout.

Add an is_soc() helper for features specific to a single SoC
generation and adjust the existing pin configuration checks
accordingly.

Fixes: 4da56f9c6f14 ("pinctrl: ingenic: add x1600 support")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Cercueil <paul@crapouillou.net>
Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pinctrl/pinctrl-ingenic.c |   20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -110,8 +110,8 @@ enum jz_version {
 	ID_JZ4780,
 	ID_X1000,
 	ID_X1500,
-	ID_X1600,
 	ID_X1830,
+	ID_X1600,
 	ID_X2000,
 	ID_X2100,
 };
@@ -167,6 +167,12 @@ static const unsigned long enabled_socs
 	IS_ENABLED(CONFIG_MACH_X2100) << ID_X2100;
 
 static bool
+is_soc(const struct ingenic_pinctrl *jzpc, enum jz_version version)
+{
+	return (enabled_socs & BIT(version)) && jzpc->info->version == version;
+}
+
+static bool
 is_soc_or_above(const struct ingenic_pinctrl *jzpc, enum jz_version version)
 {
 	return (enabled_socs >> version) &&
@@ -4089,7 +4095,7 @@ static int ingenic_pinconf_get(struct pi
 				!ingenic_get_pin_config(jzpc, pin, X2000_GPIO_PEPU) &&
 				(jzpc->info->pull_downs[offt] & BIT(idx));
 
-	} else if (is_soc_or_above(jzpc, ID_X1830)) {
+	} else if (is_soc(jzpc, ID_X1830)) {
 		unsigned int half = PINS_PER_GPIO_CHIP / 2;
 		unsigned int idxh = (pin % half) * 2;
 
@@ -4141,7 +4147,7 @@ static int ingenic_pinconf_get(struct pi
 	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
 		if (is_soc_or_above(jzpc, ID_X2000))
 			reg = X2000_GPIO_SMT;
-		else if (is_soc_or_above(jzpc, ID_X1830))
+		else if (is_soc(jzpc, ID_X1830))
 			reg = X1830_GPIO_SMT;
 		else
 			return -EINVAL;
@@ -4152,7 +4158,7 @@ static int ingenic_pinconf_get(struct pi
 	case PIN_CONFIG_SLEW_RATE:
 		if (is_soc_or_above(jzpc, ID_X2000))
 			reg = X2000_GPIO_SR;
-		else if (is_soc_or_above(jzpc, ID_X1830))
+		else if (is_soc(jzpc, ID_X1830))
 			reg = X1830_GPIO_SR;
 		else
 			return -EINVAL;
@@ -4189,7 +4195,7 @@ static void ingenic_set_bias(struct inge
 			ingenic_config_pin(jzpc, pin, X2000_GPIO_PEPD, false);
 		}
 
-	} else if (is_soc_or_above(jzpc, ID_X1830)) {
+	} else if (is_soc(jzpc, ID_X1830)) {
 		unsigned int idx = pin % PINS_PER_GPIO_CHIP;
 		unsigned int half = PINS_PER_GPIO_CHIP / 2;
 		unsigned int idxh = (pin % half) * 2;
@@ -4297,7 +4303,7 @@ static int ingenic_pinconf_set(struct pi
 			break;
 
 		case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
-			if (!is_soc_or_above(jzpc, ID_X1830))
+			if (!is_soc(jzpc, ID_X1830) && !is_soc_or_above(jzpc, ID_X2000))
 				return -EINVAL;
 
 			ingenic_set_schmitt_trigger(jzpc, pin, arg);
@@ -4313,7 +4319,7 @@ static int ingenic_pinconf_set(struct pi
 			break;
 
 		case PIN_CONFIG_SLEW_RATE:
-			if (!is_soc_or_above(jzpc, ID_X1830))
+			if (!is_soc(jzpc, ID_X1830) && !is_soc_or_above(jzpc, ID_X2000))
 				return -EINVAL;
 
 			ingenic_set_slew_rate(jzpc, pin, arg);


