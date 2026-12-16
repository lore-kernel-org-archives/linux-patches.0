Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433596;
	b=GKiPhHGpdsQe2S9iuDHOU+e8JrSAe/uZs+FtYjkHTZiy+EWR7pY8J1I9EHW69eHU3H6L
	 nDuPFYvtGSyO6GcpS44t6LYLLWca2l0GChHB8OWyeRhfU8C5SEDz6QMZB0aHhkliVqb5o
	 +Czz6E+oLeekMRnzYFJ3bSG/hud0KkQTMOSXT58Uq6fjb0pS2C6mOw/lzyMmM7DcclVmw
	 +VWrMBSP5PIH6O0LnjL1W2IwQJmEQwSfLe4HFyM9qMalK5mAYBiGYQMPvDBaeyTBWDUOS
	 XV5XMEEuj3uGT9Wfa9ZM/4idYfwC8UFEmCZpYkrs4kmq0o6LV4DZEqkkBFJcQw9CgRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bG3zJc9Y52rKYA1RGrlT0zdgvmYoYEEy7wUutlow2ro=;
	b=c/Ad2NI/k6ztJ/r9d4Ul7W6sE08zlldJTl+KYapKXSzWiS2kGx45LHcVzqODRFGuQkHV
	 Wto5jPw7XODZfj/XBxy4riepRAJF61WDvLEZnuC8MpkT5uSlCnLMi0bfSyDA+plrraO22
	 TT3HbasyCgs3WLLVDYFwJH06RYuaxsdsCxQ5/KxjX5IECkvYH8qS2cUoCZ4++/VxmyZEH
	 OKBCcF9VHKxH+r8XagRH+q9HeXl8wU+GnPpGtTqkJqPgmX1Ou6DfOqoExDeu5YJcIbmcA
	 i3tm3iEvyfBmXzKZafE4miJK4TL98sMYaNlhkZIDmS4Ez8w/QLvcXM+NoiqZN446PXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cS/ebi2H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DFB606A31D;
	Wed, 16 Dec 2026 15:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cS/ebi2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67C51F00936;
	Wed, 16 Dec 2026 15:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433596;
	bh=bG3zJc9Y52rKYA1RGrlT0zdgvmYoYEEy7wUutlow2ro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cS/ebi2Hq6gGJDh9zEihRYqG6rX7LP4NYDg4uAd3Y8AGKY4UfmkJGTmYDaQUBatL+
	 qUoJ17EFxhuqfCRWCujmo6Cb60t3YsFg0MT3KF+mLXp9qLfSMcrbZhtNnDudViXhy+
	 hfv7+VcsMpz2083BoWMcv3I3D8nrjRsYaoZNy7RQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0261/1124] pinctrl: scmi: map the schmitt trigger enable to its SCMI type
Date: Wed, 16 Dec 2026 15:40:02 +0100
Message-ID: <20261216145349.009479097@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 4e7aec4d6d36c..fc074044596a5 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -243,11 +243,8 @@ static int pinctrl_scmi_map_pinconf_type(enum pin_config_param param,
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



