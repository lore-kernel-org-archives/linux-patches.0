Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436165;
	b=dtJk8OLA0Ev1yOR5rBTWmJ2GqxAKQvDcmr+xkGcKkQNL08ShIzHVGbyxZ9tmnvssVUER
	 uT6a0Fp7Ko8kIMXwICpFYFqyQnGgUZrqTswldUyi/jkkYwZrqRNtNNm3Uuhofx+0HX5TO
	 obze91l5kxLj0fWKGU8jW2iZDLG03PXm5KFDuquFm4/JdoGm6h2x5Yno8XwbNSc0eMj8D
	 ZFQyV3+N4B0FnkaVJcDkZi2YdmNcIlF27T/CsFX2skMSR8Vj3HlQzImxnCvYkXddi2uYj
	 uPuo6tcwWYw70fGB13gbvqF0AYwD12FIUHmQFhPCB7y2t+faVzFUODt51i70Id22+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g1+Rd+JKhyKGyLGttJY1jifV2r/T2FsxBl/GvK1b3uE=;
	b=mNCBRI3ZH2+D4vl3PDLr0NyVL1k/4wjH4ARqYMRvKW30qQk8S2qelHSxuFxqc9J3cSvW
	 41e0MaL3CleALO9AHc2yyJLZN+OtOPX3awjVxr0E5HXEkpE8E0jLSjfcnv9ekDyDZ69hB
	 NlmoaJGM1sOCFJ88FqYln/WHyL3p3st371qZ1sr43/istKgEUYI/9PmBbFIAqEl2BgHg6
	 C7XiuG7qsFYGY4oLbewq6ZH8RBGIuAd44oUMigh1ohwxhpnqUuRYo10m2FLNdD7i6kSZ0
	 ah46CH45b5vDDyx99KbPVJYR7kBNDY93TVHQfdMn/ZPr1+oG7hR8vX78l2+IltskUDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vRTnSLbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436F2606A338;
	Wed, 16 Dec 2026 15:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vRTnSLbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 909F31F01566;
	Wed, 16 Dec 2026 15:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436165;
	bh=g1+Rd+JKhyKGyLGttJY1jifV2r/T2FsxBl/GvK1b3uE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vRTnSLbu/wVW1ZbDi43Tad8UTVwzFo93wNj6/8n8Koo71ziEj/36a7V/e50h5WxaH
	 pH5/wV3HHJSgtQa3Ls01jj1r0ja1CNyOPUuzYy45i/R3WnCRBDg0Dh7c2FRMRGGFHV
	 SbCav4YW7e0dFK7tcAtV0NWbHVJ+xilp5HpLWiPU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0959/1124] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Wed, 16 Dec 2026 15:51:40 +0100
Message-ID: <20261216145406.840646188@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -304,12 +304,6 @@ static int __init imx2_wdt_probe(struct
 
 	wdev->data = of_device_get_match_data(dev);
 
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	ret = clk_prepare_enable(wdev->clk);
 	if (ret)
 		return ret;
@@ -341,6 +335,13 @@ static int __init imx2_wdt_probe(struct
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


