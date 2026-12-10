Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916029;
	b=Vxrb72S1HMR4LLwrLEEej+YVQhBHjwz1GRZYLGaV5oSWFcc/m+asEc32VylRybmDobz4
	 Mt2+sU2Cp0J+G4AN2anzY8WeXl/hjsAVT00V0l3J1eKWGQbvqi2Nezy7ZIYinmyqN/JTE
	 lLYKRIQBY2r/sUpC4ch3gacSBKYOtwCfzihwIsWBjwBiF5iyDvWHtQDy6Foflul/jZZ2r
	 vwlF2J4aOsiC/nlaHEkST6Rd3xHwAs0t39L/+NKDwogNiU5c/2lD3mflmTq1EJtnyR5iV
	 SByCQyNuKBqXSptu2d1EMK+DsIZkSHnqO1i7RuAHVqsi30iQtHs9kirCe4tBsTQ4T6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SusCd2WOK5HYdtwgQLQPYEDPIeCD5P1HRkmY6Bu67JI=;
	b=FWIV57sbQVrJ3WLOrur/tWlFsg/k9FVqRAWZrYw+eplEo14j5xWzMgRCQC8UBs98K750
	 v/w3NDd08JsiQ/7yqY+iyuDGG4MvLP2lp/5T+ol8rY8l1GavFr7zCmJKK9NUIAK3ePWmy
	 0aGljsEpYUCAeLJGI9Of0kDUAe5NnAhSNDYJ5estoNhlB4qe29Fx97cuLSePPx7LEDsq4
	 SNrQu9fGDm+4ww9zpwrHg4urV3ZGxMM2nsqOp5ua0wuibOPtKXEWnB1Ql/8DMDVdp8vjn
	 MEbzJt+Geank8btUXYSnfUonfkeUQzUnW664cqw/kHrpWZTiwnF0ZtghJSycLAM4miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="i6fnUQx/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB9C606A31A;
	Thu, 10 Dec 2026 15:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i6fnUQx/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B6A1F0092B;
	Thu, 10 Dec 2026 15:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916029;
	bh=SusCd2WOK5HYdtwgQLQPYEDPIeCD5P1HRkmY6Bu67JI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6fnUQx/p7aC83Ta6ewX8XZAnmayGehJ/k3vManlqzUO8qp+wuR13kygSKKhouiyq
	 A3wjfp0EWErzZuW07ZjGVDMjojhaL278rpx9mFNyajdDDKFox5urQwPFJATNJYH0WK
	 fJg6yAFSLOjtmj3onZyE0FfEP06uSxTTt2Woy834=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 237/502] net: stmmac: Advertise TX checksum offload only when supported
Date: Thu, 10 Dec 2026 14:36:25 +0100
Message-ID: <20261210134029.498934279@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

[ Upstream commit 1c7d0674647435c06a72da9a331e02103063d8a4 ]

stmmac unconditionally adds IPv4 and IPv6 TX checksum offload to
hw_features and copies the resulting features to vlan_features. When
tx_coe is false, for example in threshold DMA mode on hardware with a
capability register, stmmac_fix_features() removes the flags from the
active features at registration, but vlan_features retains them.

DSA user ports inherit vlan_features and can therefore advertise TX
checksum offload even though the conduit cannot perform it.

Only add NETIF_F_IP_CSUM and NETIF_F_IPV6_CSUM to hw_features when
tx_coe is enabled. This prevents the unsupported features from being
propagated to DSA user ports and reports them as fixed off on the
conduit.

The issue was discovered while using stmmac as the DSA CPU port on
RZ/T2H and RZ/N2H EVKs. The fix was tested with ethtool on the switch
ports of both EVKs.

Fixes: 6b2c6e4a938f ("net: stmmac: propagate feature flags to vlan")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261124132802.2003605-1-prabhakar.mahadev-lad.rj@bp.renesas.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index b7e1a4123d7b0..afefd898c935e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7529,8 +7529,9 @@ int stmmac_dvr_probe(struct device *device,
 
 	ndev->xdp_metadata_ops = &stmmac_xdp_metadata_ops;
 
-	ndev->hw_features = NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM |
-			    NETIF_F_RXCSUM;
+	ndev->hw_features = NETIF_F_SG | NETIF_F_RXCSUM;
+	if (priv->plat->tx_coe)
+		ndev->hw_features |= NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM;
 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
 			     NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
-- 
2.53.0



