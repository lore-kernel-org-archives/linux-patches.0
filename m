Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388804;
	b=o+brTFGl3UKVFeC2F6mHl5r2dfJerMR2DUxXAPUo3Xv3in0EHLw70c6ELp25QhUtSix6
	 Fqsy+Ifa0imyS9+yz9QxaN/5o4SG/2iws4ifsnjl+iOc6SEAICWMVckD3kCZz+FfCRQ6T
	 1KwK+AHDdicaYllXvagB3d2NPKYpsHJAWque9WJyy3BdTEQcHC3hacJvNyQR2hLnw619r
	 9X/U0Ksv/kbpkoUF7R9U+JTLffeQ8s87pBUy7h0k5E/OpUfyS0Umwx83ksDMcxCNxfNup
	 sCg/kvzH7N11oxb07uso65rR/IGC1OcwmlvaKiKB9VzlIcBI4j2Gd4ZjkHHAlBs141g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WofJGkCH4syy4Y8zs8xhHNHhUyLm30BFrw1Gc+LdSUI=;
	b=0YNaC9cNnmhbPc+Htv+7KoGhzSes8LEMJNXGmjcXcbncp+mejJmSMG/CfD02bUdqRxNu
	 yvBfLCRPaZon2k+5/QD0gWk6iH1vc7ssxHt61MHY18ELLAxhEfGnFssdrTtVqFl+3WX7j
	 ZbiUw4krKKvSj7tihkqcZo17PfIpZ3gFMzMxFKF+xkU7cldLTR0vQmK/XyXWaEgIMcZLP
	 kDb2ZUc58j7YB9k5Z05zXH1tVN3B3UrHMQgpXE3WKKY/2irUcD1vgAzSuy5AlaVupbY/b
	 GjiU75+c0QmV2XSmlDSV4iKoPSxXih5cVHq1BR8guTYo/VuH4QsfpGWEN/W+ogNc6EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQltF+ba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93109606A339;
	Fri,  4 Dec 2026 12:53:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vQltF+ba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097AA1F00A05;
	Fri,  4 Dec 2026 12:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388804;
	bh=WofJGkCH4syy4Y8zs8xhHNHhUyLm30BFrw1Gc+LdSUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vQltF+baRCKEOVwmCMjf11Ukqaj0Us5NOmO0qhk1G7mXijnoLGyuKvY3ieHGFQ8jB
	 0+ywsC59RTwAeyB+IZxjNbBrG3t0ojTlJbmMNbWj4nAd4m8E9TNhqQQMZiWaiMYjSe
	 66G9hOvCjAV666OReLxkazub3aGyfUkseoQYLF3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0718/1059] watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog
Date: Fri,  4 Dec 2026 19:04:09 +0900
Message-ID: <20261204100702.571617508@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

[ Upstream commit 57c7cbe21acc77291ec0fbdd4bd72aa259cf4986 ]

npcm_wdt_start() unconditionally prepares and enables the watchdog
clock, and npcm_wdt_stop() is the only place that disables it.
npcm_wdt_set_timeout() calls npcm_wdt_start() again whenever the
watchdog is already active, so every WDIOC_SETTIMEOUT ioctl issued
while the watchdog is running takes one extra clock prepare/enable
reference that is never dropped.

Split the register programming out of npcm_wdt_start() into a
__npcm_wdt_start() helper that assumes the clock is already running,
and call the helper from npcm_wdt_set_timeout() instead; only the
watchdog .start callback (and the restart path, which intentionally
keeps the clock) now acquires the clock.

Fixes: af084fdccfaf ("watchdog: npcm: Enable clock if provided")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261109071004.1506-1-zhaofeng2@cmss.chinamobile.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/npcm_wdt.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/watchdog/npcm_wdt.c b/drivers/watchdog/npcm_wdt.c
index e62ea054bc618..aff1ea1e6b62d 100644
--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -63,13 +63,11 @@ static int npcm_wdt_ping(struct watchdog_device *wdd)
 	return 0;
 }
 
-static int npcm_wdt_start(struct watchdog_device *wdd)
+static void __npcm_wdt_start(struct watchdog_device *wdd)
 {
 	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
 	u32 val;
 
-	clk_prepare_enable(wdt->clk);
-
 	if (wdd->timeout < 2)
 		val = 0x800;
 	else if (wdd->timeout < 3)
@@ -94,6 +92,15 @@ static int npcm_wdt_start(struct watchdog_device *wdd)
 	val |= NPCM_WTRE | NPCM_WTE | NPCM_WTR | NPCM_WTIE;
 
 	writel(val, wdt->reg);
+}
+
+static int npcm_wdt_start(struct watchdog_device *wdd)
+{
+	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
+
+	clk_prepare_enable(wdt->clk);
+
+	__npcm_wdt_start(wdd);
 
 	return 0;
 }
@@ -134,7 +141,7 @@ static int npcm_wdt_set_timeout(struct watchdog_device *wdd,
 		wdd->timeout = 2750;
 
 	if (watchdog_active(wdd))
-		npcm_wdt_start(wdd);
+		__npcm_wdt_start(wdd);
 
 	return 0;
 }
-- 
2.53.0



