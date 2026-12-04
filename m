Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379837;
	b=aCv17wByknv4ekpGU3rDR1LPBKJj925N+apvMbIjuMsTCTuxdwguFmr9GbKXW1uEnQeh
	 YbcnfqNzCp93GruPrqR8CljJNsoQjNRx6KOO/kZEjhPXlV6evOdi2d04afLq5nbCka/0I
	 mWjysZB3OkG8dzILqcYarCl9ZXfvbEtiRDO9R66IUVZmDUh1ioSNe2n8gAlv4z4u0O5Yg
	 JzaOWkmFCqcsSN7Uj3rm8dXNxgCoYZa+G2PBAeEpv/DsLduEO9BIZCm41CEz0lYddbtYN
	 xF5mAFEHT9fnEG0VbiKGLI6AV+xCA7kMXbWzwzzeaN5NYLSVWssdXeEcTGUEFk54cxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DOwLuPIwvFZjgQTWIbtyknVBq54PrsoS9cd0oVQq+1U=;
	b=YGuK0bSHjS7WP/nTi8J66b17XTKNyRZ13rsmCYi91ovaMuYqsIe1/3QGVGc5IImZPUEf
	 yZNS4kiA6JiVkCWVyPJ21YaGPJaDlc/S5Q3KzKF3PJ6GoWbgbEJQECUIHVfRh413wLGQ3
	 ndk4mm8zB5HYHSc/E9LH/Xl3eTCvChkxYu3KgMKtmVjFbp05Nx9dURieFIJkiMuPjBbGs
	 etxux63DfmVhHJyXvEoF6aOjqvVoVzM4EhCp5sC5gczr+lDwbiJkuJfcrLdTMOFIRGggh
	 wtheVbub96bZ6v64xXCT4D+I2ZS4wQLZS8SQ3OLcrPBDnAgGuGLTXUjbcHtWGIcOU9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCQbeljY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F2C606A32C;
	Fri,  4 Dec 2026 10:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PCQbeljY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9581F000C2;
	Fri,  4 Dec 2026 10:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379836;
	bh=DOwLuPIwvFZjgQTWIbtyknVBq54PrsoS9cd0oVQq+1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PCQbeljY8mmKPMwjWLLi72quU5BgQOmrJmmbUuqJheVuzG+xfuxV6+yittjUHm39W
	 W9IIAXnfvb2imxfLkP9mKI4lujtxrP3a7N05AjZHsSVzE8cCds7+QXRQoutPMbc0sK
	 C3GfTYQu5ahD0wnqCfoepKwzsTRTdfHfl/gcK2mc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 051/703] watchdog: rzv2h: Use pm_runtime_put_sync()
Date: Fri,  4 Dec 2026 18:59:10 +0900
Message-ID: <20261204100629.012438326@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit ca800e625d18a9f5b19f94ab837ceb3fccdca22f ]

pm_runtime_put() may trigger the idle check after pm_runtime_disable()
is run as part of devm_pm_runtime_enable()'s cleanup action, leaving
runtime PM active.

Use pm_runtime_put_sync() to ensure the idle check runs synchronously.

Fixes: f6febd0a30b6e ("watchdog: Add Watchdog Timer driver for RZ/V2H(P)")
Cc: stable@vger.kernel.org
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20261001165201.763882-3-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/rzv2h_wdt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/rzv2h_wdt.c b/drivers/watchdog/rzv2h_wdt.c
index 83540dd9a37b6..057b890de0b05 100644
--- a/drivers/watchdog/rzv2h_wdt.c
+++ b/drivers/watchdog/rzv2h_wdt.c
@@ -174,7 +174,7 @@ static int rzv2h_wdt_stop(struct watchdog_device *wdev)
 	if (priv->of_data->wdtdcr)
 		rzt2h_wdt_wdtdcr_count_stop(priv);
 
-	pm_runtime_put(wdev->parent);
+	pm_runtime_put_sync(wdev->parent);
 
 	return 0;
 }
@@ -268,7 +268,7 @@ static int rzt2h_wdt_wdtdcr_init(struct platform_device *pdev,
 
 	rzt2h_wdt_wdtdcr_count_stop(priv);
 
-	pm_runtime_put(&pdev->dev);
+	pm_runtime_put_sync(&pdev->dev);
 
 	return 0;
 }
-- 
2.53.0



