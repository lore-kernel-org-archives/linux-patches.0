Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868773;
	b=Z0ZqVDYdcBZYOOI/u4A2Imhk8aAcPshGLOcx5nPndv5S/COIDPZ+nxfKncMGdyOyfpb+
	 x/GYVS1ZI7+jY4uj91NTrqfFS6DkFZfwgO+lgC77KqBU//ZgOeEJcW9kg9hRT+M5RIDYd
	 Q0gDNHsCPOx3dMdvjgF3WOJDv1Tp7FfloxjEQDnQMTVmqPFGQtiVrW/mzOu9UG7zp356h
	 tP+jHYlIsJ1J9sBWbxgTfg/ongeO/sWN2cHt4erLLYliBjtMzpwaU0QekNEyjLGtiQ86O
	 8vjBv91LWsmZ1VloQ4r1JuuiLe3ATeWH+6nRB801pLkkapXDNMZIrinLcpdrJksoUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9UVdt8H/XhTLegclyevEAnXbMSMntwfH/JWbL///cPM=;
	b=yGDnM5sov0McD83jOQGkHTXUr79JL/Rlm3DvrI3hVCp/wDSMHA7mlI7XyCzbHBIiGyIe
	 YBwHt+YWJPpgcV9yLlalfqAIFnVEFy9PmQcYAbVnCt/wpypRE5dohCDVUYlgF5w8SRAPY
	 t3TreXLSpyfKkkNBqZE++VbsjumTKOOtLME4CS0cBUQ4/4YD6DANUYj0X/udjh5lwrQs+
	 D1Y1am16dSe9yufseALaNGUNiLnPm0FQY/EazNhWVP8WHpkbMA6zicjj38emt8DhMhpxo
	 wcSyOOAoF/4l9rYss2J9C+CmqwatKIJZ06NJsDPJRkVIg4V7TXeVc7aAa3GyKR6SSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZzwLP1Fv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE51D606A31A;
	Mon, 21 Dec 2026 15:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZzwLP1Fv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C07D1F000D9;
	Mon, 21 Dec 2026 15:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868773;
	bh=9UVdt8H/XhTLegclyevEAnXbMSMntwfH/JWbL///cPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZzwLP1FvIjzmmlPvDRUXzJFHYG66auRu+3jNuSAhql2+BrTNC75pCWbx3BBQ6l87G
	 Ua4z6QwPdUFTxxg5zLKeIl0tNDEscDWz2f+A1VGis2TcXnGE4al0/f73CJVhduWSPH
	 crGtcsq0SULQDt1BFCQb+LkGpYc5Q1hw6Shp8V+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 132/359] watchdog: orion: clear pending timer events when stopping on Armada
Date: Mon, 21 Dec 2026 16:50:32 +0100
Message-ID: <20261221155109.141946938@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

commit 196df36d1e82c408dc1c2783bac2a2d9f9b8800c upstream.

On Armada SoCs the expiry and pretimeout interrupts are driven by the
WDT expired and TIMER1 bits of the timer events status register, and
nothing clears them while the watchdog is stopped. Probe stops a
watchdog that is not running and then requests both interrupts, so a
pending event left behind by an earlier user is delivered right away:
the expiry handler panics the machine, and the pretimeout handler
reports a pretimeout for a watchdog that is not even registered yet.

Seen on a Linksys WRT3200ACM (Armada 385) by letting the watchdog
count down with reset output disabled, then loading the driver: the
expiry interrupt fired during probe and the board rebooted from the
panic. With a pending TIMER1 event, probe logged "watchdog0: pretimeout
event".

Clear both bits in the Armada stop paths, so a stopped watchdog never
has an event pending and the interrupts are requested without one.
Only clear the TIMER1 bit when the pretimeout interrupt is in use, as is
already done for the TIMER1 enable bit.

The stop paths disable TIMER1 only when WDIOF_PRETIMEOUT is set, but
probe set it after stopping the watchdog, so a TIMER1 left running was
not stopped and could raise a new event after its status was cleared.
Look up the pretimeout interrupt before stopping the watchdog, and still
request it afterwards.

Fixes: 463f96e0cdac ("watchdog: orion: Add support for Armada 370 and Armada XP SoC")
Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Link: https://patch.msgid.link/20261211221604.263555-2-rosenp@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/orion_wdt.c |   45 +++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -291,7 +291,7 @@ static int orion_stop(struct watchdog_de
 static int armada375_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	atomic_io_modify(dev->rstout_mask, dev->data->rstout_mask_bit,
@@ -302,17 +302,23 @@ static int armada375_stop(struct watchdo
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
 static int armada370_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	reg = readl(dev->rstout);
@@ -321,10 +327,16 @@ static int armada370_stop(struct watchdo
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
 
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
+
 	return 0;
 }
 
@@ -556,7 +568,7 @@ static int orion_wdt_probe(struct platfo
 	struct orion_watchdog *dev;
 	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
-	int ret, irq;
+	int ret, irq, pre_irq;
 
 	dev = devm_kzalloc(&pdev->dev, sizeof(struct orion_watchdog),
 			   GFP_KERNEL);
@@ -594,6 +606,18 @@ static int orion_wdt_probe(struct platfo
 	watchdog_set_drvdata(&dev->wdt, dev);
 
 	/*
+	 * Optional 2nd interrupt for pretimeout. Look it up before stopping
+	 * the watchdog, so that the stop also stops TIMER1.
+	 */
+	pre_irq = platform_get_irq_optional(pdev, 1);
+	if (pre_irq < 0 && pre_irq != -ENXIO) {
+		ret = pre_irq;
+		goto disable_clk;
+	}
+	if (pre_irq > 0)
+		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
+
+	/*
 	 * Let's make sure the watchdog is fully stopped, unless it's
 	 * explicitly enabled. This may be the case if the module was
 	 * removed and re-inserted, or if the bootloader explicitly
@@ -621,15 +645,8 @@ static int orion_wdt_probe(struct platfo
 			goto disable_clk;
 	}
 
-	/* Optional 2nd interrupt for pretimeout */
-	irq = platform_get_irq_optional(pdev, 1);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
-	if (irq > 0) {
-		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
-		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
+	if (pre_irq > 0) {
+		ret = devm_request_irq(&pdev->dev, pre_irq, orion_wdt_pre_irq,
 				       0, pdev->name, dev);
 		if (ret < 0)
 			goto disable_clk;


