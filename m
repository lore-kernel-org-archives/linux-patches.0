Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441549;
	b=GERNjMO0ES1gOGod5AdVBRKj8xz6qM/ar/IyOaaa0DAOJeLrp3+JiCFlHn3KwbZhydU3
	 hRY1lvjJG3qY1v4TKDq0VSweiuNZ8UgzGIg5RpA0dBmFS6us9cvAGlVX9QS6kQsiE5Y/O
	 oHZ5e8o7BhbTdM5MILHmhX7YVGV2MoNgcetZ0zU1Vshg+QBicjeLsj15ys/dY6zWczTcA
	 bPtFP0AHo7DNWkrNdjqs6Qpco286lQrvPrSMnvVapqfQ7kQkKWk3Pi89hXP/GetsuatcE
	 9oVUjPlRA07YKBMfUt6ILJRon0ztDBLYsQO1uM5VMduhDsHWbSMUNSKhiJwg9vzjnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/X+foaS3g0pan69RqpmAwxDyYanD1tZNvEkq9KOT8WQ=;
	b=sjC87rhwmNVjHohrnRiLlpd+fPNft5HAgT/FcphvACBktUypPhIwZeQalVJf1Xf+A5dO
	 /RSbVyGSQ2nCA5kQKkUBJ59zy93+00vxfUJqZP5NaIdfIK+Dr63pMLzJhOvWBDZCbBDob
	 TSwR5hCS7O4Pd9aqyJan1N7zEFsDhN/+btDCHOGv0x0Z88YXbbyfnvFu14ewRi0ZhPGQl
	 d/X+k3h0I46jJ9bf3qpp8hKTLux6gjY93Af4ZHak+pfqXXxM+3HUxAWzMfEpI+of5wy5+
	 7DbPsP1Zc87VjaM6Vis38LmflFDbQJIm5dvalgfoHrVJ6MRKCB9wu1/LK8O1VgDV/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCIezPff;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA12606A322;
	Wed, 16 Dec 2026 17:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bCIezPff
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F54D1F01568;
	Wed, 16 Dec 2026 17:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441549;
	bh=/X+foaS3g0pan69RqpmAwxDyYanD1tZNvEkq9KOT8WQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bCIezPff/2YoU+q+LD/ksrU3V9AfNmZX+UC8fn0Pqo7ug0sB46XHqxxpQfWZavk41
	 VeOf1lRx2XRI2+UsaqloQPd30qJJvIam7UwTzC2/2vsFZaYgnEBgCkJLuJi8HfZx0b
	 IoBC077Z6yo2yCvJz3plkcqJLIjsnXWt4nTHLJhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 463/747] pinctrl: scmi: refuse an inexact drive strength in milliamperes
Date: Wed, 16 Dec 2026 15:48:53 +0100
Message-ID: <20261216145318.581734292@linuxfoundation.org>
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

[ Upstream commit 721850a3086d109c7ea5841673766a393747e4f1 ]

A get of PIN_CONFIG_DRIVE_STRENGTH truncated a value that is not a whole
milliampere, and a set did not check the conversion to microamperes for
an overflow.
Return -EINVAL in both cases instead of truncating or wrapping.
PIN_CONFIG_DRIVE_STRENGTH_UA still reads the exact value.

Fixes: cc2f90768e97 ("pinctrl: scmi: send the drive strength in microamperes")
Reported-by: Geert Uytterhoeven <geert@linux-m68k.org>
Closes: https://lore.kernel.org/all/CAMuHMdWwp4RtKnBpFNJPHdigzrQ-wf3yt-pBZGG9QKs9tcd_Ow@mail.gmail.com/
Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
Signed-off-by: Linus Walleij <linusw@kernel.org>
[ sashal: Applied the checks directly in four pin and group callbacks because the two shared configuration helpers are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index 7e80f0e122391..5651cc3a42d72 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -12,6 +12,7 @@
 #include <linux/module.h>
 #include <linux/mod_devicetable.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/scmi_protocol.h>
 #include <linux/slab.h>
 #include <linux/types.h>
@@ -306,8 +307,12 @@ static int pinctrl_scmi_pinconf_get(struct pinctrl_dev *pctldev,
 	    type <= SCMI_PIN_DRIVE_PUSH_PULL)
 		return -EINVAL;
 
-	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
+	if (config_type == PIN_CONFIG_DRIVE_STRENGTH) {
+		if (config_value % MILLI)
+			return -EINVAL;
 		config_value /= MILLI;
+	}
+
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
@@ -383,8 +388,11 @@ static int pinctrl_scmi_pinconf_set(struct pinctrl_dev *pctldev,
 		    param == PIN_CONFIG_DRIVE_PUSH_PULL)
 			p_config_value[i] = 1;
 
-		if (param == PIN_CONFIG_DRIVE_STRENGTH)
-			p_config_value[i] *= MILLI;
+		if (param == PIN_CONFIG_DRIVE_STRENGTH &&
+		    check_mul_overflow(p_config_value[i], MILLI, &p_config_value[i])) {
+			ret = -EINVAL;
+			goto free_config;
+		}
 	}
 
 	ret = pinctrl_ops->settings_conf(pmx->ph, pin, PIN_TYPE, num_configs,
@@ -436,8 +444,11 @@ static int pinctrl_scmi_pinconf_group_set(struct pinctrl_dev *pctldev,
 		    param == PIN_CONFIG_DRIVE_PUSH_PULL)
 			p_config_value[i] = 1;
 
-		if (param == PIN_CONFIG_DRIVE_STRENGTH)
-			p_config_value[i] *= MILLI;
+		if (param == PIN_CONFIG_DRIVE_STRENGTH &&
+		    check_mul_overflow(p_config_value[i], MILLI, &p_config_value[i])) {
+			ret = -EINVAL;
+			goto free_config;
+		}
 	}
 
 	ret = pinctrl_ops->settings_conf(pmx->ph, group, GROUP_TYPE,
@@ -484,8 +495,12 @@ static int pinctrl_scmi_pinconf_group_get(struct pinctrl_dev *pctldev,
 	    type <= SCMI_PIN_DRIVE_PUSH_PULL)
 		return -EINVAL;
 
-	if (config_type == PIN_CONFIG_DRIVE_STRENGTH)
+	if (config_type == PIN_CONFIG_DRIVE_STRENGTH) {
+		if (config_value % MILLI)
+			return -EINVAL;
 		config_value /= MILLI;
+	}
+
 	*config = pinconf_to_config_packed(config_type, config_value);
 
 	return 0;
-- 
2.53.0



