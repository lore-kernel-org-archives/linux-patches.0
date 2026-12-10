Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910759;
	b=IEX06ZGcd8xMsJ5fKRMrpGoO50uj4/zj6DoHbQUQU+znwN0pV2Ju9n5UEUWVTGoTfKcI
	 tmn2k3SvuMEtS3/3t58Hyszgfq7BSpIS5vUlP9UB+FjjZCsr0aWdsiMGlvTU+VjCip7eH
	 IiQGyZzroZgM6amLkh0IVbgYd318IbGOuH07DfFHQNREeU8Bf7eTobxjT6YkqDZSYWcSk
	 kTClu8K847TMgGJ1n4vK7cGSJVew+pZjMx/ZR6V4jap6YZW6jCr34RpCZ8DEKyxvr+aBg
	 K7DXNODN6iSNyOh3Ayvo98qvmKnP/ZtjF2TJLkOAdeR+JNeZyn9JH9u/NqdV35c+NLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kObiapqxlo4FKYCpZCi+4PDmduGsClxebjqFQCT5jpk=;
	b=5B4fDrIYxt56BKLdvYSZVXX1HgTNgqnX2pTSrLvDpL6zANQ48OpvghP0RAQHxMZ98ks5
	 lvnLCMrSydveJt2dGtFAD5pMkRbR6XoEnWH59Pv5Q5l0dRUT4mwpOrtWku674XLc89vNZ
	 WHu0szyF9LOPdK+ZfB2/iZVpFSc8hBiHVOJ19a9fvS238SeoB8+nybLJNvGeELoDXc2eL
	 yvt9qQkyk3mEJUgRKBKdAzaz53QF+KEhrRCpNIvHQ54wRbFz8Dm9ww4DVyPIuXS3RC1Nv
	 OqmRwe4/3+2H+hgaC3w8PENxeoPmjQQEAO/S4YDfGPXgykLCMm0OI7AeNyJuhbGKEsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CPn/YMf9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC9B606A329;
	Thu, 10 Dec 2026 13:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CPn/YMf9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F7471F0092B;
	Thu, 10 Dec 2026 13:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910759;
	bh=kObiapqxlo4FKYCpZCi+4PDmduGsClxebjqFQCT5jpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPn/YMf9IJE1pO7s2WSXimQfbM+6GIkJXl+/paLqAJTkY2ok4LeShpG/vKc9qQdAx
	 k6ZNqINYjNwa/DKdvaiLoY5jo+A3oZRvD88cdcq4pZizYmRCfCvzpY8UZx2lnhbYLr
	 XcIQcq1b30mOytceNvLp49RfEq9x4kd0ZAEkHv34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cristian Marussi <cristian.marussi@arm.com>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 200/509] pinctrl: scmi: report an off setting as not set
Date: Thu, 10 Dec 2026 14:35:47 +0100
Message-ID: <20261210134028.671552509@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index c1debee917de1..5dcb6d882594f 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -270,13 +270,36 @@ static int pinctrl_scmi_map_pinconf_type(enum pin_config_param param,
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
@@ -331,7 +354,10 @@ static int pinctrl_scmi_pinconf_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
-	config_value = pinctrl_scmi_map_pinconf_arg_get(config_type, config_value);
+	ret = pinctrl_scmi_map_pinconf_arg_get(config_type, &config_value);
+	if (ret)
+		return ret;
+
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
@@ -489,7 +515,10 @@ static int pinctrl_scmi_pinconf_group_get(struct pinctrl_dev *pctldev,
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



