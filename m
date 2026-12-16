Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445612;
	b=f+OgRc1Xik38NKAI813JJ5Qas42nFGuZkNIZJMnPHqY1Lz5k91uaEUVjQRNmGHWt3MUn
	 67nZTHtBUxyYv3tb24CPjP0Rzfa5GqcY1PWxPkUw2xaNHb60G0DNOINjuIziRz1Ch0oED
	 Wzv89MM2h1A0Znx8XYWEq0MuQdN66mPckhnUqUlnGw/MWI4b4NJDFPhoNvfe8OMZv6H7Y
	 M3y/CxhigsNPr4gWpriRDQPhzhfpUc9tiXDEOLLx1TqtC8b+h0fW64pxXsI5o9U8OTiqh
	 j4r0YlNrha5y50vTPvYvcPI5486tGlPfVY0R0bkvWRnXecqNyuFYIAPsjhjiGsTQ1ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445612;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lGsBhtMvWzIJKnonN0H7f6tgUZAJ9cgqydMl21cx7To=;
	b=3pFyltZC/3I6lCmgI/NNr+ufCvFMwFzUMLWYmQEEeZ9WkQTlox4wKCFHxWBPlRqrcuop
	 zHXNEuGoplQBU+lIecIgsF2pTYEk5dZ4bVvw/8P8RsYGg0ZExHnU6fYq9dsmp0Ukyf/+z
	 S3L9y8pFI0DaRaJZNKmOsjqD6VlJdBjjXoORDaTyLePu5sskNfBr7RgahMUDiodq8G4pZ
	 L2k6jJSaMs4qQYhSAvusHgz0JapTpgIIeNUt8pcIL2K0cqANJ/mQA63oRtlUagdBqdsIi
	 6QI9bI70cXLDJRw1qbBVy1vJUGvBPwhqLzJUYvt3xTbGoWh0VKzXicYs5EOKm3qmjGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=waCZ2K3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E53606A326;
	Wed, 16 Dec 2026 18:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=waCZ2K3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AF901F01562;
	Wed, 16 Dec 2026 18:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445612;
	bh=lGsBhtMvWzIJKnonN0H7f6tgUZAJ9cgqydMl21cx7To=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=waCZ2K3CWR6FGHjP6H+eAVyEvrzLwxPB5v9JS2JwaizyhUYymEchSvKRspgiPIGfJ
	 /nnPUtr154GCYFWNfc26ReEqezzN7fIfPgOX6+ZalktQxWsk3GFXSiknZKz4PrXyOT
	 Pjgd9Dwhhlg52n18rfvMoevIvXCGcDMiEGIFl9Kc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 521/540] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Wed, 16 Dec 2026 15:52:58 +0100
Message-ID: <20261216145300.586116331@linuxfoundation.org>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

commit 0161945c64b04b824e84245bae0c1767e3493520 upstream.

imx2_wdt_probe() requests the pretimeout interrupt before
clk_prepare_enable() and before watchdog_set_drvdata().  A pretimeout
interrupt left pending by the bootloader is delivered as soon as
devm_request_irq() returns, and imx2_wdt_isr() writes IMX2_WDT_WICR
while the peripheral clock is still gated.  Registering the IRQ before
the devres clock action also makes teardown disable the clock before
freeing the IRQ on probe failure or unbind, leaving the handler able
to run with the clock off.

Move the IRQ request after clk_prepare_enable(), the devres clock
action and watchdog_set_drvdata().

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Link: https://patch.msgid.link/20261211122440.1167525-1-yuanfuxie@stu.pku.edu.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -292,12 +292,6 @@ static int __init imx2_wdt_probe(struct
 	wdog->max_hw_heartbeat_ms = IMX2_WDT_MAX_TIME * 1000;
 	wdog->parent		= dev;
 
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	ret = clk_prepare_enable(wdev->clk);
 	if (ret)
 		return ret;
@@ -320,6 +314,13 @@ static int __init imx2_wdt_probe(struct
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
 	watchdog_set_drvdata(wdog, wdev);
+
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);


