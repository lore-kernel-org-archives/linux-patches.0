Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912195;
	b=V91iuHeDuRpPLMWNqsNSL+gGQb0Z7Po423yChNvE9uQsXPdFJv+aqlcvK04ntrdq/dLN
	 b+q02VY/7UqpsGzWe2sG9kgcinvwgP20vHYCdWdBcqHMbFbBjXBRQAE+NHmk1Furssp1E
	 DUu7q7qzMEL6Z4n+Xy7isjbfccEthdpUeeu0besJ3BG2BVKpE4G3lgHUm5u+5YJMZAS8k
	 jMoY2ioe05UfnW4KRdNnTlweJUHsf5NZ6xZji/sYZVVP+POFH2BJq97j06I93uJiz4cQG
	 0NmXQaxuB3MHTwrqTM8RRrf8aNsMAAjBBRppGbTuDQKW/ORxChtpbnTdPpetKGjqdUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lry/2Mx8wC1KlN4laTnEqT3ZHXQ38Bfr07qXPDJgkiY=;
	b=QyQFnZ3uFVxcDrZec3NtYKN7h+5KNCCVY72v1a4jjfgvXZn/KIjXADMyPGkMndRN1nws
	 wfdo93hf0rVefOkcagIxvYiw/xES1UkFxHX1dcqTtifry6xr+DpZ65kPmQsPJEAz4kFv7
	 jqomXVcnEY451mCxfe34FbqBQVX4yS6pibtTqjbuB2RpJgxJ2bs7R0s5kUNwxPA6V/sgB
	 5OpexPqvLjvdSI1AKVXPIG7H+uqSWcC5NufZPlsonebq5ZOXOCwNIfNmeCFOCozYzu5h3
	 8PKHV9wPCvmKlAnb1CtLlllNQKZS/9mGDVMrXWC8r6OBcaXrQqcnUbCNnBtxsSXmEbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lvcg3SfX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AD6606A31A;
	Thu, 10 Dec 2026 14:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lvcg3SfX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8788F1F0092B;
	Thu, 10 Dec 2026 14:16:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912195;
	bh=Lry/2Mx8wC1KlN4laTnEqT3ZHXQ38Bfr07qXPDJgkiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lvcg3SfXtKCKAdvHMhHy8VVDeQlF2RJBRA14WMN5EVVMa+1fFDe0bQ+ZLDC2nK8/O
	 4V3GvbYd5iUAUG/cWoYuwOVizxpouFVE22NLgE8P1D7vo9mKJobYJTP/ozNYs+J/CA
	 Vc+rBWtq/Ikm9VEv4sHqHygpEwCP5WGxrxnf+cNI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 189/588] pinctrl: scmi: send the settings without argument as enabled
Date: Thu, 10 Dec 2026 14:34:21 +0100
Message-ID: <20261210134036.981160271@linuxfoundation.org>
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

[ Upstream commit 9d69679d7d48c2a122f158185422392e576c3374 ]

bias-bus-hold, bias-disable, bias-high-impedance, drive-open-drain,
drive-open-source and drive-push-pull take no argument in Linux, so
they were sent with the value 0, which the protocol reads as disabled.
Send 1.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index 05ad507aad94a..103ec86e79198 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -319,6 +319,21 @@ static int pinctrl_scmi_map_pinconf_type_get(enum pin_config_param param,
 	return pinctrl_scmi_map_pinconf_type(param, type);
 }
 
+static bool pinctrl_scmi_pinconf_arg_ignored(enum pin_config_param param)
+{
+	switch (param) {
+	case PIN_CONFIG_BIAS_BUS_HOLD:
+	case PIN_CONFIG_BIAS_DISABLE:
+	case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:
+	case PIN_CONFIG_DRIVE_OPEN_DRAIN:
+	case PIN_CONFIG_DRIVE_OPEN_SOURCE:
+	case PIN_CONFIG_DRIVE_PUSH_PULL:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static int pinctrl_scmi_map_pinconf_type_set(enum pin_config_param param,
 					     enum scmi_pinctrl_conf_type *type,
 					     u32 *arg)
@@ -328,6 +343,9 @@ static int pinctrl_scmi_map_pinconf_type_set(enum pin_config_param param,
 		return 0;
 	}
 
+	if (pinctrl_scmi_pinconf_arg_ignored(param))
+		*arg = 1;
+
 	if (param == PIN_CONFIG_DRIVE_STRENGTH)
 		*arg *= MILLI;
 
-- 
2.53.0



