Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436156;
	b=Rdsx6GSzewWOdQxmNj9/iARO5PcIpGB0Lsbg2t9dFI75Y+GA2zkPywg8MnVKP4XBnL85
	 vaFUArMFLb9wsEObKRNBbnPrZ6/enWlpCr0/VBeG0XO/YdkNk/A6FlGtXMNSs0Xt8NNYv
	 9hgDDRyRnWzWfQB5iBHI0YEGZHq7/q40rCBcXLlRQGKYf2TOhgbCLQOKy75LSjOFCH7no
	 z1/rrE6qeseOaMwH9G3VC3tMjpleyB8/Ccm0daGHc93to3tj9BD5QMz/w15n8Yyf3wA1A
	 /FtOtGewXM7Zxk66hV19Vgmp97GrrbfycModZA7/BUGONryFfSc+OIpqIhQK68AvKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pxrUTTicRbjo2mYBILc/bpIYnODTbRnggFG+oNKN434=;
	b=GgrJUbIWRjdYsuL/+tJp2na3oCi9YE60q6YggtJcG4GWtgT8T2QNKGkjZxDB3629UcIv
	 B8v7pVdtESrrAizKT6wJe2dqYOiUhrxno/Vt0kZSCwIZi4t9t5Tdy28IYIEU4mPTovkWH
	 jUPxUPecAoTeMlBrO4DpbZjtEaqsTr5OYMNR/wu0FP7VeqaCwIy8w4HLpzUrHkeWqK0CF
	 fmE6Uw52ML415KM+LH5jWXRn/V5Z64FHdIUHWwBVucGAs8krmOSeOCdK3SCCW/naIBjLw
	 B3gsFtA+GMk+1Ad+LuKaa+1ahdrmO5e5trXxSFxJ7YXl+urPliLADmcSYQa5UKmqdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1VYjXco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE34D606A31D;
	Wed, 16 Dec 2026 15:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w1VYjXco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0241F00936;
	Wed, 16 Dec 2026 15:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436156;
	bh=pxrUTTicRbjo2mYBILc/bpIYnODTbRnggFG+oNKN434=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w1VYjXcoicONm2cztRpqUOzqc2tQdbgWb1+/j0INc4T9a8tec4oK15ZxfU111oSW5
	 p/ohorIhcn/ifmmk8taSglfBaQORokL5rWt2+19PrBGu14PGDYH1GqzFC+PXkhXFdM
	 +jz1twmvXVKyGQdswydXh78kvhP0ajPM4y6b/V+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0956/1124] watchdog: aspeed: bound the timeout before programming the reload value
Date: Wed, 16 Dec 2026 15:51:37 +0100
Message-ID: <20261216145406.760689657@linuxfoundation.org>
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

From: Liu Chao <liuc63@xiaopeng.com>

commit 08569b1a0aff7c6b1fee91a94482099b293b136d upstream.

aspeed_wdt_start() programs the reload value of the watchdog from the
timeout in seconds:

    aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);

The driver advertises max_hw_heartbeat_ms, so the core lets a timeout of up
to UINT_MAX / 1000 seconds through and expects the driver to clamp it. The
register holds 32 bits at 1MHz, which is exactly what
aspeed_wdt_set_timeout() accounts for:

    actual = min(timeout, wdd->max_hw_heartbeat_ms / 1000);

aspeed_wdt_start() does not, and a large timeout makes the multiplication
overflow so an unrelated reload value is written when the watchdog is
started.

Clamp the timeout the same way as aspeed_wdt_set_timeout() does.

Fixes: efa859f7d786 ("watchdog: Add Aspeed watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Link: https://patch.msgid.link/20261211101657.1859918-1-zhugl3@xiaopeng.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/aspeed_wdt.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/aspeed_wdt.c
+++ b/drivers/watchdog/aspeed_wdt.c
@@ -183,8 +183,9 @@ static void aspeed_wdt_enable(struct asp
 static int aspeed_wdt_start(struct watchdog_device *wdd)
 {
 	struct aspeed_wdt *wdt = to_aspeed_wdt(wdd);
+	u32 timeout = min(wdd->timeout, wdd->max_hw_heartbeat_ms / 1000);
 
-	aspeed_wdt_enable(wdt, wdd->timeout * WDT_RATE_1MHZ);
+	aspeed_wdt_enable(wdt, timeout * WDT_RATE_1MHZ);
 
 	return 0;
 }


