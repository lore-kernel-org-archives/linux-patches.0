Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914416;
	b=K8gEjuybmcbMalbZM4kF2aQ806WSubvUrzsfTlIGfIUliLFZCjpy1mlugpAUpFpszdWO
	 uLscu9+zNmeopFp4dsg3y0wuyArrRUYJF0AwwypD6JWAa2OffoBk31t4mT2utDXy5AEbm
	 XGFJ/LP0w8kOytWTXfOdlnlN8qByK6mquh+kceERz5gaVvPnOB4HPcUqYqnxU69028tUX
	 xHvWdmaf5Eps9IaBFcvhz5Xbivnqw88Nx929lYdfFl6iUYZsKf7iV3cWVul5K8LLRC69b
	 lw1TYpvpIRqNI2gcQEPpKR8O8Az4ybYShwQUwy3GksLVK64+nw00XVo6AMeo0oQJKKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y1uCUL2NJWKrrVuehRxCUlAlPDAaEyES8HmPPgmpb4s=;
	b=D859bUbwu+Djpl7ZesKyR4sID5lzlEaQi42A8UUjSU5fMNyJ4oJxru4mcylXIlkC4qWr
	 8PUzxbuFMnQPoYIIoUtws7/kE2tp1ECZv1zO1MfQDmRmdLCDjnFhFeHNIumhpkroW8sHA
	 2mAbE5VFJLx/POjptqccAqXZRRqkgmXZkiS+WGfrulEMdujys5kfwRGFYjO8qRGUmG6RE
	 iulaTIPWZoah+iiZ8HJe+xlhFyXqCVL2tzXq9XwjQhKTwR/py9cNXffPzDmSar8gClkAy
	 jtr9WmHalfy1Yt56UqG4RhMBZlOe+loSFa3DqmdIOdApTNciyewoXa1SOdj8rngjIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lxnch6o8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239DE606A31A;
	Thu, 10 Dec 2026 14:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lxnch6o8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78F361F0092B;
	Thu, 10 Dec 2026 14:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914416;
	bh=y1uCUL2NJWKrrVuehRxCUlAlPDAaEyES8HmPPgmpb4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxnch6o8bDhzXu/6BHbQg+YP3nH0Zq3Yq79osBAFSQni7ECKItVo+oJzPpsNiWOCE
	 cSCNxBS9tXsEE2ZGC7Dmki9DF+Bc+BFzXfoou8OmPSe+kHGmtLscWV71gag6C/VkFN
	 k8Rt4LgD8jONXJx9FARaPS24BEsrSx9VN3moIEx8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artemii Mashanov <ralerrdirsardx@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 259/592] net: mlx4_en: report the actual RX classification rule count
Date: Thu, 10 Dec 2026 14:35:30 +0100
Message-ID: <20261210134039.068785587@linuxfoundation.org>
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
index a68cd3f0304c6..c92b876033164 100644
--- a/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
@@ -1732,8 +1732,9 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
 {
 	struct mlx4_en_priv *priv = netdev_priv(dev);
 	struct mlx4_en_dev *mdev = priv->mdev;
+	u32 count = 0;
 	int err = 0;
-	int i = 0, priority = 0;
+	int i;
 
 	if ((cmd->cmd == ETHTOOL_GRXCLSRLCNT ||
 	     cmd->cmd == ETHTOOL_GRXCLSRULE ||
@@ -1754,12 +1755,17 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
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



