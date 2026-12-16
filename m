Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435884;
	b=wQHuDOCVvRHNjVcURq/Ged0juf5c052r3btVGs8VD+uZsiIRkPHMy1xHfm58hoFDpUbs
	 wBsJA+WPsndShujWyTkZ3BGsDfkbYtzrKuo6Cb2iDaXpxuWwDS12vlfJTIp3sKmpDxeEw
	 oQnaeD1MBB20fDtVVyZrrW178Xea7t3+dYwD7d45CxOrZHj/r9dSm0TowQeZORJUEhmSV
	 2Oda4bFnT2IXpr0escfWT6s0htZ6qBXuzd8/zGNcxjjVGCQCorXwE8A7DPZQcvVdNe+gA
	 VvnMVggffzmGgtydxxrjowpKONcQe+QYPBdRg1BQN9zdMQ6Y9abE0+XBBu5epa4Kkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435884;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f1ru2r3GRo6Oqa07TElxGL1WAole5EdtKlGTrQ4gJ0I=;
	b=Y5g3LS2HkIPZfL0NDm4j9NMbz9+SciaqjWmud3V7gJwA9CdqjRnNQu+R4TYTBk+4IVoF
	 dnwTqI1vykqVaCpr3azRr0IElGCPuAgHKvKnrRWMYmquIbUxY9ttYl/CcEj6yyM91EdVM
	 mP4Xx3JurNZkos0CzvBAx2SLwfzjx7F2xzTxy43kssGBujPTukxJf7ljiqzIxjnHmXZAa
	 LkzL72ZwqQHrpIRV9ZZrt6JYqX8PFQJLakDle+LOClOnkkjBBrr+Z6OkTz8KO1dO9gWMy
	 6dAwrARNIS/iSRNrujjESCCm6oe+Yupax86SWY1H3VIhaZyHH00Ccydn95e2fA6XEdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kYJA6TtR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E4B8606A31D;
	Wed, 16 Dec 2026 15:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kYJA6TtR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C079A1F00936;
	Wed, 16 Dec 2026 15:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435884;
	bh=f1ru2r3GRo6Oqa07TElxGL1WAole5EdtKlGTrQ4gJ0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kYJA6TtR67tTNOQ2NY/4cpfBf/CTSmn4OhQDHJ+M4iUl3A0ZcTSrUG9z3NUM1At2s
	 nT5BQ+StcvY0oRAA+EkkFEBJw0vglSMFAi7mXGMBZPB7ZMWCQn/X13P8gaSmP+2zPn
	 E4zg4ZQXhN65EoALNFT7t/4faWw2KbNPEmwmLGoQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Oliver F. Brown" <oliver.brown@oss.nxp.com>,
	Stefan Ghetu <stefan.ghetu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 7.3 0821/1124] phy: freescale: phy-fsl-imx8-mipi-dphy: Fix hs_zero underflow
Date: Wed, 16 Dec 2026 15:49:22 +0100
Message-ID: <20261216145403.394542832@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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


