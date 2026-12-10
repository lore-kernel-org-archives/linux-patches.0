Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915367;
	b=pGU3+7UUskSyiiqLdJ3mMIoKcXyVI2J8cf8sktpw2sg7iKQHXj5RtiKwIgGteLI5pxal
	 dHSc+3YXe/rO+l7UswemrXPX5euiuBgq17MJ1r5h/eyUwutshGsHsjDU+wVlDLfz1239R
	 flFBOPgdZ7/hZzWieZmUqmW+6eG19XxbXlOxcnsGeE15JSfD+LiLvuU+bljSAFJ6gUcnU
	 91MQXolpmvfwmG5H3kzvHe8fwUSfFR+ZSetLgOwbKsy4Pd9/lXfh/tj252+0i7ZyTOt5h
	 15PBw9xwJKOjQQrk3moLnf4x2qGNhvdW8rR6/LWqzptD5lD+nrphVOepX/pT/A40DZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915367;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0laJyK/fFgphBTP6RVfNy4H0W0AQGk1PTW8DPJFWTPc=;
	b=OucgBZL0yZwq0Ai81Ki2zZUvWCAOaOCipqZqW6Cu4KKoQYu2+GkDic4dHiFMPvWX/2SS
	 GR5hmaeFXncol/tIcsNCwRmBsau3QXDlaqHR8EW8Tzrr3PP1U0IElXr52ZTnjezf/Qul8
	 fTT2lYKh5w44RNcTGVQabaw+TDqFLYyRvlwSIyQnsO1vbv6GcEKEcBYG+JSKIKcWyxzEO
	 dNhDLpiycS1mIqgZ6KxgYgGe/95PbLgInN8kqh3dTriIx2dM8RzVHE767FU8+5Z7DLxPG
	 zUwfNdhoLc9ZSgmMjhHOb5aZpqrd2VOkpkZ32dAwq7QyREv/aCFGgOCjUsZ8dtKlBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Nug5KD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850F3606A31A;
	Thu, 10 Dec 2026 15:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1Nug5KD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB42C1F00936;
	Thu, 10 Dec 2026 15:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915367;
	bh=0laJyK/fFgphBTP6RVfNy4H0W0AQGk1PTW8DPJFWTPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1Nug5KD4uXhn5L84OGDWJX6rZMSv/OsLWgOvq2D+hW1wux5JAB6NKTGyqwT7ThkBE
	 cuhQmyNIFVUAZbGHLGEkP/pxBvVPX321WRtoTFPFtcyAODCiILKDOm5KRoFsSG0n2h
	 7+n6jmGX3E2FMdx5348gA63KAVPobVd7Xk1zVD7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 561/592] watchdog: npcm: Enable clock before checking running state in probe
Date: Thu, 10 Dec 2026 14:40:32 +0100
Message-ID: <20261210134046.377872775@linuxfoundation.org>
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


