Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917989;
	b=p+zGWfAGmOFcUVFP4FDqfUS9q9vsBhCsOUEhEVIcg3FF8vs0JRSkyQ8TBH2bRQHkRZ7J
	 EHg6d2y9M1LVbbgJe7s1W/dbazz71FMkHj0VNIG1d5kLYMrLNdfNMOMacpgOO0kVE32Ih
	 9SaaNVKWmg9VtjHqpf7V325FbrNcYGq03/iugrWqGw7CxwGlh4D1tDI6mBjpEet26waVE
	 YQgwEUyFHCXgK9zlzMAyUPs84Y3r5BEz8yyG4rPxlHqcuvoIp9/c5aRShdEr51hQ68gGp
	 RpUUdh4nuwByNx5QhTWKWCv3ixtGoR6CGMPo9/5T0a5/0w+bDM4TIQyTsJsUWff9n1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SnqeDFlNmk/JTMMcm0Vo9oOGHfMn8NoDBjn2Ejo6EU=;
	b=oUXx+vAzDkkD2o16vr8r/YlkNNhWTkqIzKWPy8mK4x4gW8aVA6VRTYSt7FlA8k49RvG/
	 n6UMGRj3aSQvRJXH6OaxMKIWemYeztjlAr8Q6aifzn+fwPWyX5W65d+cKAApeaga2KVw2
	 /tPt3Dq3fAZ1UOX780aCMkYeKRhhV8gKRG1t0Us25bo6dH+kT3riFSxFrUq1TF+QC6WYp
	 zfBOXcX92hDj+C87ZaR1t1BA6qzp2nnCVyfiBOQa1v9NVFwbTXxv/erGo5T1rJblkWkwU
	 lIXCFo5Aoym7L5WwIlDOd1NHSix6X9AcWTzKz5YRLDYZ5pBJLa6McDuW/yZyyptU5mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cq6d5E4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014A6606A32F;
	Thu, 10 Dec 2026 15:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cq6d5E4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543AC1F0092B;
	Thu, 10 Dec 2026 15:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917988;
	bh=0SnqeDFlNmk/JTMMcm0Vo9oOGHfMn8NoDBjn2Ejo6EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cq6d5E4U432qCapNSaXqcA260gqEaxy1Wb4Hv1G5hW9Rlzcltl4g8mPCC52cv7c/J
	 x2lqTBX9onEd+nUw74wpCoC0/POU2O/zDVHLI+8ej4u46IQo18nZHD7b5Oq0BrpgDy
	 e4C1rIENAaAIgBEYavhSVE46SI+cSZnL/Csn4pU0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 424/443] watchdog: sp805: re-enable the clock in the restart handler
Date: Thu, 10 Dec 2026 14:40:27 +0100
Message-ID: <20261210134031.344009812@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Yang <mmyangfl@gmail.com>

commit 53047bfedfb81a190c90c9b6b1713e770adc03cf upstream.

wdt_restart() fail to reboot the system if the watchdog counter clock
was previously disabled: If userspace cleanly stops the watchdog, the
core calls wdt_disable() which disables wdt->clk. No reset comes.

Re-enable the clock in it as in npcm_wdt. The watchdog .restart()
callback runs in atomic context: get the clock with
devm_clk_get_optional_prepared() at probe time and keep it prepared for
the lifetime of the driver, so the restart handler only needs
clk_enable(), which is safe in atomic context.

Link: https://lore.kernel.org/r/20260911031916.A8E051F000FF@smtp.kernel.org
Fixes: 6c5c0d48b686 ("watchdog: sp805: add restart handler")
Cc: stable@vger.kernel.org
Signed-off-by: David Yang <mmyangfl@gmail.com>
Link: https://patch.msgid.link/20261121204528.2435533-1-mmyangfl@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/sp805_wdt.c |   17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

--- a/drivers/watchdog/sp805_wdt.c
+++ b/drivers/watchdog/sp805_wdt.c
@@ -138,6 +138,13 @@ wdt_restart(struct watchdog_device *wdd,
 {
 	struct sp805_wdt *wdt = watchdog_get_drvdata(wdd);
 
+	/*
+	 * For reset, we start the WDT clock and leave it running.
+	 * The clock was prepared at probe time; only clk_enable() is
+	 * safe in this atomic (restart notifier) context.
+	 */
+	clk_enable(wdt->clk);
+
 	writel_relaxed(UNLOCK, wdt->base + WDTLOCK);
 	writel_relaxed(0, wdt->base + WDTCONTROL);
 	writel_relaxed(0, wdt->base + WDTLOAD);
@@ -156,7 +163,7 @@ static int wdt_config(struct watchdog_de
 
 	if (!ping) {
 
-		ret = clk_prepare_enable(wdt->clk);
+		ret = clk_enable(wdt->clk);
 		if (ret) {
 			dev_err(&wdt->adev->dev, "clock enable fail");
 			return ret;
@@ -208,7 +215,7 @@ static int wdt_disable(struct watchdog_d
 	readl_relaxed(wdt->base + WDTLOCK);
 	spin_unlock(&wdt->lock);
 
-	clk_disable_unprepare(wdt->clk);
+	clk_disable(wdt->clk);
 
 	return 0;
 }
@@ -252,7 +259,11 @@ sp805_wdt_probe(struct amba_device *adev
 	 */
 	device_property_read_u64(&adev->dev, "clock-frequency", &rate);
 
-	wdt->clk = devm_clk_get_optional(&adev->dev, NULL);
+	/*
+	 * Keep the clock prepared for the lifetime of the driver:
+	 * wdt_restart() runs in atomic context and may only call clk_enable().
+	 */
+	wdt->clk = devm_clk_get_optional_prepared(&adev->dev, NULL);
 	if (IS_ERR(wdt->clk))
 		return dev_err_probe(&adev->dev, PTR_ERR(wdt->clk), "Clock not found\n");
 


