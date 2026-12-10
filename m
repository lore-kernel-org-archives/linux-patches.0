Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912421;
	b=u7ZcbX3bpOVH5L1nuokIYmZuJx7srpkcBo/21RdDlewPeB5t6qDDxBJzcu0aRbJV+aoD
	 wxgAoQtGuUeQC+n5jBF8dKMhkC2dBObdcJ2fqZI3VVbkKFGQh1yMGaQG361V5Z6ySZiW2
	 SAYcXhYvxxSpcvaF/ZYCkXrFvsEXluNVtTo+iuAbSHosVdHJTNmJEsJaV9g+UX7h1cKVx
	 7+eNBhGPurdalL5BFbcS+5/aOTKfXRbm05LSMNxkCMZQUlybWK0Pbyeusf8vZjkrkgl98
	 yU3e3UiyXsbKO3as9eJE+zkrFJMuLRAT/vMgxE2gpFErAzvvsePhdqqVLHtuYfa+baA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OeAyNDsUDtxnXbcL3dOBJnFInFuy8Oae1riXD8j7QCk=;
	b=xVXkqLmXjhbJGlO4HWNA+0SdqmGslVl7bX6TX+W6y2uVeAlwuUxX/eNGxiwcREKMta96
	 2i35PpcF7VkdU+O8IFN05ffDeijU2L/GxB2bqm65+nnZ1lqsVDeyQb+UQgiNDuiNO6y/w
	 6PjoSCSDfLi0jS225lZsMPJWHYiQTnz8uW1A8oS3lhL9Lq7Vk2b7ossteUcvGyDn1Y4wJ
	 Ptp8LQ/IdaVJLQ7KvN8PKo+jhNyJKQkTIGb/Ra46waEs3aDNeOSL9wcwhjjKPMOn5RFB8
	 TXOpxTCJbPmgWgUGJs1MFnBrpnXPzjBw5Nni19gDg+mwRcVLFXMia6kW9kNRfj6o8qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=084eFheE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BCA606A325;
	Thu, 10 Dec 2026 14:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=084eFheE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9F11F00A06;
	Thu, 10 Dec 2026 14:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912421;
	bh=OeAyNDsUDtxnXbcL3dOBJnFInFuy8Oae1riXD8j7QCk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=084eFheEc8pJH6RdahK/YA5DLZYdO6iPA+yZ9GnmTWHcQv2+z59i3FA8ZwRp7e9jQ
	 A6IuHIf0GhZTOXYeJLFcNkEbMVRcFUpKemX7ox4ZYJ3qetfqPgnIaQAf5pRjO6SbHU
	 HDsbmMt9aVRtrXiJq0psT13A3YiFMadCUmhvDg7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 306/588] net: stmmac: Advertise TX checksum offload only when supported
Date: Thu, 10 Dec 2026 14:36:18 +0100
Message-ID: <20261210134039.898692634@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 8f24a1072f654..cc57f3618681f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7686,8 +7686,9 @@ int stmmac_dvr_probe(struct device *device,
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



