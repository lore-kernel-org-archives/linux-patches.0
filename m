Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869688;
	b=aBsFG7ml4uJO24m5rG69VOGG5KQ7Sgk8VNwwhb5QPWPtp48h1Xh3v7HlNLCgqr+agFW4
	 a52bKGJwNZgVIsZ0Svk9UDwqBfbj3alEZEalOiQ4yupOiNNpUgDeixKxMm/MXaSF9CfXA
	 4Nibx+1iwXHul3ayK9yDWDDmj0uKa7AeEgUdAq3JbO574kCL5hPFuRwxGAJsOeTScHENY
	 EzpzkL6hFXqCQly6DmRssKWdy5g8DD/HZF3IHmFMtEBndWXOYd2HeYD2FRm3u3q5OludV
	 vhZBeGmrv9Bvg+dj+CZPyRhUmFgrbI6ZrDQC0KeNwC9WaNlqsgAAxxbTtQd003/nM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDdTZ9mZw5WF4yXlwaV+6q1IH+0AoE3nwZCKfEvMjcs=;
	b=oL0dTc+HEd+ERVBOl+keY9HV1BtGoQvU4FqbVPbZi8/aIITlmsl21i0UgQGxrUnmWt0m
	 Coos/VXZ9RYZ6OjivgOMw6ONWBL0w5c2z11Zz9LWjKmWZjwlSPASEVH/0MDp1QeaIdSuI
	 syctJ3hhEbGkAWUhFQ68P3aC21xnXfgZL/d2XPp/FGr9NKFHTuZf2M1Y3ysULYjWQFq4H
	 VD7g606px0YB46A84FjbkxB/4di8sdxV4JKVp7KNdp4eotqzZMptL39+QzhtfBsnEPOu0
	 E3iELr3IkVWhrrqPWqOD5ecZgHHkYQbLul956HQHxh9jNoR5c61AWs4Pwruu+ANAL0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="QI/fTjBw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E01606A31A;
	Mon, 21 Dec 2026 16:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QI/fTjBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2581F000D9;
	Mon, 21 Dec 2026 16:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869687;
	bh=tDdTZ9mZw5WF4yXlwaV+6q1IH+0AoE3nwZCKfEvMjcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QI/fTjBwJAIZVmNsY46aImGfsxfw8RFMHF86GAYqsSN5AWhafxcxz4mGnXL3fydMu
	 lijwFJcCiygjoPFFLP/Sdp6aMQXllh/UKGAnXhPgxi4M1VuZs7PyA8M4xNbFK7ydwd
	 csa81zgwdd3glsz9EtM4sMyJFOvCTv/nM731aLgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 137/336] watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data
Date: Mon, 21 Dec 2026 16:51:18 +0100
Message-ID: <20261221155106.522248383@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Stefan Ghetu <stefan.ghetu@nxp.com>

commit f20a44ba54b56cdf0434d95a66eae51f9d33ffc1 upstream.

The pretimeout interrupt is requested before the watchdog clock is
enabled and before watchdog_set_drvdata() is called. If the interrupt
is already pending when it is requested, for example because the
bootloader enabled the pretimeout interrupt, imx2_wdt_isr() runs with
a NULL driver data pointer and dereferences it.

Request the interrupt at the end of probe, once the clock is enabled
and the driver data is set. This also means the interrupt is freed
before the clock is disabled when the devres actions are released.

Fixes: 39487f6688a5 ("watchdog: imx2_wdt: add pretimeout function support")
Cc: stable@vger.kernel.org # 142eabff7909: watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-3-stefan.ghetu@nxp.com
[groeck: Resolved conflict against commit 0161945c64b0]
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |   17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -335,13 +335,6 @@ static int __init imx2_wdt_probe(struct
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
 	watchdog_set_drvdata(wdog, wdev);
-
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);
@@ -360,6 +353,16 @@ static int __init imx2_wdt_probe(struct
 	 */
 	regmap_write(wdev->regmap, IMX2_WDT_WMCR, 0);
 
+	/*
+	 * Request the pretimeout interrupt only after the clock is enabled and
+	 * the driver data is set, as the interrupt may already be pending.
+	 */
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	return devm_watchdog_register_device(dev, wdog);
 }
 


