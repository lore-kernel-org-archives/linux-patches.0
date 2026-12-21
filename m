Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868876;
	b=43LJvvalXm9udWe30G6OfSrd7OGy6xDdZzWColKljuqb5qO1g7naytvbShPKPEsnOFhO
	 aW4XOWWKE+VCYjztQO1ddkd3JY4RPbcGIYEJjNWJOzvpvI3teLd9zk/o/9zDEUoD/oQWD
	 1DrvP9S/ujE7NRYRqkFATT2I63RP2RK/n1K6xuWlj5Y5U0vrK0F0AqT0t9eEk8uSrgLnp
	 5QuYSssVJpPNZO0NUfw/VzgqExxDrtATHHxx2zYHqkRd9Xdcpm6P4915jXH8uvXmrar6j
	 xpNWbPypkOtmxDfPtx+Q7VVdT4vUaMxQ+p0nuUq+oxakxWb3GxukkogLF72Mu0w9mVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GfKS4pT3IFFZjeJBehZFMWjXOSA50qNC/epneSccsgg=;
	b=Ff7vrfxMSjqRpedmpD0N3aALw5CyGkkuTp9OMmJBfZDIzaj3+N9blNOOJ5cbtwmRh5Mf
	 TwvMsSXj9dRd0G8j/A3TGeTHK2o+L1R7D/0Q1W7grsz6NH24HqxR7tIyoCQ8bbka/Zj9z
	 lAxbv1vfEi38mfB/r+14Fi2FuhR3fC9qPrRJwK8OVFx2KBqoViRykcwK5EgmPjxKZ5u8s
	 QeitzPslPw1aRZk2JLYIJOGWFlBgBrvMtVbnZJ/NYiSj9109JL1+ltTFNMrlkh86DVhON
	 o3qXbbE3VsZ0mZW4rARq8MUbL5jbW30JZK7I5ttwUhEZhB5NsQEiz+zBciqdO5Yp5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZyiHIzEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2D8606A31A;
	Mon, 21 Dec 2026 16:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZyiHIzEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D710E1F000D9;
	Mon, 21 Dec 2026 16:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868876;
	bh=GfKS4pT3IFFZjeJBehZFMWjXOSA50qNC/epneSccsgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZyiHIzEzm9owlD/XkKr5kfzX1wrXto9XGPCt0o4tsW12ShX/nItqhyb5Ipp7MDbhO
	 uakGr1RpXmlTAVDMYg1vBkt9y6AnlZ1VnWKYvVTFWoSfWGZ0NaHs4/T8vCpKYmVPFv
	 Mp6bxNAyV198I/7nfCmv3/mk/VRr2NgETKVpa9Xs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 127/359] watchdog: imx2_wdt: Request the pretimeout IRQ after setting driver data
Date: Mon, 21 Dec 2026 16:50:27 +0100
Message-ID: <20261221155109.025325132@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
 


