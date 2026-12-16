Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438175;
	b=3weYHGoRxBlr7++hWmBRGX2QyDp2+Y0XKgfD94IxkHV74qONH+AMqXONZJFeKNdyhf9C
	 R53bQXW1z3Y7KIri8XqnWbceC8t/4pV6ChYc3RV02zllXS8ZzO+9vubryD2/rQSHhS9c+
	 sVVWiCVkzkv1oLUk0YesbHWvYS++B18gPG+lnokaFbM79THDcSPHOpGLon92kI0RSDS9s
	 Ena95IokNpBBKm6o9Ukt+dNGYb6J1+TDEG1cdeNCP7pXu+1C61BWN47mGG2yiyQze3W26
	 FyjvzckJdVTk8+QqU5EMXa+hghHuW2t2kta1LkXx6llcyD/4EKc72ZYoK18KBDoAvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=11nxmS5ST79FG6aYIRCW4jcUq5+bctzrQDmPhmEMRss=;
	b=AC/X0yT3dcnD8o5eV+Ppptse11PonLfzzjB4Vj23lnH44nxVtqgnHzVgt6e9fFWJUXJd
	 FPiYmG9bPfvyaHQndsKg2bzhTIVVtO66k26PJaYL6fTnyY70JGQ91UwKCjm+mKu3cMZLw
	 R0kxVFToK6F4qnY8ug2uw35FD2urQ/dRqSeIqnGt0fcdA85V6YyIovbJhWM+Wjtofw+Te
	 LSaqj0AgiQEz3IMMCmYBFfyCVPxWv+e7jzeVmtTsdwv8Bv6j8s5wtJMxapOdWYNbfv4VC
	 f7Fxd7kXCpvnpVMryyXuN+xv/jn33PZDI0jsCTZEK/ijRDA708qzrRm/xativUnPbXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zoSS7sm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD578606A320;
	Wed, 16 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zoSS7sm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17BB11F01562;
	Wed, 16 Dec 2026 16:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438175;
	bh=11nxmS5ST79FG6aYIRCW4jcUq5+bctzrQDmPhmEMRss=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zoSS7sm/DvjEc0JFe/fc0Wz7fRkFkSPwruCty/6Gf3igPogD//gxB5+t9JOitimn8
	 235H8W9eVLREisWqlMhl2W/+V0arhyASLkl3NMf2e1fsQCutF1P3opn083UW0ENmfM
	 WfWnsBCLoFG1hitmLHVsFlPTxuVmEZoITNwhliSE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 249/986] pinctrl: scmi: map the schmitt trigger enable to its SCMI type
Date: Wed, 16 Dec 2026 15:41:48 +0100
Message-ID: <20261216145335.376855913@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

[ Upstream commit 5786097b380d053310ee8a63d8adc047b480bebb ]

PIN_CONFIG_INPUT_SCHMITT_ENABLE was sent as INPUT_MODE, which drives
the input buffer, and PIN_CONFIG_INPUT_SCHMITT, a threshold, as
INPUT_SCHMITT, which only takes 0 or 1. Send the enable as
INPUT_SCHMITT and refuse the threshold, the protocol has no type for
it.

Fixes: eb524cb651b7 ("pinctrl: Implementation of the generic scmi-pinctrl driver")
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index a98ed20ab3e70..4968379bcf3de 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -246,11 +246,8 @@ static int pinctrl_scmi_map_pinconf_type(enum pin_config_param param,
 	case PIN_CONFIG_INPUT_ENABLE:
 		*type = SCMI_PIN_INPUT_MODE;
 		break;
-	case PIN_CONFIG_INPUT_SCHMITT:
-		*type = SCMI_PIN_INPUT_SCHMITT;
-		break;
 	case PIN_CONFIG_INPUT_SCHMITT_ENABLE:
-		*type = SCMI_PIN_INPUT_MODE;
+		*type = SCMI_PIN_INPUT_SCHMITT;
 		break;
 	case PIN_CONFIG_MODE_LOW_POWER:
 		*type = SCMI_PIN_LOW_POWER_MODE;
-- 
2.53.0



