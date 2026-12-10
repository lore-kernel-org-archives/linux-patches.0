Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915266;
	b=AZEqvdizkgkeS1rHp0mdhCB2+Ta/65GmWmzMzP3baWkra15rW0s5yReZjocwsAlNvfDk
	 +JmJg6dUMt9rHpXrIKhU5pSdR2+E2AfU0KiVhGLkzXJFfsUYJjVgkOZlNW1F19AxK5ntG
	 WNqwcRNCTZ96VRcrwfcZrqjg8I6FKlSEO5TI9O+OEzN6iHOJTR9QL++uYTQ0sVlEwpCeU
	 N2bgFGpV4jdxxbMKtBslIk1TdF5erGeexlU5gY6qh2KD+k1KTbAD8voxhYQhK5Xa5dFmc
	 3sOvjkVNn8+CyXvPnL0KTeZB7EgyCiEpH3CLm3xe5WeiJfHGqCUmDI+XoDeY8XYINFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915266;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/RkwiguwyGE9lZUxou9KwIo/pDIBaoQ4Zb5hqnByzjQ=;
	b=09mbkpIINYtytkkR5AlMwUVUsD3AxsRqgvKXTvrH4aVl68rWZ4rQhqPbMFovjOI0/omA
	 dIzM1OEeN7zHqjk/VdSnRA3/oOq8SkyxRh24E5aprvEHpJWDODu31O17pVy8Bz3MlueDP
	 8xz4QOtxEz/rYxWXtyM0ZWztrIQSH5tAMLa2oQXVgVAb9y2HnxghSOmV14vCpyxjA4hMQ
	 cVnj8n8te720Uj7dnrWAEFJviWxwXCBzKOHsX1a2R2BTfE5T+YTwHPM4keikfuaCvTMfZ
	 zclVRkDk79cim09zaoXbjRU43iu9wyme1AfnW7mUlDIOH7iSB3vlbowJnJWJBjywLhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKnabP1c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1447606A31A;
	Thu, 10 Dec 2026 15:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKnabP1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB70F1F0092B;
	Thu, 10 Dec 2026 15:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915266;
	bh=/RkwiguwyGE9lZUxou9KwIo/pDIBaoQ4Zb5hqnByzjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKnabP1cDvqzRc/OG2BouPcoozF6KtqoL2O5vvDu/Za1AUvypE9KtPFo8gCKn5zC5
	 DFsW6D0jRalfS5Ki0E2xKqE1xSLmIQtmvhRSoYWEyN22PUwXM+hnGrjmJ76nw+EC+1
	 LLmoBVye7vwImR8eMkKeUYLT8GbHp2XAp5iEJwBI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Yang <mmyangfl@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 563/592] watchdog: sp805: re-enable the clock in the restart handler
Date: Thu, 10 Dec 2026 14:40:34 +0100
Message-ID: <20261210134046.425416229@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -139,6 +139,13 @@ wdt_restart(struct watchdog_device *wdd,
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
@@ -157,7 +164,7 @@ static int wdt_config(struct watchdog_de
 
 	if (!ping) {
 
-		ret = clk_prepare_enable(wdt->clk);
+		ret = clk_enable(wdt->clk);
 		if (ret) {
 			dev_err(&wdt->adev->dev, "clock enable fail");
 			return ret;
@@ -209,7 +216,7 @@ static int wdt_disable(struct watchdog_d
 	readl_relaxed(wdt->base + WDTLOCK);
 	spin_unlock(&wdt->lock);
 
-	clk_disable_unprepare(wdt->clk);
+	clk_disable(wdt->clk);
 
 	return 0;
 }
@@ -254,7 +261,11 @@ sp805_wdt_probe(struct amba_device *adev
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
 


