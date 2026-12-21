Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869725;
	b=1v5t/FBFvx1Ar4ojJJI2jyGWQh27Yx2da8QpkF63RebfzQI7ohURctvMyEifUM90K5CK
	 bCwMn7FQjUMrBPhTVeBXdCC6nJdMbABzgC4EBGwfb/r3CgHRZx0lAQ+KMABMmQriJY9Y2
	 QE//FhWblXltviCU73yBnPwkMbXW1UdqFriCnI+7hjnydNgyi0R6+buzgkQWB6ZMLgz2l
	 PNr9302fyd/q+WddzFfA4MvmlWU1oAecxLvIzC2uFFZbFHRIgiGALVFbLFQ9WcQpQ4oa+
	 obJh8Z+k4iFqegrqaBa9EzjYthwaAohYejJun1WFdmgntgjwg6X3R/e2jyalyr8+r2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869725;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6BcfFLvAPHaI2gri+9UXGOrNf+Ln7/dOjeMZG2boAMM=;
	b=vyKqGJWh4Fv+CI2GDZMMTaouWsNOVTph2lr2+8f6tZJgkXll25Sv793t8+0N7ORNTGpz
	 EGCDXh002dsTVyLXkoMHY5zhoQ2QHxRnHe8HzvtuLsVkzvuUBm748vhDONu35va0JH6vx
	 yLkre63SUmh2SXwaLxrtM+QYCbeOAirxThSh55ZXvVSKbNRCtLlQHp38tQFJoxWwDT7ok
	 YVckb2OCWHrxoQt1uKm3m0wX0GoOO85KIO1Pz6jjZNov9zE1+PdqshRWrzWmTDwGvBSDG
	 Uq2/Cp8h0QKrmrFdklVBjm1KYnLVMWS5VMi18cXA9EP8TL+yg7Nw2OGUyLfW+imKE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AjC7Adq6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F167606A339;
	Mon, 21 Dec 2026 16:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AjC7Adq6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F12EC1F000D9;
	Mon, 21 Dec 2026 16:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869725;
	bh=6BcfFLvAPHaI2gri+9UXGOrNf+Ln7/dOjeMZG2boAMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AjC7Adq6fNRX2p87R92rESr3DPFtHGYzptWaadxJ6lLHQR/CDaCQERo+SQyOTsyrL
	 G2cvn0Vq2Y7r/7ZDAKrUeYegtmf+9KQc68qCVxspx3vKIX/8wzmaN4rCMS8OaIOM8d
	 oNSJnL/k852Uw6L0i/RsQoLqrE2Ll22ghYIJ4Occ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiawen Liu <liu1298662399@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 151/336] pmdomain: imx: gpc: Abort power-on on reset clock failure
Date: Mon, 21 Dec 2026 16:51:32 +0100
Message-ID: <20261221155106.851916545@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Jiawen Liu <liu1298662399@gmail.com>

commit 7da45eb5258e22755aa877e35053a64a207a8a2c upstream.

The i.MX6 GPC needs the domain's reset clocks running during power-up
so reset can propagate to its peripherals. On i.MX6SX, the PU domain's
GPU clock can fail to prepare when it uses a PLL3-derived parent and
PLL3 times out waiting for lock on first prepare. The driver still
requests power-up, disables and unprepares the failed clock, and reports
success. The unmatched cleanup can trigger clock framework warnings.

Abort before issuing the GPC request if clk_prepare_enable() fails.
Unwind the previously enabled clocks in reverse order, call
regulator_disable() if the domain supply was enabled, and return the
original error. Have both DT initialization paths release their clock
handles and return the error before initializing or registering the
domain.

The tool traced the error paths,
ran git diff --check and checkpatch, and built the ARM i.MX6 GPC object
with generic PM domains enabled and with PM disabled. Runtime and
hardware reproduction were not performed.

Fixes: 00eb60a8b4f7 ("ARM: imx6: gpc: Add PU power domain for GPU/VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/imx/gpc.c |   28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struc
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struc
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(st
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(st
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct de
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct de
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;


