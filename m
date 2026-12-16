Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444972;
	b=F5RLM69ensPPHwF7H53SzlyqUwNP+BRkEeZvNnQhaGmC7Fw6RK6wwiAQNpGjSk/wRXGP
	 bQQtzajDoCirWYscIzSPFOK4Uj0hyvatSOHVCQEtYMgCpFoNRApP1GwKD8oeUOaiA4FbY
	 f864T5U2cHt5w1yjUb/E2cPWLe2s8LtaeJQIibQUvFVsz1rKZfyfJ6p1+Cp5K6I5PNVjc
	 XUc3Js4fTetygctSvahCKHdlEtGDbND17mjhYMJ41HPxc9AKryFI+/GMvc+LP8qv5PwCO
	 wzYjTSQPl5PtEJnYfvOr8/cPj+i1xCPXYLlnqWGNJB97XmHcazNwLnHssn7uYNxFebQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gDAulMIiEAYM7+srJW3bT8ZBL3j53487WnvmhDf8GlM=;
	b=hqnqAHXWcwnwdWih52mwqLpMYrklAx9CufD52KI6WZckHcXZousjLONWAF+FXkidylor
	 9S+BVqgrXor1sRLH8n97w54r2UO1yKbVIBpjsEA/F8rzQkXGNYuBh85Q3sGulDUIsxnLh
	 PQvouR87kt3Ok6XS7T9RsACagG3LwBOYkUrflm9rDbVSslQ4cpMkzzJMSoPx2DSMno2VW
	 r05eVSY1QO050bHgLFBf0z5CXiXFRkdE/0z6QMve+TM0hQp9+bB7IQ+P9Bw1b171qWsYU
	 RK2aLNNepmIk6t5JFX+1vSa3nRFHo1FGCqvnEVY5jKlWvR8HLybFFTO9nVvcfE08ksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yUDUea2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67CA606A336;
	Wed, 16 Dec 2026 18:16:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yUDUea2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2008E1F00936;
	Wed, 16 Dec 2026 18:16:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444972;
	bh=gDAulMIiEAYM7+srJW3bT8ZBL3j53487WnvmhDf8GlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yUDUea2zqhkNxTMj2m59pyVr+nBkZaCnoomqwjegii0M/nKlihRtFdUZ7AzW9p1o8
	 B4cpVgpcfMPLOZ5cSt7IRT561BuXe1+9la4pxHy79kPRCJ3A7EJsTk/5eGl/DV6x9E
	 j5T351oaz5IpKPwi9b8aid5nM8QtLEmnm+ASvFPI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 294/540] hwmon: (lan966x) Select the MMIO regmap backend
Date: Wed, 16 Dec 2026 15:49:11 +0100
Message-ID: <20261216145254.325992887@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Pengpeng Hou <hppiscas@163.com>

commit 432dccc439e82c8cde4ba5e52f820ae356564229 upstream.

lan966x-hwmon.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but SENSORS_LAN966X does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: c8f55be4a1c7 ("hwmon: add driver for the Microchip LAN966x SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/20261130132053.82864-1-hppiscas@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -827,7 +827,7 @@ config SENSORS_POWR1220
 config SENSORS_LAN966X
 	tristate "Microchip LAN966x Hardware Monitoring"
 	depends on SOC_LAN966 || COMPILE_TEST
-	select REGMAP
+	select REGMAP_MMIO
 	select POLYNOMIAL
 	help
 	  If you say yes here you get support for temperature monitoring


