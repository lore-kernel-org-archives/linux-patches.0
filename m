Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912198;
	b=OORYe5x6pwmDjfNpYvRkqOV60N60P+9tZW7zshs9Gl1GkJpnddQ56qgYf04FeAtvaLP+
	 SR83jMNfV7K87mTg+o1DEjTax26LyTs74iPSnsa2e87v3Td+q7+Os1GhGqnDgN9lvhNW3
	 izHwuS3MGnBPPeSOfbafQEuPcajy/ECF4xyoRkjjnrffIfEJT5siyzO1+LwNCffd8JXlR
	 wC50G0HMp0JhGFzC1XXzJRJVjuEZZhlHM8CV1LGKXRd5/BwsMuaXLwi6Mcsxvx5Q00cTu
	 gb9qJZCfMDE523dNUz4XI06GOHDzgkIzCl8jWWT9BJP/a7ChvX/YuRTqc2u+MG1qpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=61yZq836+um/aBbLnfLLl1pQFD5s7QbRGVQvll0R4bw=;
	b=kHAkv+iWSf3YdJYKE1jjv8tJquWucOcPSZf1mlz2r53PWckguCyx+J8UyrYFfOakP162
	 jLka0a3/mbHysqNzYMabNxbOeeI4j0nJ2bRvOeCwP+Y3a3LkviPas6J+f1uiJ27R0a9ve
	 qy27iuEuEuFju7GOAaePwR8Z1RyEsO8Kp2sDyejLzea0/FH1b1K+fgeBVvtDZzcdh6Yxg
	 VYntwzqvIDgYlnGwkgAx84OpButnwEJv0llU4ZYTgoyuEZK8GqBDSohMFRGa/8h+6JAgl
	 9uuCI2qS6Dxa03N+6B9QswrGY4WgwYtVc134iOOIxTnM365R/suIS4fLEvlZ0sxiQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smiPV9aI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC2C606A31A;
	Thu, 10 Dec 2026 14:16:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smiPV9aI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4601F0092B;
	Thu, 10 Dec 2026 14:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912197;
	bh=61yZq836+um/aBbLnfLLl1pQFD5s7QbRGVQvll0R4bw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=smiPV9aI9gZUlQdVwURc3J72HwZUhGUTKGyIfT9HzQSQ+pXcJBjrl7nGs0Tq1mosa
	 qD7XgDnb1rharl9r3savly2ZynAjb0tQaXNLG1wsLQaupLJce8nT2hWMQjar5Oldbc
	 Rx3bL+wBFXxSPGBnuxw/HRn3guUVtkbxISNm1IGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 190/588] pinctrl: scmi: refuse an inexact drive strength in milliamperes
Date: Thu, 10 Dec 2026 14:34:22 +0100
Message-ID: <20261210134037.007121037@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-scmi.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-scmi.c b/drivers/pinctrl/pinctrl-scmi.c
index 103ec86e79198..a98ed20ab3e70 100644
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
@@ -302,8 +303,11 @@ static int pinctrl_scmi_map_pinconf_arg_get(enum pin_config_param param, u32 *va
 	if (pinctrl_scmi_pinconf_inactive_flag(param, *value))
 		return -EINVAL;
 
-	if (param == PIN_CONFIG_DRIVE_STRENGTH)
+	if (param == PIN_CONFIG_DRIVE_STRENGTH) {
+		if (*value % MILLI)
+			return -EINVAL;
 		*value /= MILLI;
+	}
 
 	return 0;
 }
@@ -346,8 +350,10 @@ static int pinctrl_scmi_map_pinconf_type_set(enum pin_config_param param,
 	if (pinctrl_scmi_pinconf_arg_ignored(param))
 		*arg = 1;
 
-	if (param == PIN_CONFIG_DRIVE_STRENGTH)
-		*arg *= MILLI;
+	if (param == PIN_CONFIG_DRIVE_STRENGTH) {
+		if (check_mul_overflow(*arg, MILLI, arg))
+			return -EINVAL;
+	}
 
 	return pinctrl_scmi_map_pinconf_type(param, type);
 }
-- 
2.53.0



