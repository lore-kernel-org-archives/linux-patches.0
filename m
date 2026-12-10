Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910790;
	b=riBKbbwi8xvP+3HXXqIWPMirYhkLokVfAFdfk32dnFH3HgOSg+8sbCzncYrdvrr5Dunh
	 wsdsDjATCGMT6C23M8L11zNzwRMKL7AzgFipiPLJTbRauAoGAQ3QpRsnw4W5Zl6/mC/Mz
	 ozT5Dcr7NTgFuFLdnqsI4LG+aSqNQciJGIkrbxZxqHMjT3bZGrC1zykO+RH3dRgwEH6eF
	 rC4IvL3ztzBhwn3AnvxKFnhqR/2j38h2GsnmBIhtfQCrj2lB4SGHtKyZD3/F+EPnbl/3W
	 XXJ2FaLn980zFACkn6E0shgmBIjtIioOwClD6kQsFmDUkVYhfquCdB47Dk2DzjSDylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=u/rPH4P/iiR1A5Z6GAtTxnsXBB0Ypf8UFHeD5jAK/6w=;
	b=ARW7x4vMgeS/r3pDKK+bG7EN2jgCPM8A5Eg1rJ4VVlmTrV3/6wDjLGfLRZg+ngJh4bh4
	 nA9o2SGmg5AsX7CaXkJhH9Wvt8mg8U6Y1ATQpRgcKc2HsdcKh0PEnKuhnhtZWKL3tJ2Lg
	 y8V4lKr3VNMvcfZeXi+yRD1JKlBD+Y5134AJfy7seIqYH4FkzpeR0fPTObNtn5Ctggk7F
	 cLlRP6eT9UnimqqB52pLiuvvTSeHdNHGYlYsqRLqUgYctRMnBm863Mvn9Nn71qd7CgTY5
	 BiVuEAMnm8af2uW5iV8oyttIe36Xda2Jasld3BT6ETJ6Q5jYdTH5YcZGNTnIrCCSD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=slO05mAo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A9E606A31A;
	Thu, 10 Dec 2026 13:53:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=slO05mAo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9B191F0092B;
	Thu, 10 Dec 2026 13:53:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910790;
	bh=u/rPH4P/iiR1A5Z6GAtTxnsXBB0Ypf8UFHeD5jAK/6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=slO05mAoQSEVBc9mGrEFu8YGwj9E2gi7em6EfjFfDgxQFYL3CF0FG46oWbTdVUgo5
	 omiu1r6j1hOxjzC72OfsvT6AusrbLBimnKPMQt5HbgOtjwVa6K5xUmWRRIHL+YoRwN
	 Um/o3pk/OllO/t5JqsUBPYRWU2dv6g37POwJCr50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 201/509] pinctrl: scmi: send the settings without argument as enabled
Date: Thu, 10 Dec 2026 14:35:48 +0100
Message-ID: <20261210134028.697073840@linuxfoundation.org>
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

[ Upstream commit 9d69679d7d48c2a122f158185422392e576c3374 ]

bias-bus-hold, bias-disable, bias-high-impedance, drive-open-drain,
drive-open-source and drive-push-pull take no argument in Linux, so
they were sent with the value 0, which the protocol reads as disabled.
Send 1.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Stable-dep-of: 721850a3086d ("pinctrl: scmi: refuse an inexact drive strength in milliamperes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index 5dcb6d882594f..7a6c3bc48f951 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -313,6 +313,21 @@ static int pinctrl_scmi_map_pinconf_type_get(enum pin_config_param param,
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
@@ -322,6 +337,9 @@ static int pinctrl_scmi_map_pinconf_type_set(enum pin_config_param param,
 		return 0;
 	}
 
+	if (pinctrl_scmi_pinconf_arg_ignored(param))
+		*arg = 1;
+
 	if (param == PIN_CONFIG_DRIVE_STRENGTH)
 		*arg *= MILLI;
 
-- 
2.53.0



