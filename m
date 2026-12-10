Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910798;
	b=JSqPVmoXgGfBTJ9I/tbdHvTg4A6dCPTvmN+68rUVJ6FNmYnSyEpd/3Jxas4p8Qy7YgTn
	 JFuopQMwUnNOKuCiJtIjrAep+HAV4fun9ZgVxMdDeA1yrIjXl/VmnQuhdUs49MgIBuWqn
	 ZUex1Q51+rDqE6mGLaDW3d+ouoJgTDASUXiTzZ2zehVqCGQbBFZoZTnx85rxagdnXIRvl
	 L/rHMKHDhY9sg6USm+1bTp5xBaBsoIp7wHjCHlyUupVwwDBRJ0fWQrtqNBP08gFK6DqT5
	 qdJ7JHteRDsKpZUOFLHk+fAzONzBv/jyeVFRTvDpk4BOJjRcR6VErPNwS9/ab44Hl5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aHQ2HMh0Yz99mTFhy74g9y9UtpXJT+FYx5HIISo6nhc=;
	b=JDtqzP9yViCODCGhzm4toyCotlIPYnB/mYih4BfG2AF2hMY9zzNjb5pBDU3AvKACC3kk
	 MG4ay3IMi363wNLAWW7BMSKQXRbD1QJx1EquzIM39VPKPZlnTQQ77QOuKTL/ZXfHiqbof
	 q6v219GMxNSQAOYZIclRan8tDe3drzmcdP9RDFzm0e4fbBULYzo/bcuNgNLg4seRUiAxC
	 kmZHqRn/1Cau6mJcfXMEHEwlwGIRG2iUqDO7pLxmIUsfGq+WC10y1aFdzwdmzcP8d8Uxh
	 ONop3WM8eQiYb6KbjyIhzG8n/znLPpJLh4y71pW9Hb77FPLWBome95MX4XTXEf51jcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+jEfrBC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D527C606A31A;
	Thu, 10 Dec 2026 13:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d+jEfrBC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38FE71F0092B;
	Thu, 10 Dec 2026 13:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910798;
	bh=aHQ2HMh0Yz99mTFhy74g9y9UtpXJT+FYx5HIISo6nhc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d+jEfrBCVRpKP/4YEzaIHLrJPj/SDoZo5zB7WQzmCJUxcYx3Y94OfgabNs/77Tm6R
	 t/WTUOFGxKiHHS+hSVsRxBydReF31pq0F3HrJnsJxrIaHjIRnx07piBdrVeXdMicAY
	 XvCgNHs4M2dhJPXBN1WIh19W9w7WY0kKWfLLrLx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 202/509] pinctrl: scmi: refuse an inexact drive strength in milliamperes
Date: Thu, 10 Dec 2026 14:35:49 +0100
Message-ID: <20261210134028.723999429@linuxfoundation.org>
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
index 7a6c3bc48f951..4e7aec4d6d36c 100644
--- a/drivers/pinctrl/pinctrl-scmi.c
+++ b/drivers/pinctrl/pinctrl-scmi.c
@@ -11,6 +11,7 @@
 #include <linux/errno.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/overflow.h>
 #include <linux/scmi_protocol.h>
 #include <linux/slab.h>
 #include <linux/types.h>
@@ -296,8 +297,11 @@ static int pinctrl_scmi_map_pinconf_arg_get(enum pin_config_param param, u32 *va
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
@@ -340,8 +344,10 @@ static int pinctrl_scmi_map_pinconf_type_set(enum pin_config_param param,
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



