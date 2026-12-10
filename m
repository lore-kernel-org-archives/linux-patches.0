Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912192;
	b=rkqd/PTYvzj51bf94abXh8fTs69BVpUsJ5B278T4HQkpcu+HWc05tbURDypsMppFBoW/
	 EJHAv2NZIUO1xqgRA1dvb1UWs/hMdsKA8XoFAp29SO4405Q9e1xRC8c2JoU0HLRVm3V8b
	 JADYR3tdXZPTiCevZMROMgxKjP2Inp1zJLVuk/lTFgJMfsSew7wG7M84ElFFn2SV5IPbv
	 VW28zAawejSeNDh0AE4rhTXToMj3d1FrZ93kuca96EcDQgoUUejM7nm8ALEDx+/7yH2as
	 l8O5ZMQr+otoBOXjWj+8fwPCr8PG+ps+f6sodwd53oEbLauy7X2O4pCWHb8OiL7nVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HjnGxn6x7c36T6HM5S3QuLRYAUMlsPNQsvxyplnZbWM=;
	b=3yh5T119urBLESbdT6nFDrHdYYvObeM+TxaBiwvya5KpS9i/yvMgwLHn4HpQq8UPtrFw
	 c1VsFUuWNjgqVftUEv9nkRQpcCviSzY/22wBWLwpV5Lo1Vqh4KAHL5bio6JiDCQ4DUUQD
	 QwRAfANojZpcbHhFpkGI9Fq1CX/LylhKaSS2YyPkwkS3QsIhqX05jMtOP2g2TDdX4xb9F
	 kvL38UzrzVXTl7jRh3SIlBrY2fSTqxY3H7q1Yn3VXcgqF6YSfhPE5Rm+JFEPOgeYuxLLC
	 QvgDNbeP2Fx0m2Hz4ugEk8tGCwkMKXNpjn21lBYfh9P/5z1Fj/dXWE3uD90TEFsIf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l0QCv72O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A91E606A31D;
	Thu, 10 Dec 2026 14:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=l0QCv72O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA25E1F0092B;
	Thu, 10 Dec 2026 14:16:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912192;
	bh=HjnGxn6x7c36T6HM5S3QuLRYAUMlsPNQsvxyplnZbWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0QCv72OCh1v3qCkDZvj0Pf4u8YeweqvSazTnPZUbbP0JeTllcAqaw92Na5sfi8VL
	 pNLgQN/qaa9JYZQk2FThbY3ph5uFuVqKs/y3NtWcKjvRZlmfwrNOhcpdDRxvv4f5Jn
	 fOq7BXqOLWPnSrMM1nfAclXSrZi9y9+FE2PUgErw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian Marussi <cristian.marussi@arm.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 188/588] pinctrl: scmi: report an off setting as not set
Date: Thu, 10 Dec 2026 14:34:20 +0100
Message-ID: <20261210134036.950507395@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Clément Le Goffic <clegoffic@baylibre.com>

[ Upstream commit f494a7b18275b8c90f0d6885644aaa89fb07573e ]

A get of a setting that is on or off, the flags and the pulls, returned
0 as a value, so every one of them showed as set on every pin. Return
-EINVAL when the platform answers 0, which is how pinconf reports a
setting that is not active.
The input, output and schmitt enables keep their value: 0 means disabled
for them, and the pinctrl based GPIO driver reads the output enable to
tell the direction of a line.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 41 +++++++++++++++++++++++++++++-----
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index e22fdb50d445d..05ad507aad94a 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -276,13 +276,36 @@ static int pinctrl_scmi_map_pinconf_type(enum pin_config_param param,
 	return 0;
 }
 
-static u32 pinctrl_scmi_map_pinconf_arg_get(enum pin_config_param param,
-					    u32 value)
+static bool pinctrl_scmi_pinconf_inactive_flag(enum pin_config_param param, u32 value)
 {
+	if (value)
+		return false;
+
+	switch (param) {
+	case PIN_CONFIG_BIAS_BUS_HOLD:
+	case PIN_CONFIG_BIAS_DISABLE:
+	case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:
+	case PIN_CONFIG_BIAS_PULL_DOWN:
+	case PIN_CONFIG_BIAS_PULL_PIN_DEFAULT:
+	case PIN_CONFIG_BIAS_PULL_UP:
+	case PIN_CONFIG_DRIVE_OPEN_DRAIN:
+	case PIN_CONFIG_DRIVE_OPEN_SOURCE:
+	case PIN_CONFIG_DRIVE_PUSH_PULL:
+		return true;
+	default:
+		return false;
+	}
+}
+
+static int pinctrl_scmi_map_pinconf_arg_get(enum pin_config_param param, u32 *value)
+{
+	if (pinctrl_scmi_pinconf_inactive_flag(param, *value))
+		return -EINVAL;
+
 	if (param == PIN_CONFIG_DRIVE_STRENGTH)
-		return value / MILLI;
+		*value /= MILLI;
 
-	return value;
+	return 0;
 }
 
 static int pinctrl_scmi_map_pinconf_type_get(enum pin_config_param param,
@@ -337,7 +360,10 @@ static int pinctrl_scmi_pinconf_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
-	config_value = pinctrl_scmi_map_pinconf_arg_get(config_type, config_value);
+	ret = pinctrl_scmi_map_pinconf_arg_get(config_type, &config_value);
+	if (ret)
+		return ret;
+
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
@@ -495,7 +521,10 @@ static int pinctrl_scmi_pinconf_group_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
-	config_value = pinctrl_scmi_map_pinconf_arg_get(config_type, config_value);
+	ret = pinctrl_scmi_map_pinconf_arg_get(config_type, &config_value);
+	if (ret)
+		return ret;
+
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
-- 
2.53.0



