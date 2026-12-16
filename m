Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441541;
	b=VnuGGEJnj5Efe3eVQhlEWXmAtainG6PtPygh/QV34heviYi40IAM3zs064DGK12uZWW1
	 hzsiuiUDdEK3XUn4MdDmA2FJVIdLwbYLq4W7JvIdENHKJ9r+lPUEtz6KXd0L/T0wPFKpe
	 SRjVl4m4Vn5ZZk9dIhpl1rtrow2iF1gox3k2tALJEB5mO0snBl4VbQ6Vzfnf0jultH0Hk
	 oLoB4X1GxDrJu9i7eHsoiHLfQxw40pjSsHpJ9luGAK7jWe8z5x7SmL8Y1w1iF+QEunyTH
	 AMK2MbOq5WyOnjlNw88CpHL6gBK80U/XjmTtXYvCt7NO4YtXdYCHm2UBrBRk9Z2l6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9EcbqsF/thHww7bURIAQ5ErNhpLMIYTMaM4z2Rk2GVo=;
	b=ZF/wJjrAPKlCp2qBV82PRK+/lOjYkcj5ginXXb+zfYTlrNzZjnHTOmTLT2L+szu1ro1R
	 RLUIdiNei7nt46ktQhmfrAx2Fc7QC0A+K9hGe3x6fxiIBruvv7NALdAdMLjRHdvHLIZkD
	 w+kBAvQC2GggVbnWRVsFOtsNCHG8Q5+gsZV76lHRG3hr7W5zbslHaNL7uT9s8lmik+blc
	 ZAAMWiRU2qXMQHn4StXzy1FV48s122c81HL1Cvsoab3EMYo6acBJKt3R7po2/PSbegqY0
	 VGFIz/Bclyu0Ks3RYI9J1GZVxf/ije1FdqQCp06Fz/Ehh0sDDAotxy1wahbZDULqHQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMvVWXq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7297A606A31D;
	Wed, 16 Dec 2026 17:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KMvVWXq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5DAA1F00936;
	Wed, 16 Dec 2026 17:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441541;
	bh=9EcbqsF/thHww7bURIAQ5ErNhpLMIYTMaM4z2Rk2GVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KMvVWXq0Dic8LAstdE6JZM1Zq9MH95xhRvj1MQwdmGg+zcqAJHC4FA2+zu9APTaIu
	 BCi5ffKAsoezFloIldPvJD1KD03Xq8jMN0+W5kAyBWT+jlGYc6N5MDe4apLH44TZrS
	 PitekPy2bq0QwQM3TauafimTT+c8JmFD0aREVxOg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 460/747] pinctrl: scmi: send the drive strength in microamperes
Date: Wed, 16 Dec 2026 15:48:50 +0100
Message-ID: <20261216145318.510903953@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Clément Le Goffic <clegoffic@baylibre.com>

[ Upstream commit cc2f90768e971bcc3a3445201cf6a55d761c8e09 ]

SCMI gives the drive strength in microamperes, but
PIN_CONFIG_DRIVE_STRENGTH is in milliamperes and was sent unchanged.
Convert it on set and on get. It is the only unit that differs: the
debounce is in microseconds and the pull resistances in ohms on both
sides, and every other value is a flag or implementation defined.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
[ sashal: Inlined the conversion in the four existing callbacks because the configuration mapping helpers were missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index a669367cb4a3b..d742214058b76 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -15,6 +15,7 @@
 #include <linux/scmi_protocol.h>
 #include <linux/slab.h>
 #include <linux/types.h>
+#include <linux/units.h>
 
 #include <linux/pinctrl/machine.h>
 #include <linux/pinctrl/pinconf.h>
@@ -301,6 +302,8 @@ static int pinctrl_scmi_pinconf_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
+	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
+		config_value /= MILLI;
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
@@ -368,6 +371,8 @@ static int pinctrl_scmi_pinconf_set(struct pinctrl_dev *pctldev,
 			goto free_config;
 		}
 		p_config_value[i] = pinconf_to_config_argument(configs[i]);
+		if (param == PIN_CONFIG_DRIVE_STRENGTH)
+			p_config_value[i] *= MILLI;
 	}
 
 	ret = pinctrl_ops->settings_conf(pmx->ph, pin, PIN_TYPE, num_configs,
@@ -411,6 +416,8 @@ static int pinctrl_scmi_pinconf_group_set(struct pinctrl_dev *pctldev,
 		}
 
 		p_config_value[i] = pinconf_to_config_argument(configs[i]);
+		if (param == PIN_CONFIG_DRIVE_STRENGTH)
+			p_config_value[i] *= MILLI;
 	}
 
 	ret = pinctrl_ops->settings_conf(pmx->ph, group, GROUP_TYPE,
@@ -453,6 +460,8 @@ static int pinctrl_scmi_pinconf_group_get(struct pinctrl_dev *pctldev,
 	if (ret)
 		return ret;
 
+	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
+		config_value /= MILLI;
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
-- 
2.53.0



