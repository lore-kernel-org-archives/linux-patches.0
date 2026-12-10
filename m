Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912256;
	b=u8QJgeONfnMTUEQq7H+p/CZzYsknuTW6iR3qYM9mof0fYaDz1gDiS0fb/KhRZbaj4luZ
	 QwhDLuM6+NPEjqhy7k+WxUqWRflJChJ/0rqMQnQmDVkBvz1e3rqtLHyoYSYli7DUzSO1r
	 83Xy6B7w4U4O5xmwd5l7Ia7WzC84fNlyLU9C7BCLCIJDzmRYEMllgWOzYK60UaRrpau6A
	 mUlco09pdgpvbYe7qoY3GFLoyDBH23qyCDsFqsoejEizlf3fVMchZ7/tG5MLvL9X7LmqW
	 QCGLnJZT5k3xzPtsMjbK2CK+JRyhm5CqDtV3kkkQhjxtptL7QvnBg79ad89ELjA0lmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y3OueGnDJlmu0uA3ePriK/ukej2d5IZpX5XFKFUdBQU=;
	b=l/i2Hb9NqxSst5bkMfCdJIIwOL6D7ufU1nWSeO5XpOMmS3c/6TrHmOZ9X1l3zv/stMPZ
	 yubFArieSpkmN7BJM4h/q1gm8JYngezJgCGvZAnsrIJy9Y3GytxdH+E7L7bu7KVyubT/p
	 o6ZmIWXSOvR7kTIP47dzZOSltiTotOPKLu3Q1sXpebZhsoBdoq4yz44sntiGrdsK52abA
	 Q03sWXp1i7yzmB2ibh1xuvCx+VrQFjVdZ6fYSO+sB6bd09HGr+xlsstrl5f/NVWsgaPTi
	 q/r027sr5TYxDRlAe5mMCykpCuaE4Cx29+0yADH/JK3JrufJwOpEn7WUpcVQNZLne5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgfL2td5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3524606A31A;
	Thu, 10 Dec 2026 14:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgfL2td5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259D71F00936;
	Thu, 10 Dec 2026 14:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912256;
	bh=y3OueGnDJlmu0uA3ePriK/ukej2d5IZpX5XFKFUdBQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qgfL2td5+iez4Z1I0Xm6RpangIJpmfx1nIzCW5NeUp0N8/PC+JRVx47EcHJ2Q6FZV
	 gmx/OmxATPWP3EH38QBOHyqYuIrj99JgHCUupZbh2IytbReTnY3c1OiSLPhfIGsz+c
	 CmCfOw2iOWhDJmAD8YO88v8IN5lbSBQIzzL/YIQI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artemii Mashanov <ralerrdirsardx@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 250/588] net: mlx4_en: report the actual RX classification rule count
Date: Thu, 10 Dec 2026 14:35:22 +0100
Message-ID: <20261210134038.510572700@linuxfoundation.org>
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



