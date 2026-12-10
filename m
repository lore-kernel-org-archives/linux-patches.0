Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911126;
	b=qwWs635HxS/U94qbEArwooEkyu+2p6Bg3mlGf/A7bBwzJbiWO5RO8Q3f7WxSSS/++Ocp
	 CiqLwHEUB8Qbr/K6xIxG63iw4fe+bGWBxUuldN6jmnIAKFmnVivHe4XvFO8WYVe3q7mRI
	 zWTAuIqJtPoUSlQ9as1kZjETrdiU//2rm2mhsQyhNJ3smLMpwhG/8LvfT3EvkyqliYCWo
	 Y2jM4zhYAXsvIrUr39oUFp4CCPsdchD3PXJdxxNeAt3Y8nTCWdFJkNdO8cCGqSwt6heDY
	 qnNW8NnDGW/LqBRj+MINp1TrCZJNQ4h2EzVmXY48ub0sb6Bmjvq5Ju6tgE3oolsoifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx4DWDSViiKFhCTqVgccZdZoLPVrfwLVcvOLGPVA0Mo=;
	b=jdFAjSNfqIr3ZUSmywWgem8DpmcFFko4PDBiesg9ebe2uGxEUXvl2KuXsZyUIkEG8K/I
	 VlOzq5zXQsa6aKfOw/Ydg/0viHSBF0qFG82YV0rq7bjsD5zZUIiRyPh21hE0RrcHPcpQo
	 DadaqYbtIqA/WoYH5Gfq7v1KnY7DelrglfF7vszUwwhNyhpYcLouubjBb2ojk6+PBo6QK
	 YyUFjW/OXI38Ixulr7JWOXvisqWBMhpM7aIMQ5piu2zF1d0NcaL/jCP5K1hKGqS3zm/IU
	 7Oevn4/l05m6itTVaBn9dln/jLr9kxOh47jvipF57E/uJL8tYwEWuJDB2+Sp1I74YlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QK52DeQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C46606A31D;
	Thu, 10 Dec 2026 13:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QK52DeQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0ED1F0092B;
	Thu, 10 Dec 2026 13:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911126;
	bh=rx4DWDSViiKFhCTqVgccZdZoLPVrfwLVcvOLGPVA0Mo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0QK52DeQDPWPn9i9zIE0mSLJh5JwsIq9zo0z22jWBJBJ3mvvatmnbr2qWIVYG6SaY
	 cTpFMpROEIwBxEqhCZkO78atrtEE/fpltsZIrw4xoh6MInyD8vWEG3ZflYzFvFg6kK
	 Y5z8DcxLtFN0l5Zp8xpjpAfVVKlEKuvrtt8o/zsI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 355/509] net: stmmac: Advertise TX checksum offload only when supported
Date: Thu, 10 Dec 2026 14:38:22 +0100
Message-ID: <20261210134032.755395354@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index a3b651139efd4..36ecc1614bf4e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -8035,8 +8035,9 @@ static int __stmmac_dvr_probe(struct device *device,
 	ndev->xdp_metadata_ops = &stmmac_xdp_metadata_ops;
 	ndev->xsk_tx_metadata_ops = &stmmac_xsk_tx_metadata_ops;
 
-	ndev->hw_features = NETIF_F_SG | NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM |
-			    NETIF_F_RXCSUM;
+	ndev->hw_features = NETIF_F_SG | NETIF_F_RXCSUM;
+	if (priv->plat->tx_coe)
+		ndev->hw_features |= NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM;
 	ndev->xdp_features = NETDEV_XDP_ACT_BASIC | NETDEV_XDP_ACT_REDIRECT |
 			     NETDEV_XDP_ACT_XSK_ZEROCOPY;
 
-- 
2.53.0



