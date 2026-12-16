Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443815;
	b=bnCKMm8TUFidgvDM7RjeSW1XygfOQUdW7Vx74TgzOtuGehx3AxMwZXsPWYPsM8H93iev
	 1+FC5gEZUAs4nRCzEKV/ogJTRnXKS7cYqOE3fAwknKjE2DcOHqp1BZuIMkBcQl+R0xr14
	 pmosUAkCqNvZ58J8U50Wp6iNomlCzHZ+o5JHrMpQkbZQYkadbp+dsg8rIfBVIb4v8diOu
	 yFNNL6yneORsRg8TI7pwKlEI34htz1yYDRv8wAmDJxqFRvfPwMv4l2xRYNtC3ovcpu6bT
	 R8YAFXooA3I1rb6LzIBuV4J6rSpsFqgkE67qmMgltekWX0TqWjGht3Ot3mM1MCoEFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443815;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MfpYii8dKo+wHdm/HNcPxoX/OX70RNCKImgZTQNkYj8=;
	b=cS4MURj5OL7nDrgw+zG+575ilycC+9O7RF264Kcb/cdWU1LQ4pJ14tKSjx/+rcNye65F
	 d4Iyd9p08aM9Q/169fJqaVSvu628LywP3cB0+ZPYf5EmApGqwL1XNwvYlVbWnejyy9vCn
	 8DBo6ANZRQ9zYoG/m3AWQxMNHBqObePQHrG1OBDSp2Pm0CIPH/3PAGY2XkIHr2+fXpCte
	 afA+i9f+LQhS46FpbDu0IyA1XBedr/mv08toY+5GAIqCPXiXZIBwtQ23/HW5Pl6a+eYZU
	 AMM/YiSccynNg+qZ4LpQuwOoJ8O7gWgxrNc1kj3zH+LjvcPDkpxFSKxih4d0vWgpmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X5q9JUpx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15221606A321;
	Wed, 16 Dec 2026 17:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X5q9JUpx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 616241F00936;
	Wed, 16 Dec 2026 17:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443814;
	bh=MfpYii8dKo+wHdm/HNcPxoX/OX70RNCKImgZTQNkYj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X5q9JUpxvquA7KlkJjwuOHexpTjg9uEXk1b663ZcxvclEsvR0JGI3Gdo1FdSrcaSq
	 7g1J1x2NnfjFITYTOPH7e0r3i6nZ4wZzge8oR0se7eZFyoJ0mwCDis3DI2RpvJiTWF
	 4LEf/0xP1uwff2E05snkEsIWK/oO+gegIMys90x4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Oliver F. Brown" <oliver.brown@oss.nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 6.6 519/631] phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow
Date: Wed, 16 Dec 2026 15:51:35 +0100
Message-ID: <20261216145307.988676836@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


