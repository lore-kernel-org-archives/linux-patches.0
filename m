Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910904;
	b=uuYE0WFNL6Om9tzuLHUE0b6sbcmIx1g1MjA3ZryzRx7ZN+hBWPvYvU8l/M+CtYEa8uKx
	 YybRULfrIJ2BS7rh/qvBZkG1D6AUmSJqfun1jNUYeUNO4/ymd/luAioQ7hoCQ479V53YP
	 a0q3X5pFmP3MH4TBqTjlRY+JBCNT9nIsffWsJfKBHaertC4w1Yzb+gESolp80g3N54laG
	 IP+6PV05AQJ9JAnXUO+hYRflonCODup86rRMdpE5R93in8fbmxlV+rWrDu9RjjhUXmcy0
	 UnWfqHwc4MzY/P7QDMkjA0W7wEZkeX7iQbAJudqAQueIncF8fKe4HY9tITG/dOYpLbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qSKpTO5OFyTXHTftPsW8GGyzYNb3N60IvDLOw6z6wRA=;
	b=RQDXAKxkGORTGjr4k1VCzr5MmY43On2cb+YEHr6adXmVpMqpFEYi/zYol6Zr0u6LE95e
	 yBt08/pnbRyJF231LSPWWRGtMxkaa6jlUr2zjq/OlVU0T9gGLbQ+DQj4aCryJTbxrTzE8
	 0IhswPJMm1Wq8lR/lVUaiBoB9HtOose4XabXOfdoL0eQdxLva8840q8H5mh+LetqMarhR
	 XzwDoUPcxdsi3gROY8QmsjwZ9bwKjNZpbywA800GrhD7wI4+YFOXGfGaVRVvYC63A96r7
	 ZI04cr7b3MMMchkBfQDsLP9bO4yguNlR/V7kLwwzectqMjmt2xKGlH9CQ4lqB/D+pTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BGIX4hLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E0B606A327;
	Thu, 10 Dec 2026 13:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BGIX4hLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C417F1F00936;
	Thu, 10 Dec 2026 13:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910904;
	bh=qSKpTO5OFyTXHTftPsW8GGyzYNb3N60IvDLOw6z6wRA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BGIX4hLJiBQbRwIL0NnrxqO2wZl/BtEhj11QhOqDhUEQ+6B4bKTeM39ODeTfqZ2Sv
	 NEkuK6GqHf+ra6GZsDGzIBiqqDN9ABCo2Glxb5U6L1xo1IdSVIRC8uxLq4ZPYAHVHf
	 okX6989TTuQ/L8d0OO1bnabB1jaZ+woxZpsmN0/s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artemii Mashanov <ralerrdirsardx@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 277/509] net: mlx4_en: report the actual RX classification rule count
Date: Thu, 10 Dec 2026 14:37:04 +0100
Message-ID: <20261210134030.690927297@linuxfoundation.org>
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
index 4ba19470df1e2..463c1a4693ea0 100644
--- a/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
+++ b/drivers/net/ethernet/mellanox/mlx4/en_ethtool.c
@@ -1739,8 +1739,9 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
 {
 	struct mlx4_en_priv *priv = netdev_priv(dev);
 	struct mlx4_en_dev *mdev = priv->mdev;
+	u32 count = 0;
 	int err = 0;
-	int i = 0, priority = 0;
+	int i;
 
 	if ((cmd->cmd == ETHTOOL_GRXCLSRLCNT ||
 	     cmd->cmd == ETHTOOL_GRXCLSRULE ||
@@ -1758,12 +1759,17 @@ static int mlx4_en_get_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd,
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



