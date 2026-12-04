Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386744;
	b=uGIYtGuIewfo3BhTlSAG3YLQM+F9V3xy4eUj9ECI5Jo1QVoNqYTrmkv8gUPme8rFTIeF
	 BNB199p2iaMpcXRW8K94306LJme6CPBMG/nYp6+RAV7CINDODw+nfK2/ALY8avt4AtA0Q
	 JSe4UhtPljOx5VRvDJLc8ZtmhMY/1OqCwTryya8HpStf9TXu+pNyzBfmCZUNTZ/iEzjmS
	 QUqZ7utBqr67oE901TzvHf7HBk23N302qakv9R/TRnPEKviGhgqoGLXOm0QQ2UOcg7o5F
	 Qe7KJluQbVzna9tbeR3FNO0BcZRXQPnHPIYO3mgsLqde5D3ef4LwNj+nBkxUKej7DcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rt/eDhBZo6tNtGnhekZ46tczSwEf5ugVlESoFLi/MfI=;
	b=Ju555j2n7/LfPBYWpG+iQjWGcrn+/omEq3kgk3bXc/nUw41BHuTqcJdSm3icxlUeS98f
	 Cy7qvqgOls8UguxECIwDuUWPOUIBqNC2Tm8Nhi/t1Bx/kU4rMGDp1TrzaG9YWlTq1fVUH
	 ORIy9qRbtOme8aAHIlxonxrL0ISKOKlgg17DRgNZt4nsRsBUNSRvuC1B14K7/rpGB0fIo
	 OUBfVc+Kuqior1M2ENy42j05JwQ36kd1dCnWPN3DnSM6u0Yfc+MVVIWo0MJslfcKkD0hE
	 r1QdZYfmUQtiPlG5duqFa4TgiOeI0lHwgR3Wuk9GQeYPTywHupX57QhORhLcWAICJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Ak1AHta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A585606A332;
	Fri,  4 Dec 2026 12:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Ak1AHta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD23D1F000C2;
	Fri,  4 Dec 2026 12:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386744;
	bh=Rt/eDhBZo6tNtGnhekZ46tczSwEf5ugVlESoFLi/MfI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Ak1AHtaoVOMs5iqrSiqH9o1nx+O0GdZmU26ZXcTHNMqRz+IuGcjNLAwC3M3eDtyo
	 rBTawHmCM2M318t/gnX9u0SekutMEGp6muTQxeb2qH2w5+JjnXGTBPtG0T6jelV9R2
	 8hbAzbUfP3D7VkUnV0JaSpuGfp8LqNXjHlDFH2hY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1095/1167] watchdog: npcm: fix sleeping clock call in restart handler
Date: Fri,  4 Dec 2026 19:08:42 +0900
Message-ID: <20261204100730.714676730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
 


