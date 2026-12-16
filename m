Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439412;
	b=hvpN7kB/oYmbp4SQLADd6AuGnCx+rvHNJLE5mYGzfNG06r0o49ftIYWjC/ChiwBPvGfD
	 yGdAQGcqDIP0e1TjWJSLDgchbMGOLsVHUJX53QoBDgQKQxwSebTNTxcBf46jIXaeG0FSl
	 +MPt5wgFjYXrYCqArNF72+5dlZHg96RELsErx/ln/f52zZ/HfKllmJ4Y32pzV+lWvTyfU
	 M5lG5GRE+ZBkA+OVXyJymQQlji+0cffvt0WvbPg5VfEYgbPcwzEKLoHUrb0x3AeUpzRQn
	 2Nagj8ii1UBYKtBI9Sc96h+DnUX3gIAtxFQsFwHZa0BJGibzX8ahOSOPne0P6MPAWjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LYR3gH7E6jHCsdEO+5zckW7J1lLRYr8swrIucy/G4xA=;
	b=uBgrjvidDS6+5uIN3YZ4T1vlxNEZuGQgom5Xz6KtxZQGNo4iKTrfC8qKY2SYmyzRbE3x
	 /OHFSD8DSrprdfTd4fOrEQOwsaIY88RoF3a89Y+1Ip8g/F9o/Zy70C4BXgVVTPkQVwJ/8
	 OHZtSZNbroOoNTGKnrYRf5tGieevMY+slfcqpJ5aS1ZCaFjeTdsMPB3mcflnm8TvHToOX
	 6AhchSli7TeNuoNnGH45h8g5eFuhCQOsrSnjqa8xnENlpOl7eVY+N5zhV6laW9AtLxlEP
	 fhZ9RR2+0rFmTZfiqWJAJd/Fv6d4WO15ODWm5KtflYPcRedIHMV06gJo8trk7lz73PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnWv2oh4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515C3606A31D;
	Wed, 16 Dec 2026 16:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnWv2oh4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4FE31F00936;
	Wed, 16 Dec 2026 16:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439412;
	bh=LYR3gH7E6jHCsdEO+5zckW7J1lLRYr8swrIucy/G4xA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnWv2oh4qWhZuj4ynH5WcfjfhfmMTECAeF9LHiVdGSJjZyqgtDVsvT/BlTuqNaxaS
	 joW/u/3ydzN9gCFSqZIFs7o9anWCDXQLPHfOpyi7C3tvurtFRbQ3Rq8JkGzBm2ugzV
	 N4PmnSHPbdWN3SwDakJEg+IpoVu+Nx47ihrRp2ps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Oliver F. Brown" <oliver.brown@oss.nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.18 689/986] phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow
Date: Wed, 16 Dec 2026 15:49:08 +0100
Message-ID: <20261216145345.424962387@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


