Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381224;
	b=pJDbeSz+5I1Wi/MJbss+QRVVP7ZXITaQ+N4LHnwWtY2AvRVdsKXbNHXODFYN86uu+5u7
	 bhFKDdJ0btOOuzEmjAd3YFFnSECuToiYN0jGtOXxHu55BL7XVvc+5Ku24h2GZS3TMkcBF
	 7hu7ycdMbjaITuvNTpHctAx/Df4pZx+3FwwVwubgHvWbE+i3oHKqYw43E4P28fPpJi6C9
	 xcKfTRrB+La1G7BPAl60Rzh5n9uUsAcXaj9Qg4BlJargmAjSzJWhw8CrcQ4YIYmsSPn7N
	 VfKwuGQaZGvct6rWB808xpOl1UB44z4BajkDiAfU/JYmpPgUNn0UhhO8+dGTZmN1yEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lHrGeDRvuUI4AbY9eTk2tZX2RMQ84mbThnyUxeKxT/w=;
	b=BkZLNyiQVqjJTUfQ9YJDG91O8Mtkgo/hn2UjrJC0w1jPFoFzMFj/g8NWfDbJJzYsj+9w
	 hMSiPbrBVeXX79U+wySJhzE9VVIoYgCZYJ5kcTdfDfyXHwXPWALxq/CEbErXz5vjkQahn
	 6+2Ldz0tI7sPG8h5l99rmmAu1I9F0x8D9hN0hlB3KGrSIpy70QJC7FJCsLR+VehnUagoT
	 1zf9qoGtX4onqS5TcKL/noPyLPrdcZAVz1Xx9jVNIqjlHoRA53outEjXokP5dXk8Xn2aE
	 pzXUAHVxnPzhwU+qDNk4UvvkkfjEY8rjj2OrBeCcSh2QM5ixg1e5hBPfJ5c3g/5OPqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jd7vabjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1052B606A322;
	Fri,  4 Dec 2026 10:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jd7vabjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35C871F000CE;
	Fri,  4 Dec 2026 10:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381223;
	bh=lHrGeDRvuUI4AbY9eTk2tZX2RMQ84mbThnyUxeKxT/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jd7vabjRyRl65gwbwvA5ORcaJQdZwAU5frg06C48Wg2aNuDqYAGG50xlRW+VoHisu
	 JzkbpVjfUsKY1tx4tRM/7xM/5OsgvRKJtySd+2cec6rug4E6AGM/QYhCgqCE7HMRUt
	 yKiYEBqbdC/HPplVwJ7DjGNyDu/hegkKryhZiOx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Antonio Borneo <antonio.borneo@foss.st.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 610/742] watchdog: stm32_iwdg: set driver data before requesting interrupt
Date: Fri,  4 Dec 2026 19:07:54 +0900
Message-ID: <20261204100651.318829510@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Antonio Borneo <antonio.borneo@foss.st.com>

commit 25c38ab9e6b69cfdc13aeff19470f7d0893b1702 upstream.

The interrupt handler accesses the driver data, which is currently
set after devm_request_irq() returns.

If the watchdog was started by the bootloader and a pretimeout
interrupt is pending, the handler can run before the driver data
is set, resulting in a NULL pointer dereference.

Move the IRQ request after setting the driver data to ensure it
is available when the interrupt handler runs.

Fixes: 3ab1663af6c1 ("watchdog: stm32_iwdg: Add pretimeout support")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20261106163429.618392-1-antonio.borneo%40foss.st.com?part=3
Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
Link: https://patch.msgid.link/20261116132416.1184447-2-antonio.borneo@foss.st.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/stm32_iwdg.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/watchdog/stm32_iwdg.c
+++ b/drivers/watchdog/stm32_iwdg.c
@@ -359,15 +359,15 @@ static int stm32_iwdg_probe(struct platf
 	wdd->max_hw_heartbeat_ms = ((RLR_MAX + 1) * wdt->data->max_prescaler *
 				    1000) / wdt->rate;
 
+	watchdog_set_drvdata(wdd, wdt);
+	watchdog_set_nowayout(wdd, WATCHDOG_NOWAYOUT);
+	watchdog_init_timeout(wdd, 0, dev);
+
 	/* Initialize IRQ, this might override wdd->info, hence it is here. */
 	ret = stm32_iwdg_irq_init(pdev, wdt);
 	if (ret)
 		return ret;
 
-	watchdog_set_drvdata(wdd, wdt);
-	watchdog_set_nowayout(wdd, WATCHDOG_NOWAYOUT);
-	watchdog_init_timeout(wdd, 0, dev);
-
 	/*
 	 * In case of CONFIG_WATCHDOG_HANDLE_BOOT_ENABLED is set
 	 * (Means U-Boot/bootloaders leaves the watchdog running)


