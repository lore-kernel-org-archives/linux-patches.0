Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441547;
	b=mXgQQH1z+q7NU14q9qTWnBZib8yPw809+2stbVcdn4sUuLX4K1JgeM9Pe5x/oVEwBWwf
	 7fHN2zyhnVpo+3HNTwg41BGtMspUrnNBeRlyjkD10Ogvgi3iOYAcRPEEByLhFPCB1LvLU
	 h9VccPrAZCVtMHiFR1EGBAz/mKQbZVrqaJVeJEdqfWgVjCvglDyKDN8pypu+4BxzbTpyZ
	 MQiiG0jvZcHLkOF8D2DxpiTYbeaoVvu9ZsKdct3GrDHbbxcnRCo8wjj9sMkQBYCr/7h3v
	 6zGR6dCVms3jRQggt80/b3XFlz+x94mzq8USDUOqsWzBlh5QZ4RYDd0OavR1meUXW9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441547;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=byEMV+WBfzhBo6OyELg8dWfjilWTSe3reAT4z15yOVA=;
	b=S3q5+QMxIJczWfhw9iCiIFBWNL+mNEgdYKP4e38Y3ZS7rEOWUq3vXN5+2MtCC4ahKl6r
	 bDynUAKpFfaL21aL6q9BW03UhzsgYimi656PJBIJZPYJG3bj+7odendf05BdInlE8ocdE
	 oJng6rcz78N9NecnJ+cTcFPGM5Tqcsz7wc8UPIrxVL2U1BG5f6CeiAzhUkzZrpNfiG3cu
	 R36M5PwLAsWqPHFov/XAfZtuMU6ltNZDZ4FAslBY1ZZjCmsUB904eZclGUUc1xL4GLpgx
	 zmzZ09DZTLtTT6HPI5lfG5ua+YDBE0PcA2up9AYaiRuVwdD1hcauSY2iNPThFrzfqEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BcfzNwtk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F162B606A31D;
	Wed, 16 Dec 2026 17:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BcfzNwtk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2DA1F01568;
	Wed, 16 Dec 2026 17:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441546;
	bh=byEMV+WBfzhBo6OyELg8dWfjilWTSe3reAT4z15yOVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BcfzNwtkH1SYgpGqKpM/kKd7G/lkSHs09gnODldPUCVz3vK1gS3N4jmW4LoWNzHfi
	 w/hVtax7yWIeFoBO6Oq4Xx9S3S+pIUXYQspFQNK34M91LJc+gG4GQl1usfIAdlR9dQ
	 JmtWb8yqVffMul5qGdH9lVHHTVSh5iNICu7Pv7gY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 462/747] pinctrl: scmi: send the settings without argument as enabled
Date: Wed, 16 Dec 2026 15:48:52 +0100
Message-ID: <20261216145318.558132458@linuxfoundation.org>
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

[ Upstream commit 9d69679d7d48c2a122f158185422392e576c3374 ]

bias-bus-hold, bias-disable, bias-high-impedance, drive-open-drain,
drive-open-source and drive-push-pull take no argument in Linux, so
they were sent with the value 0, which the protocol reads as disabled.
Send 1.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
[ sashal: Inlined the helper's condition in both pin and group setters because pinctrl_scmi_map_pinconf_type_set() is missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index d4b4601630a52..7e80f0e122391 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -375,6 +375,14 @@ static int pinctrl_scmi_pinconf_set(struct pinctrl_dev *pctldev,
 			goto free_config;
 		}
 		p_config_value[i] = pinconf_to_config_argument(configs[i]);
+		if (param == PIN_CONFIG_BIAS_BUS_HOLD ||
+		    param == PIN_CONFIG_BIAS_DISABLE ||
+		    param == PIN_CONFIG_BIAS_HIGH_IMPEDANCE ||
+		    param == PIN_CONFIG_DRIVE_OPEN_DRAIN ||
+		    param == PIN_CONFIG_DRIVE_OPEN_SOURCE ||
+		    param == PIN_CONFIG_DRIVE_PUSH_PULL)
+			p_config_value[i] = 1;
+
 		if (param == PIN_CONFIG_DRIVE_STRENGTH)
 			p_config_value[i] *= MILLI;
 	}
@@ -420,6 +428,14 @@ static int pinctrl_scmi_pinconf_group_set(struct pinctrl_dev *pctldev,
 		}
 
 		p_config_value[i] = pinconf_to_config_argument(configs[i]);
+		if (param == PIN_CONFIG_BIAS_BUS_HOLD ||
+		    param == PIN_CONFIG_BIAS_DISABLE ||
+		    param == PIN_CONFIG_BIAS_HIGH_IMPEDANCE ||
+		    param == PIN_CONFIG_DRIVE_OPEN_DRAIN ||
+		    param == PIN_CONFIG_DRIVE_OPEN_SOURCE ||
+		    param == PIN_CONFIG_DRIVE_PUSH_PULL)
+			p_config_value[i] = 1;
+
 		if (param == PIN_CONFIG_DRIVE_STRENGTH)
 			p_config_value[i] *= MILLI;
 	}
-- 
2.53.0



