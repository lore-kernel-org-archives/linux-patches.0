Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917256;
	b=n4KzAc2dFbKm0EiPSgJ6xIq8i0JBQ0phdoLQsmDNgSTuSdnfqdy2/J7yjqeEtiTRBLdL
	 LFau6Foocm/7vRkAs/eRLurQPQejvx1LUX0V7y5qYstGyKNWTJQxApX8xd2DrlpWUWL3A
	 vRqcuzR9L2mzmWwBLS/KfwBNKg/gMdSxD3/mW3vb/MPyx//asHiK+a4Xq7pnITqw5vIKo
	 TB193uUd1WUmTie8y7+6jEGvXVgiI2FBinbNVatzDMuXF6MQVZQOxV4QN1MaFMHtzHGET
	 3ubI4kBIfkqHY5l7Q2DZjy+95sz58KxAlCm37I5G/pf6rQVNDc7BdCgJBBi5MzNBvbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L/TxdNYgOO0544B3MzHXnGmSnF9V8gqajRKOYaJUzgU=;
	b=gFU/KeV1wMCXkmdo0IPV2OTsWdoe2p6O9Wsnd99oM3gK0P5Vkywl2FZGvMNzTICq1hEg
	 JJdyEBq24vWocmBGav7wTcmSomqVpQXT8rcJllIAdlqiaP7JG+zgFYU6CJ1Et18AmoeUr
	 mkrhLrVAuS5g/7V2Fv4TNdHLAl21lgCYtTYWJr8dhHRL0nPLu7f/sW6LmsCGjXriwVc1s
	 cGq4DFz26W1ubTgyehf91i/woG/VBn2IF51M1thCK2ayqLGXFhxv18xSWU3TeOPCrGqB4
	 intFmr1oBLOnzqSW3IDxT1oWZgc9Z+L9cgU2D4jjslw+MFW0n1kiPLV325w3Lc+jW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ykvUCiiB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9663C606A31A;
	Thu, 10 Dec 2026 15:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ykvUCiiB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 991E61F00936;
	Thu, 10 Dec 2026 15:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917256;
	bh=L/TxdNYgOO0544B3MzHXnGmSnF9V8gqajRKOYaJUzgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ykvUCiiB/LxBUMlAdbRVmkXitsdtp39fjoUL16Gk4EIxw2fq3sDjd7r8cPdsTlH/d
	 nwW7ecywCVNQ0RE+TixXNBq2Ng+Ap1KcG3t6y4b4CYunC4K5ef0j2tNCmERnMK3j0O
	 yR85k3U1ZtqP9L+I7+iEPlZHSFtCH4oA5nMV96+A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artemii Mashanov <ralerrdirsardx@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 165/443] net: mlx4_en: report the actual RX classification rule count
Date: Thu, 10 Dec 2026 14:36:08 +0100
Message-ID: <20261210134024.456049286@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Artemii Mashanov <ralerrdirsardx@gmail.com>

[ Upstream commit fcf40733391f2c27a55c6d6357af43dec509f8f5 ]

mlx4_en_get_rxnfc() treats the input rule_cnt as the number of
rules it needs to find for ETHTOOL_GRXCLSRLALL.

With room for four locations and only one rule installed, the
ioctl succeeds with rule_cnt still set to four and three extra
zero entries. When the buffer has too few slots, the ioctl
succeeds with an incomplete list.

Bound the scan by the rule table size, skip empty slots and
propagate unexpected lookup errors. Return -EMSGSIZE when the next
rule cannot fit and set rule_cnt to the number of copied locations
on success.

The source-extracted ASan/UBSan regression tests passed.

Fixes: 820672812f82 ("net/mlx4_en: Manage flow steering rules with ethtool")
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261121001414.724236-1-ralerrdirsardx@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx4/en_ethtool.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c b/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
index d1a319ad6af1a..e998a2cd73d8b 100644
--- a/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
@@ -1751,8 +1751,9 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
 {
 	struct mlx4_en_priv *priv = netdev_priv(dev);
 	struct mlx4_en_dev *mdev = priv->mdev;
+	u32 count = 0;
 	int err = 0;
-	int i = 0, priority = 0;
+	int i;
 
 	if ((cmd->cmd == ETHTOOL_GRXCLSRLCNT ||
 	     cmd->cmd == ETHTOOL_GRXCLSRULE ||
@@ -1773,12 +1774,17 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
 		break;
 	case ETHTOOL_GRXCLSRLALL:
 		cmd->data = MAX_NUM_OF_FS_RULES;
-		while ((!err || err == -ENOENT) && priority < cmd->rule_cnt) {
+		for (i = 0; i < MAX_NUM_OF_FS_RULES; i++) {
 			err = mlx4_en_get_flow(dev, cmd, i);
-			if (!err)
-				rule_locs[priority++] = i;
-			i++;
+			if (err == -ENOENT)
+				continue;
+			if (err)
+				return err;
+			if (count == cmd->rule_cnt)
+				return -EMSGSIZE;
+			rule_locs[count++] = i;
 		}
+		cmd->rule_cnt = count;
 		err = 0;
 		break;
 	default:
-- 
2.53.0



