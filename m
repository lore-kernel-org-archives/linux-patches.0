Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869690;
	b=rLSJ3RYalkOQSw75T/pZ8obx+PDQA+Ncj0Vz06WANUt0sGT+DkergY6bPx2kaHTodH+8
	 saWuOBpIxp87JMh38vtmHvMdR2oiD7GyLhJxzwRhqgW7o61N5QuMKI7ewOeKVcA5SVIoC
	 FcRvN+Gyt9AMdS88Xwqejvrn3IFzKMoOw16ywsyPo8wwUCJv0fcDp7ECQpbOHCwzkfe8a
	 TPqzDF3Xbu5OrGkm5O3v6X8GE4hFkRaWtTey0CWSnDX0XS77FOcxA3S2bPETvzEMRe8a1
	 qO4UZtenj31Yghv/q0VVs/zR+NoZxCs7nxpo6IMaXac14IKcOVZjFe9YYsuaqGu1FeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869690;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=77m189lxQcz89dGVzooSeIAxkPz4k8ucFkITfQ0AJWE=;
	b=sHhdLW2sF7KLiDByxysLLoTBRwjyhuj0WTwBMfzpv3yiAAwECqzmWY6p78oi6/BCmKLJ
	 ocS22YOAhHRE0v1JwAGfVVYqF656ogu8onL+qnp7QDwPzPYJEQ9UmL39cZh98lvtsbk3T
	 KG66K9rW4vUUcICryX3BS0X8GmU0jfJQBSsf6uXI8Sp8GlyXx9+KoADVxIb8ujG2eHTPS
	 xn/ektBiA2Hc0MJi+rTxNUQJOx/rAtG6UXwEaXArZ6FmmT7eOT56UBBRcwY5t9i07/mer
	 ZpcJsH/RBCdU/+ZYjrZ01VubJIwy8UDVLSOfcvrXBQO6YJPVCioZ3ivjVlMU9WzRp5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQWn3Mdf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CB8606A333;
	Mon, 21 Dec 2026 16:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DQWn3Mdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7E011F000D9;
	Mon, 21 Dec 2026 16:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869690;
	bh=77m189lxQcz89dGVzooSeIAxkPz4k8ucFkITfQ0AJWE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DQWn3MdfP7P6TQ987HLaWwUwbGqo2jZ/UBCjpKvRNOBrA9LV7M2mYvajKNwQ/6uVP
	 knEwfgPpa+K8U+Q8AKMj/28I/nsO97btTU8R/M6h/TyWFCHeB7oNSwTdkJ2kj+lxyh
	 ohNVKbqN5QIRLi9a2uf4sAaALVVoSkQikCk9PZxs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 138/336] watchdog: imx2_wdt: Use dev_err_probe() for the clock lookup
Date: Mon, 21 Dec 2026 16:51:19 +0100
Message-ID: <20261221155106.545241625@linuxfoundation.org>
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

commit 142eabff7909fa79c300e09463f4a5c696b621f3 upstream.

devm_clk_get() can return -EPROBE_DEFER when the clock provider is not
yet available. Use dev_err_probe() so that this case is not logged as an
error and the deferral reason is recorded instead.

This is a preparation for allowing deferred probe of the driver.

Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261215125024.2253228-2-stefan.ghetu@nxp.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/imx2_wdt.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -289,10 +289,9 @@ static int __init imx2_wdt_probe(struct
 	}
 
 	wdev->clk = devm_clk_get(dev, NULL);
-	if (IS_ERR(wdev->clk)) {
-		dev_err(dev, "can't get Watchdog clock\n");
-		return PTR_ERR(wdev->clk);
-	}
+	if (IS_ERR(wdev->clk))
+		return dev_err_probe(dev, PTR_ERR(wdev->clk),
+				     "can't get Watchdog clock\n");
 
 	wdog			= &wdev->wdog;
 	wdog->info		= &imx2_wdt_info;


