Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444034;
	b=jq8D9LLQZB/m89dY6SNJLsQ/NmCZtQFb909u0xrAiJCKPsXJOVStKrz3FoBs4By/tdDC
	 BlycvkfBGjmkpbSQ3PDsV2jwjSuXyCxb36IOT3ajl/1Znuo8oYa++t/oGZuQpJ2XUBnvO
	 5Y7wduk7PDlXVEQUnDVBUib66ReqbaH2n/PMhGQbcKPLyOnJZ3v0qcfj+bb+SXiGCvgA4
	 uu8xzJn46Tl08dOLXfPU7DOJOCsv4Q1WN0TVY9BJojxjBZKzRMb/0k/t1/V65jncXZV4x
	 KCKY2Ap4X+Hsdf2CSS6GhxBl96XkQ5AzEhZnfYYXl5UKeqlLFRJebdgwP+ZO4rolNJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=riIEUhmhjoSp5i2cNgaAiibM/VUw7cu1iWDHqaPE+iI=;
	b=hxBkJRarDrj03whMP6X9JMAvWsFAQPvjJl6O0fWXL8PdoeL2JPniQMd6L6s1K5Zt8PHg
	 0BFqr/Rful2aJuvETaCgIT6e6hM/ZyyopO2t71KoOjFvKOwcyYeu6V8QHWDZWK1YgdPnS
	 ECmCv3Vq8VZDM0Ia1ilaoJUEcTLv17FFrgBf0L6T2OPA9kEZv+tdTG68KTuo0z3as67gU
	 HMrfb1uFeMVBIWbtd/fewQmJCgDQQ+S5zkeSXHdc5Bm9BV70pTrHBFs2dWZdObBAL/eW0
	 4eN04JgtJ5A3LDhg4aBtDirikL7E0fPTSgBooSicaa0emaLVYRPAtqX7e5WTRIRDykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=09H0iGKF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F89606A338;
	Wed, 16 Dec 2026 18:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=09H0iGKF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1481F00936;
	Wed, 16 Dec 2026 18:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444034;
	bh=riIEUhmhjoSp5i2cNgaAiibM/VUw7cu1iWDHqaPE+iI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=09H0iGKFdA4RnrBeMzXxinzKBLJdlsgC+II9+wdXoSC1IZ8Gv3O2GoRMm0RkVn1Tn
	 Ff91mRlp9iy5l6b38x72d7JBeKB/zCItt4A+jyFzk8E7jSf4+NSovC517spNy9vLHU
	 D3Qzq3itNq+jmTgMwWdNov5LBg43XmHa5aKHy5o8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 597/631] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Wed, 16 Dec 2026 15:52:53 +0100
Message-ID: <20261216145310.109427562@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


