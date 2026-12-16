Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441940;
	b=cXiDscjxDNeMXKhzW8sjgfUKxXnllSO6B5GwePuQBEho7wGkznr9JPSI4dlbFN/ANYEK
	 8MSuzaea/ooFBJ7Ma3rMsh16hxJN8U6mZ6+hWpoWKl+GkpVynoH2bpEW+qSUoykadYV5q
	 mJZdCheAtfUc4fzL2LHPnhyAfSZe5Luu97Cj4rjwjTS9C4fhEg2IA3pqssAyq+lQO9NSx
	 TXMyLR1TUJtYCUZZVEzrxcdhaCsU4kEDo++jGS8P70ttpKGPRJVWMHEeiPE1oMzEBRx95
	 2/F9h357nQFvsbqUbwB6ApvceEfWYn2WZW1EerlaFX1glNNXXZG2e3E1QexKq79borA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gelAXXZIP7STsUk9nTEfN6V8/rpg7JPdNEiJ7wNwXaI=;
	b=IAs0xXSyjtGBiBR5FYWbfaKM7CbPQ0xKJriDmkDYhCKYcHzMOxb2Y8hrPARYUIDhd4U4
	 7BYzoGaIGe8nxj2CojlyjuUC9xCS6hJAlZ5GhTX6BHN4uKarQqPpP+LgiP36T4NGJNVcZ
	 5YsYrUi5+MTHfIpBlVjs2QeeDpBJ4FJjiX+QE4yid+p/3PcwN+J2bUxwk0RDyBIxofnaa
	 kU5euOEHH4PCEvSmGQI5jpxX8JAWim9g2LnMogfVmHwSaZOYw/X6hJt1yh2QLMUpJDvfw
	 n5UWdC9C18FHvL80nnRn5tfHR4k+iFMtJibkEAuvfYOJCnTuErstX0dr1nG9MlKhaNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+9DCwoE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF48D606A320;
	Wed, 16 Dec 2026 17:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+9DCwoE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB701F00936;
	Wed, 16 Dec 2026 17:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441940;
	bh=gelAXXZIP7STsUk9nTEfN6V8/rpg7JPdNEiJ7wNwXaI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o+9DCwoELI093stCT+vb9Ol7B7x8rfqqew/QZxepeRsA/szMYoAMVaNQn0+0OE0EY
	 5D0FrD4YVe773PWUrhEXJLuOFyE5tI/vhtN8+gGkgC8XT+xyMBEsDvfDjDaRoDCuCC
	 OAm2kyzH5wojJEu+acnM6rA2wJO9X4AXVGrgyvc0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Oliver F. Brown" <oliver.brown@oss.nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.12 604/747] phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow
Date: Wed, 16 Dec 2026 15:51:14 +0100
Message-ID: <20261216145321.892569451@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Oliver F. Brown <oliver.brown@oss.nxp.com>

commit 9a0dd2a09484e5ba45eb8e6ab58c0effe18703a3 upstream.

The hs_zero timing is computed as

	n = (144 * (hs_clk_rate / 1000000) - 47500) / 10000;
	cfg->m_prg_hs_zero = n < 1 ? 1 : n;

hs_clk_rate is an unsigned long, so the subtraction is done unsigned and
wraps for any rate below about 330 MHz, where 144 * MHz < 47500. Because
n is a u32, the wrapped value is never seen as negative and the "n < 1"
clamp does not take effect. The garbage value is then truncated into the
8-bit m_prg_hs_zero register field. At the minimum supported rate of
80 MHz this programs 199 on 64-bit and 181 on 32-bit, instead of the
intended minimum of 1.

Make n signed and do the arithmetic in int so the clamp works on both
32-bit and 64-bit. The divided rate is at most 1500, so 144 * 1500 fits
easily in an int.

Fixes: f4c8116e294b ("phy: Add driver for mixel mipi dphy found on NXP's i.MX8 SoCs")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver F. Brown <oliver.brown@oss.nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Link: https://patch.msgid.link/20261110120546.6247-1-stefan.ghetu@nxp.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c
+++ b/drivers/phy/freescale/phy-fsl-imx8-mipi-dphy.c
@@ -191,8 +191,7 @@ static int mixel_dphy_config_from_opts(s
 	unsigned long ref_clk = clk_get_rate(priv->phy_ref_clk);
 	u32 lp_t, numerator, denominator;
 	unsigned long long tmp;
-	u32 n;
-	int i;
+	int n, i;
 
 	if (dphy_opts->hs_clk_rate > DATA_RATE_MAX_SPEED ||
 	    dphy_opts->hs_clk_rate < DATA_RATE_MIN_SPEED)
@@ -276,7 +275,7 @@ static int mixel_dphy_config_from_opts(s
 	cfg->mc_prg_hs_prepare = dphy_opts->clk_prepare > lp_t ? 1 : 0;
 
 	/* hs_zero: formula from NXP BSP */
-	n = (144 * (dphy_opts->hs_clk_rate / 1000000) - 47500) / 10000;
+	n = (144 * (int)(dphy_opts->hs_clk_rate / 1000000) - 47500) / 10000;
 	cfg->m_prg_hs_zero = n < 1 ? 1 : n;
 
 	/* clk_zero: formula from NXP BSP */


