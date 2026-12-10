Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911456;
	b=eNQKxn8NYrd4eIS/34DSqq1SnVZOh4Z9fiBHODT1ByrmF2RPgtcU/0/+uZI/uqiwH8w8
	 xQzMHdKpffheatoURqUWPI4m1mr+f7DoKyPwpYVNfNZxsZCIEOm/n2gQ2Je7nHAk8xGjM
	 hE/wv4VVC3A4HJcA83hDOt6nGz38NDpUgU4Df9tHVjd9iUNhcuPHZcGGTg0B/ynD/sT1M
	 8olk81Kr9qWEEfyMdQqpQ/An1wIcbzAiorsP2bq9PBBxkVPUnO5Ax1k4TL/imYK0Xf6oN
	 5FYw3X/mvbte0o1k1SB/IPQn8eFKkGzv/NDW2vTD/y+ejJm90p6IcouRvx/J0EisWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X792OIZe90M2Si6IGplWBhwQlZXYQDE/C4qbrGnAl7c=;
	b=azg9lgl5k3nMOBmX1cZGnQyFn1y6WDCgBXsOdZTssxAEftTr5zy/GcDzfywNeGD/jhCb
	 WBB1jmVzVxjViA6ZbsDHEL5esGYqXgQ2QHtWEliWaZt7gSFG2PI0qqGOCohiQEMhmakEA
	 FdNpoNU18D+AtUQ/IS2OMDXkxVayUlGjEzxLkM0v95ZsX1E9BDTjGfEKVgE01iBNy1AUw
	 dKft8WB/gOxQzl6rVltDFUXZROSY2FehQ8gUTxMPA5pnObCcrxOYPYF2NM9/7PH2Ahy/H
	 8ZGCooAAioOrJ9xi4sEyXDhxMTM7eKstAhjAmNfZAA7qYfPyrTHfQS31b3MWMHP1ovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQPUm66s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5088606A33E;
	Thu, 10 Dec 2026 14:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQPUm66s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDB2B1F0092B;
	Thu, 10 Dec 2026 14:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911456;
	bh=X792OIZe90M2Si6IGplWBhwQlZXYQDE/C4qbrGnAl7c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQPUm66s/Yo1DXmI8rL3PlMNyMmfqrPSo0Ao+QRlZ2DpxwEiWPfBAQlWsHGJZQmRG
	 fbpZbqObWzalVmc8mtaWlx8kxO0padI4Shq0q/nkuDao59xcU0YRwvhybnuHNcF/7V
	 tdGDZ2sAdrc1A+XHrWlDjqnS3AsuV1oqrLzqFCOs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 472/509] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu, 10 Dec 2026 14:40:19 +0100
Message-ID: <20261210134035.870160106@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 737d492255e0cc77fed41d15bc2c2c7dd409becd upstream.

npcm_wdt_probe() obtains the watchdog clock via
devm_clk_get_optional_prepared() and immediately calls
npcm_is_running(), reading the watchdog register before clk_enable() has
been invoked.  On platforms with a gated peripheral clock, this causes
an unclocked MMIO access during probe.

Enable the clock before calling npcm_is_running(), start the watchdog
via __npcm_wdt_start() if it is already running (disabling the clock
otherwise), and disable the clock on subsequent probe error paths if it
was left enabled.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Closes: https://sashiko.dev/#/bug/linux-119dbba3-5231-4944-9d7e-e954378626c9
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261203173039.1142495-4-lee@kernel.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/npcm_wdt.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -448,24 +448,35 @@ static int npcm_wdt_probe(struct platfor
 
 	npcm_get_reset_status(wdt, dev, data, start);
 
+	ret = clk_enable(wdt->clk);
+	if (ret)
+		return ret;
+
 	if (npcm_is_running(&wdt->wdd)) {
 		/* Restart with the default or device-tree specified timeout */
-		npcm_wdt_start(&wdt->wdd);
+		__npcm_wdt_start(&wdt->wdd);
 		set_bit(WDOG_HW_RUNNING, &wdt->wdd.status);
+	} else {
+		clk_disable(wdt->clk);
 	}
 
 	ret = devm_request_irq(dev, irq, npcm_wdt_interrupt, 0, "watchdog",
 			       wdt);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	ret = devm_watchdog_register_device(dev, &wdt->wdd);
 	if (ret)
-		return ret;
+		goto err_disable_clk;
 
 	dev_info(dev, "NPCM watchdog driver enabled\n");
 
 	return 0;
+
+err_disable_clk:
+	if (watchdog_hw_running(&wdt->wdd))
+		clk_disable(wdt->clk);
+	return ret;
 }
 
 #ifdef CONFIG_OF


