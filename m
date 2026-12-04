Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380002;
	b=VEaKnHDWwnRsmzWvuYQ191QvJMoDhh826nUGwNfW7V5IzQE8z/8r+gzl8/krqKF3oHxd
	 Dyz22sIt5+NnpAdIZtxO4GSv2wl42SK50JR7SFMf9hAKxaisGtZENfVJKKUzWBw6LEj3G
	 4LqtqZgaj92o8wSSzXUMLGLaBftm3dt/xVKr4UW3F9qUMtT5jJpwkBp5A7sRLLKOGFz6k
	 P1U4t1lDhLL5YFTwsl3OCOVqpkPhF6UIkP1Rsha31n+MKufHnoAvK15nAOjC5F/M8i0Iz
	 6Tc9/bGVsBeA7F/A1cJzG/WUE+qTORU2SJjK1FqJtmXCuwiVB/pLXiMjYDF31gbjfPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=imZgVIylFSvEE7O6BjAD735kkhXqf7OHRGPpaM0ULaw=;
	b=O8dAbNmRPQAdxSjTo8/ep6EpstPBi6Yw4K7PomRU4fKSiEXkKfM5EKZRiwcKFdaZoEKF
	 SysL6JFdKl4vMiFGLQJWy3UQXUCqR48JTDqorO7X3SmC9MYF6VpE6Ijnx0p7DA1Lw22FP
	 hsCmic1qfdRxfEveK0/8FnAnH7vXmcWv/WN6LAv5prN4x29Um2l+Q7ky+bCVJnElj8nqD
	 3bUQhpqe1XOfse4O7q965Y04v97nP0ZXhRSyNBmNE6k9GlDInvTMfwvlpW2MbtSeugTXG
	 BNsmoYfPSHszFh+P0uy6qH6kYcxJJlIyfHvCh57GEq+rzsegMFyi4XLEmisCX/haUxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxA0w0np;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0F8606A322;
	Fri,  4 Dec 2026 10:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DxA0w0np
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C37A1F000CE;
	Fri,  4 Dec 2026 10:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380002;
	bh=imZgVIylFSvEE7O6BjAD735kkhXqf7OHRGPpaM0ULaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DxA0w0npOzHS7lUzlwvnS+uze/MPP3Ynfk+jpiexu4H72tW2wk9W3ElPzoVgfrFfr
	 wr/pani9DI3vPJsPNCU+aRovGmjYX/+65v92+oNuY3LiJ0vJ3fEb5eE0mxPrR1ruVV
	 Wnx2cfe5cAQqypl79pXdekZRuSLgseNem+cm3x5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 084/742] phy: rockchip: naneng-combphy: Fix overwritten PLL SSC control bit
Date: Fri,  4 Dec 2026 18:59:08 +0900
Message-ID: <20261204100637.340776829@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Shawn Lin <shawn.lin@rock-chips.com>

[ Upstream commit 96246dc6c16a5e5a6b4b9fde8f4ab9cdeb201088 ]

rk_combphy_common_cfg_ssc() first sets RK3568_PHYREG33_PLL_SSC_CTRL on the
RK3588 and RK3576 SoCs, then, for PCIe at 24MHz, programs the PLL KVCO
adjust field. The latter used a plain writel() of the FIELD_PREP() value,
which cleared all the other bits of RK3568_PHYREG33, including the
PLL_SSC_CTRL bit that had just been set a few lines above.

Use rockchip_combphy_updatel() so that only the KVCO field is updated and
the SSC control bit is preserved, as the comment and the pre-consolidation
code intended.

Fixes: 0b31f297557f ("phy: rockchip: naneng-combphy: Consolidate SSC configuration")
Signed-off-by: Shawn Lin <shawn.lin@rock-chips.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Link: https://patch.msgid.link/1792036787-37927-1-git-send-email-shawn.lin@rock-chips.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/rockchip/phy-rockchip-naneng-combphy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
index 3102a99128f62..b6cc010327831 100644
--- a/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-naneng-combphy.c
@@ -526,7 +526,8 @@ static void rk_combphy_common_cfg_ssc(struct rockchip_combphy_priv *priv, unsign
 
 		val = FIELD_PREP(RK3568_PHYREG33_PLL_KVCO_MASK,
 				 RK3576_PHYREG33_PLL_KVCO_VALUE);
-		writel(val, priv->mmio + RK3568_PHYREG33);
+		rockchip_combphy_updatel(priv, RK3568_PHYREG33_PLL_KVCO_MASK,
+					 val, RK3568_PHYREG33);
 	}
 }
 
-- 
2.53.0



