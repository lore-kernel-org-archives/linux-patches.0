Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379443;
	b=5MhF4qNAddeO/hritOUz3zWdIAgGLyt0bCMJSh9MA1KEuonmCNtTQCflc6B+MgeptG7q
	 cDqLsXWaviFDYDGkJnux/SooCRjTamEjTjO9+OWuGHq6llLcz1EzabsaJr37f13PB9QxE
	 aZBj6a7nzcaUrwJnf6VcWS0w83S3/Sh9eFnJzLyt/uxEJyhi22bJaAHmFsX/T8K+XNBjv
	 dxrTdEZWIlks1tmR71GXCzr/Ql7nBiapMtlr+RjZb8nEWaCba/XZslwVIwvp/60yV0wxA
	 Ol8OA+sO4EeoXAFlCLrecIfhcs1fJ291JhqdEH1rCkxXvKi7/+k5jUIAjoDiDoqQ/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/i9GGvCzK/cS5fST1DEI2h/AXF9ab4SN3Ja8GJtGEF4=;
	b=hMzW3UXsxnUGQfKhaRcC+RuDYgux6sCbL8Sidd5+nqqAbk4NDSwQg3II5sudClFaVSIe
	 Qix41w3ESqDZdClAvjjYTYF7VdDh45yWsBsgJLquMvOpzZcF7q+kzNHmnYEHeVaJQXAfm
	 bn/09s8WyL1RkwwZxttNMcN7u3kgjir+N9VVa1DjYxgeYnBe1EKZ2Xw7Vlv8K5HYwLDvM
	 162YCM8f/8yQh+o4HXtbPHj1/iudJU+ZrpqwTGm4rW22Md2uwykUUT3iyVsHSC0tHcPuL
	 Ll0qvh/4uM+6YB90IHQ8txVJExYvfvXXH0XGhPedc1P2E1oj9MEe689LT44d9JgiCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WWEdDx5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAD3606A322;
	Fri,  4 Dec 2026 10:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WWEdDx5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85FA1F000CE;
	Fri,  4 Dec 2026 10:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379443;
	bh=/i9GGvCzK/cS5fST1DEI2h/AXF9ab4SN3Ja8GJtGEF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WWEdDx5oL2LSjZ4EBro1nT4OnBF9CGKWRGw9JsMv4KgUn8kkLPk0A/lu0XG6CK9SP
	 uhvVgdlWYsR6bvzvQ3g0KkoC6f8PJM1tvsonpaUH0oNwol1SpJu+XYRB72iW5Nmnjt
	 kMNf48PUQfxjRiepiavpirRtcaxjoxqYaU2yiOOY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chen Ni <nichen@iscas.ac.cn>,
	Guenter Roeck <linux@roeck-us.net>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 031/555] watchdog: npcm: Remove unnecessary NULL check before clk_prepare_enable/clk_disable_unprepare
Date: Fri,  4 Dec 2026 19:01:14 +0900
Message-ID: <20261204100606.317334449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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



