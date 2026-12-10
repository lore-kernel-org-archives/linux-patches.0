Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917980;
	b=lnu1hrBQpuEUXIB00TEGD7PbKXHPvdq4sdKBVgYHR93AJpKOsiK2HlSKmk0F3dfpa3zm
	 BHmD7xXcQ9/dIXKXd4d18fKLrLI10Ui20g+v3rTnlsli/1eQH7OVNzDtoUuRWqmttoNKj
	 8+2Y5F+j+VoCsfkge3HZLvFJ6BqyzaROHUwopZMJMcd7G5YcTItvD32Rgb7Gps6Bzl7RR
	 fWwZl08sRzGZ274ArIJgLf3RiD+vtKNgWOx8fUHqSX/73WXq5YI1EAwCfqMt5uDYRbR3+
	 f9NnVYCyTDpJoXdHsrq88JatzgSOyJYj6zj5cSlqPadYxUrQRH/X0DfBs17RpUvxA5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fjl7RpAWT26naD0kvZlXq/5ambyVmhTe4E4dPZFwlkw=;
	b=jFgoRdT62VNjXWLQwx59piRY77iW9MOn7roY5KPXWRc+NN7DDuR73VJMnT8s5w/gUYTl
	 ZlYYMGdVPVSziwPzwbAOLRi7BJwGmfqQiQrHMQ+z+WSb6DtBMCMJvQXsa9TXPCK2P5l6z
	 W+Mt+OI0HsucuyExy9rcGNcoaLHUz9XXbgVU279NLWuW49hXZ5iVh/nGs6tT4J8PuAEWU
	 aWaAg6W9MN+x7OAX/9VbVo3/OBIz9kcNiHC0jTMUStQ9c/JFGcrzLHstRHF2KqC4Dz4Nm
	 9dB9cE29bBmCoYNUXDLNm4Ej4LAb3HQvJI8mtSC2x3R/TziB6/S1HbIOIZsg8CWqnGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IvLs6K8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4337606A31A;
	Thu, 10 Dec 2026 15:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IvLs6K8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB55B1F00936;
	Thu, 10 Dec 2026 15:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917980;
	bh=fjl7RpAWT26naD0kvZlXq/5ambyVmhTe4E4dPZFwlkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IvLs6K8JMu0RnlLf2Rd29gmapluChNxgy3kZjlfIjRKipDW5QtAzidn5wGJfnT/eU
	 L0RrU1pfdmL93Lz7Jv7tJaGEZnPhqD8NoAAX1A0mxGTsarHf6Es40LYpSgaUABNgb0
	 ij4GpHYQEt+Js/nqBbK0tMrrolsWWHO6kbQFPOyg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 422/443] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu, 10 Dec 2026 14:40:25 +0100
Message-ID: <20261210134031.292648973@linuxfoundation.org>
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
@@ -236,24 +236,35 @@ static int npcm_wdt_probe(struct platfor
 	/* Ensure timeout is able to be represented by the hardware */
 	npcm_wdt_set_timeout(&wdt->wdd, wdt->wdd.timeout);
 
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


