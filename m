Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440960;
	b=p8ZivWB985Gtg/4W8DDoIwR4rZvs+/Re+HUuPetT1oGz2EsuCZAAdEyhLuhmzo1RLv0C
	 gbwbYQxIeiCIJ+wUEC3UN2nni4nPBAH8Kr+miDLDnc5s5lpnV7G/yTLjq94LBmX/Nn0P1
	 dTDVNqN9xcOfJtdhOOFOm3LK0h6AQl1NhMc1aNlnrzo9TqJ0QwgOw88JAidxLgEZg51Nm
	 CDH+HYvguE9enQpNSLXwrPUsIjlTAx6D7nY0+VREtcwLhszWgHpnEhs9rzNRj4/Fs37/H
	 mSCNAfQU/omUGYqpTGrttILni/fSG1nVkZ1KGktRpH5JrN3R4GKWzJXGLTB7NXww6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P2L2I4Uab3InmnDLuEB0x1z5cFQNIXRYRSBpeZFYpzQ=;
	b=2xEF1AXQRuTOV4cUlev8NTsBD4ghEhZNRzYIjBxFgRLmf/qecE6Y+gD5BjSbSKT41k1K
	 L+thQxGOzfw1AWJcdPSkjLu3fpoxeLIY1YCpSWZUXAjsZcOxopE3VkM0gLw5y5thvBenY
	 49gczkVsjW+QE32wxQLQOS8BAKzNKSATH0ph0OwYa6lg8vlp0jmlv3D98/fbNaEkM6w/G
	 Ku6iGxVmiwU92PA4R/OmDtorRNik++GwnIBm4W8DvN+X+ArXzLSyNPlx417nOZ9inoVhG
	 ASRALhwmM0tW0HOMYMFox/NrYrh8knW4F003alF4+DW6kJnIhX7eOM8d2ZY0x1ea32g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PoQL4ZND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6DF606A337;
	Wed, 16 Dec 2026 17:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PoQL4ZND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724341F00936;
	Wed, 16 Dec 2026 17:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440960;
	bh=P2L2I4Uab3InmnDLuEB0x1z5cFQNIXRYRSBpeZFYpzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PoQL4ZNDDUagJLq9+821uXvWjgjU9gmpeUFhHWJzlLibUkmmJnQTby1NgF+ompdy/
	 ZxZUqgu40qA7IuN1PWN8ynsS9pEoB/I8ScU9a+Zb02KrL8+1GebHeXlPBUOXJTVKar
	 SUvdeF/iFZ2Uk7mbt6OI00UWbTl8RqK+qoWVcsHk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 253/747] pinctrl: scmi: map the schmitt trigger enable to its SCMI type
Date: Wed, 16 Dec 2026 15:45:23 +0100
Message-ID: <20261216145312.698519917@linuxfoundation.org>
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
index df4bbcd7d1d59..a669367cb4a3b 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -244,11 +244,8 @@ static int pinctrl_scmi_map_pinconf_type(enum pin_config_param param,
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



