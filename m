Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385916;
	b=mNr5t6tqoMUpTzsRLHrGR2H4vEAE4rLz+QCb83kIqIvnKnFenhoKU9NyCwDZU7CzK8YJ
	 zFuSgHIXp6b9ag400H+/4t7FSgqRg3UunuC099e4dCbLkPJabQX1NHuiyZZoIVlLMs4hw
	 Td2cEGNUpMdX4chzxHlpbqPRHhf0UAlMv6G0jWFIJbI5nzLWSoilB3u0jZNf7jifPRPmj
	 1wqWU41VoJamOXNqiV3qFQxYtWJKzH8310JQ5mdFY137qn1+XODfavVQNeYdMtNp/evi9
	 XbGXobjDf/v9oHQSFygtgw01IvDUytgjVLPXmXvw/9X6zdAJ96HoKa8jP4HeL8JWnfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xbQh+NCRMyYo3S/7rpdjOE/z0Qd5L6az33RljtsC1zs=;
	b=tYOM21SUOPpL09+8qX9NgbszVDyXZ4EpMDsrZfrH7fVoqIjxcQVAhOdG0s8tTIs5RqdG
	 g1+6PQlJ1X8qbBEybqybnlhS6Mp66FslnUSg7Lark0KBf0VTShHllokrAFZQ2pOZzEnUV
	 sIL64rCf5YPaGizVN2X4qBlj8O40JnCcdngVD/MxF8KDyh7iBcFGyJm/4Ckevjp5gdOeq
	 jypS4R2+ALOv4zEvg60wxfqpGGCcUL7FMn2kuHFEvWyZlr0+/xnvuOnHkWpRS1rF1k3ua
	 Uf+FCdphjMgfwwKfoq31K3nEEROaGXVenDtLV6/LimDSMCGJsQJmog9abAWgowIfaaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="u+sl4aO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92CE606A322;
	Fri,  4 Dec 2026 12:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+sl4aO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09501F00897;
	Fri,  4 Dec 2026 12:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385916;
	bh=xbQh+NCRMyYo3S/7rpdjOE/z0Qd5L6az33RljtsC1zs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u+sl4aO/Sc5e3pWzvoQ9HOuHq27Kta4F7MkFiFfuQaxHCkSt0kwlmWfMtlCY1hqBQ
	 6Sm/5T7n9CRkOEJjucDrZDGCVfpx9jw2w8ZLA98TwB6Q8yraUfDHLoMNvRpkAiHr8l
	 KemkNV40CjeZd+VK5gNqHNQ5nLtiIO4HNigA2q2U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Ni <nichen@iscas.ac.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0746/1167] watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
Date: Fri,  4 Dec 2026 19:02:53 +0900
Message-ID: <20261204100721.499931570@linuxfoundation.org>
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



