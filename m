Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442219;
	b=xqw357Zy7c3S1/tFpUnCmttdc6dj3IQoxRceLL0k58HdWrY7gomz7n3+qDGD22ans8ct
	 BFBSqbxpLMSH/8bNnKBM2J8v++8Xz/lXdbNQ6Wpo/4u3v0BUbLsi0cHAiNzyFTO8xfmCI
	 POaZX9PagCoSZYZ2A/HHCXBJr076LzgcmLQT/KGc49ZRsrTwinqtNbpWlikxwyQGB+4Fu
	 E8X0CjN3hL6oX1rFl5Hk6uprZfFEHaSYGqeBqzpyTKxWSrWhmw92lMwB8mzeswFLGlWND
	 6o5MNNpjC4SZjRBKqbC/Ip6Tc3x960xbn3Lvt8Cj8Qc5pdVEEtbalRQ72kmiRDG42kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pN5iNG8FTQMlNB4rXTsH6YG4ScHhZBXsRsayOjo2T0k=;
	b=WQLEAns/Kxv36OeF628AfjuDGWQYDbVwa4D/KWsg9JJA+S3x8b1jtWEmci7k3HFySMDy
	 uJ4BTr3TiAsCabjULKINjXL2N/0z5NZW8+7YMeIsq5Kw/h2c3z1LEQljDj55sYsnEMqus
	 j/MTqMyYFA4bO6hy/k2nUnyvKRmyNcRSW3EDm5JlZf3O5jgYUF1ldhw8GVpyAt+sF1Vzt
	 IELqXsVkTD0AU1iMexyi5SQlGbpr1tbbqcVQ7nYyNFm3kxL0Pc5SruqNYm8W4auh9oVIf
	 HFufwSLNbOe2NA1gpJtcaPwUn5691ONL1JHSKPXVw96TM701kotSk/h8HdmJa9iOJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2i5rzcPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB5F606A31D;
	Wed, 16 Dec 2026 17:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2i5rzcPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F9F1F00936;
	Wed, 16 Dec 2026 17:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442219;
	bh=pN5iNG8FTQMlNB4rXTsH6YG4ScHhZBXsRsayOjo2T0k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2i5rzcPVkvpS45gPWS3fm52c2B8X+QP3ig2TV9tdrW6S0Gm951zjKgDx99qr4owtb
	 UHrpRR8H9Id725rE7gOGIryNUQ2mYbBDd5sfwpLHOVvILbAzdaMWfnJH7Kg28fS2PZ
	 4yw3vSKVtkHa2wKZhZakSvn0Tt9pFRLY660e2tyU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 702/747] watchdog: imx2_wdt: request the pretimeout IRQ with the clock enabled
Date: Wed, 16 Dec 2026 15:52:52 +0100
Message-ID: <20261216145324.198514674@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


