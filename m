Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382637;
	b=yqRIvGlxXHwtY2pmn64GMQMPJ8dge20G65rkl3PILxYnIetu0psdYqRjr7IT0mKCjVyv
	 hH56pUQEeqZjdrfNbd4Y4xarTorYjHJBF9BY2NEylsfmEPhkZKVsFlO6BaJPn+kVaz+AV
	 /lSwkTluvzXN01fjc5ZeTXsj0je5ITEOjF9LACv3asT6B5hxg0k3YdKquaZjDAqmAj/uo
	 7LCX8qnF7HgnrWIoaYTC0uW2IydQGYzwaJP3/lBjmCgrj9QcRW4NKNU5ySVq17ZAqsUWQ
	 iDbsp0EWQccj95szDoa8UpV617D1A2KgB+t0qSbAGtVYfQ6R5QzQXjIwRb1EJg4XTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rU/Fv6BPSzXNSFfL6Zwdvbs2yjiUb2XOnGi7Xj5aos0=;
	b=rM/2egAYIdTwoKTBIk4rpIUenVcV15KvjgtFvlhAX80Wnsasrr4J7Zk0akkCG7uu5eLu
	 IYf2TKxRczc6dajvIQoPGQJC5oYplNKogavkvKDqyFyxEE+dyCRv8RH+34NZuEV+NIosM
	 b89L3+xwLsA/2dSdSromkVT4OMLwGZJlOMhvoHkyY+BCQFcJpBkb+nmNZrsG5DSrMA3aQ
	 mv5KUc5fMWlxLKA60YgvI6JR7Drre0YRHnJRO7eRc0Gb/9r6bGr+vhbzW8oPBS7SwYPGu
	 u9Bxr7Thq4w+/Gk4d+mmAHzzXOXA4N5rCLMMWMwFL/jtCV35Zwno7rzgfa2z4wg8KSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQQoujAd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB41B606A32D;
	Fri,  4 Dec 2026 11:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CQQoujAd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 618471F00897;
	Fri,  4 Dec 2026 11:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382636;
	bh=rU/Fv6BPSzXNSFfL6Zwdvbs2yjiUb2XOnGi7Xj5aos0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQQoujAdZIJNsgpTtM2ZtVxEiarY8hOS9iNWFFfDFN+3+l9OKY6le/LYUWBAq0it/
	 Jhweq1r1uMvchAzz62IGSLhVxcgrvqeJ6s87en/U3wyfEvVXm57AWGpNXcPYxCHouI
	 Nt80LA6OG7rIEYlTmlDMICr5UD/vUh9SckWgEl1I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 537/703] watchdog: npcm: fix sleeping clock call in restart handler
Date: Fri,  4 Dec 2026 19:07:16 +0900
Message-ID: <20261204100642.076741870@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

commit 4e83ea5b22193fd0db8bcee5682935f1d528705e upstream.

The watchdog .restart callback runs in atomic context: it is invoked
from the restart handler chain via atomic_notifier_call_chain(), under
an RCU read-side critical section, on every reboot or restart.  Since
commit af084fdccfaf ("watchdog: npcm: Enable clock if provided"),
npcm_wdt_restart() calls clk_prepare_enable(), and clk_prepare()
takes a mutex unconditionally, so kernels built with
CONFIG_DEBUG_ATOMIC_SLEEP=y report

  BUG: sleeping function called from invalid context

on every reboot.  Worse, a panic-time restart can block on
prepare_lock and never issue the reset at all.

Get the clock with devm_clk_get_optional_prepared() at probe time and
keep it prepared for the lifetime of the driver, so the restart
handler only needs clk_enable(), which is safe in atomic context.
With the clock permanently prepared, npcm_wdt_start() and
npcm_wdt_stop() are simplified to clk_enable()/clk_disable() as well.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261111083236.248-1-zhaofeng2@cmss.chinamobile.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/npcm_wdt.c |   19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -98,7 +98,7 @@ static int npcm_wdt_start(struct watchdo
 {
 	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
 
-	clk_prepare_enable(wdt->clk);
+	clk_enable(wdt->clk);
 
 	__npcm_wdt_start(wdd);
 
@@ -111,7 +111,7 @@ static int npcm_wdt_stop(struct watchdog
 
 	writel(0, wdt->reg);
 
-	clk_disable_unprepare(wdt->clk);
+	clk_disable(wdt->clk);
 
 	return 0;
 }
@@ -160,8 +160,12 @@ static int npcm_wdt_restart(struct watch
 {
 	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
 
-	/* For reset, we start the WDT clock and leave it running. */
-	clk_prepare_enable(wdt->clk);
+	/*
+	 * For reset, we start the WDT clock and leave it running.
+	 * The clock was prepared at probe time; only clk_enable() is
+	 * safe in this atomic (restart notifier) context.
+	 */
+	clk_enable(wdt->clk);
 
 	writel(NPCM_WTR | NPCM_WTRE | NPCM_WTE, wdt->reg);
 	udelay(1000);
@@ -207,7 +211,12 @@ static int npcm_wdt_probe(struct platfor
 	if (IS_ERR(wdt->reg))
 		return PTR_ERR(wdt->reg);
 
-	wdt->clk = devm_clk_get_optional(&pdev->dev, NULL);
+	/*
+	 * Keep the clock prepared for the lifetime of the driver:
+	 * npcm_wdt_restart() runs in atomic context and may only call
+	 * clk_enable().
+	 */
+	wdt->clk = devm_clk_get_optional_prepared(&pdev->dev, NULL);
 	if (IS_ERR(wdt->clk))
 		return PTR_ERR(wdt->clk);
 


