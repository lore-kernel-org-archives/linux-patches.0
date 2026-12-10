Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914596;
	b=5H9CT4L+V1dZFHCowqbH4O/Zkb0E07a5TH7AYW77sCaGhNc+YHXNTWt1qC7ROZ0R9MGc
	 U/x2pT1f88EXyABVY480Kq0638p1SQzxsaK0J0XASOPr/wci2v/58yo1Yc4jf57rPXpsi
	 Ju93gFUlYMjkQ/+gj1v/ktRuI8PnhCLhbcAPRnr/QlpRK71pmu6nUUKqUcJU6DChWvTAU
	 oDKL7cqpY2S2JjuJa3qorii9uXo8jeyfozgShYVgNK3+wQgv5TqeuhfUGmDiaMR38Mc/g
	 8v5a+Au4S70R7wu/7F9UsR+L35wLiUc+Yh/wyOysBcowVLtQDZ89nvaUGh2by4JFKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pC+9sOZLorTq3Jqo4Fj1JhH7tOVD0AOkHfbWLXeQcAQ=;
	b=SuNKI7zxLiXXQ9o4ubX4KL8ggYmG/CDZQi5A6kQYmoXmDhb8MmviM+72AZWqD1RWzakP
	 VgKbGvqOTHlY9dfR1WKKZSZ/qq1x7E+ggE523m/Axc71ajdRu1wT9ADjJZxmX4dBGM88H
	 AEsErq5hfy5A54Disdm3/AuPs3+p+A9aOBD7mRXFzeUVa0IKSbO3b/MlzExKC7PSJWHbs
	 aUXnMso6fTFlK7Z4SY6xnnTOhqtrNkwj0Ii1+kQDqDHKRvfknRh0hwfLV0eY6UhmPEFHq
	 5vUA769iZ4ENABXok1yP3FdQ26m6lwwMpdBz3OvxEzr2sZspQJQDiavBMuhIpldeUpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qc0WGI08;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9349B606A31A;
	Thu, 10 Dec 2026 14:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qc0WGI08
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD03C1F00A14;
	Thu, 10 Dec 2026 14:56:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914596;
	bh=pC+9sOZLorTq3Jqo4Fj1JhH7tOVD0AOkHfbWLXeQcAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qc0WGI08oM5HOnOjvxQ3oo7ww3sHu4zEfq8Z7jcSdzrtJ3fOUN+GiYB2iAZKYqEeX
	 nxvf9cdt5Vru9wN/T5jQnCxFibghAS4T+XVBy4EUTIcW7h62N7EB5uBln/0m6ZWUQS
	 s074wyiMYAJ/jgPbrbh/OCkfpnDVw+Oi77tt7fn4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 307/592] net: stmmac: Advertise TX checksum offload only when supported
Date: Thu, 10 Dec 2026 14:36:18 +0100
Message-ID: <20261210134040.209478222@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index c3274f755e8e5..71a0ee249d176 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -7731,8 +7731,9 @@ int stmmac_dvr_probe(struct device *device,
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



