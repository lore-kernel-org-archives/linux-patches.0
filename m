Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388802;
	b=iF0w3lQhTChIo5n6Yuy3ArxU9SZpSqGSnuinY2JvgC6RfAbGAnYUy6ES49DB3Ty+hvyt
	 zUCrlEy23SINClom4GbfN7QCn7nUsEXpGYSzW99721ZbsxcKpXRH4QB5AOEjlCg1XfiVC
	 lhDBPjYfYtCV5USqjCDdRvtq5OOCDYpWWMKfAtRRdiiCaGjLi/rgw0fBXHvZPl8niCVZB
	 EC//feLvsx4arV6khSSVVIPRGnopT0uFImzmPDkBN4BlIcZmfNusZx6QpezIj2NHtTP19
	 0lQXZ7xoHd6yyKuh8px+RDPip9vLY0mJJWOfv7Iv+jODf8N3J/jRpj21yR8BSvtFAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=54ozolBUaTc1TKr/U9cxqybTe+8MdgzfJXFg8hsSqOs=;
	b=A9YPryoUzsNzZZBn0R4tEpp3CRkHntQcNiYGQ+frHUB1V9FOeYtn4E9JitNxYpm47vCK
	 CMRd9QTS7YMexhJN7Cc7noOYShKCTjAaTDVudcMXI0ZeWdd/JgsXGzs5xV3CGPx4a+TLt
	 Idbm4pLmACie91azdLmmRkyOdB0qbdNwWPULJNk16rRoDtt0X0mY6sTq9sL/m2vJfC0vO
	 H3Mb5/CfpmfhKPHZNpQiwCKBzbEle3T49pVSuaBe1624eZHLWnBj33n5DzjujsBPFzTTX
	 yz9E5+APE9keUeT0SWraKOe/tLn17CeXH8ksWli+CPD7Hcw3s0K8IYW0aupI1O40PjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kSOMzTm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457FD606A334;
	Fri,  4 Dec 2026 12:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kSOMzTm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADD61F00931;
	Fri,  4 Dec 2026 12:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388802;
	bh=54ozolBUaTc1TKr/U9cxqybTe+8MdgzfJXFg8hsSqOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kSOMzTm/4+xxgim1GhF+TpHIbx1Z7WDhd2LaAFLQvNAzO7P3EKeZUNaaaROPtVhx9
	 rojXSb/3IZU7ZMk0A3h8OagcF9cKpGT8xT6JBi1/SKgcpU1Z94mo9uLntwUU6trm0Z
	 PRJQceNDn38EAurn4oJfv3l/KoeGXSf0QoAoopk0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Ni <nichen@iscas.ac.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0717/1059] watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
Date: Fri,  4 Dec 2026 19:04:08 +0900
Message-ID: <20261204100702.545685575@linuxfoundation.org>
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

From: Chen Ni <nichen@iscas.ac.cn>

[ Upstream commit ad3746700ae238a96a9a4244d02a2e8eb00f157e ]

clk_prepare_enable() and clk_disable_unprepare() already checked
NULL clock parameter.Remove unneeded NULL check for clk here.

Signed-off-by: Chen Ni <nichen@iscas.ac.cn>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
Link: https://lore.kernel.org/r/20250313084420.2481763-1-nichen@iscas.ac.cn
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Wim Van Sebroeck <wim@linux-watchdog.org>
Stable-dep-of: 57c7cbe21acc ("watchdog: npcm: fix clock prepare leak when setting timeout on a running watchdog")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/watchdog/npcm_wdt.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/watchdog/npcm_wdt.c b/drivers/watchdog/npcm_wdt.c
index a5dd1c2301374..e62ea054bc618 100644
--- a/drivers/watchdog/npcm_wdt.c
+++ b/drivers/watchdog/npcm_wdt.c
@@ -68,8 +68,7 @@ static int npcm_wdt_start(struct watchdog_device *wdd)
 	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
 	u32 val;
 
-	if (wdt->clk)
-		clk_prepare_enable(wdt->clk);
+	clk_prepare_enable(wdt->clk);
 
 	if (wdd->timeout < 2)
 		val = 0x800;
@@ -105,8 +104,7 @@ static int npcm_wdt_stop(struct watchdog_device *wdd)
 
 	writel(0, wdt->reg);
 
-	if (wdt->clk)
-		clk_disable_unprepare(wdt->clk);
+	clk_disable_unprepare(wdt->clk);
 
 	return 0;
 }
@@ -156,8 +154,7 @@ static int npcm_wdt_restart(struct watchdog_device *wdd,
 	struct npcm_wdt *wdt = to_npcm_wdt(wdd);
 
 	/* For reset, we start the WDT clock and leave it running. */
-	if (wdt->clk)
-		clk_prepare_enable(wdt->clk);
+	clk_prepare_enable(wdt->clk);
 
 	writel(NPCM_WTR | NPCM_WTRE | NPCM_WTE, wdt->reg);
 	udelay(1000);
-- 
2.53.0



