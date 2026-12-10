Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915936;
	b=SSmh0czCznU69xuECOqUQK7JudsIR26ahykXpvSA21tEcTyZxemQqvwmxNOiCIean399
	 06dafZdyMLkHbVts/dQUAj4EOQV9MciDmLK8OzcLzqLdDNAMy1iEoeGdU0oonPqJhwVo+
	 pY9LzgEQGGsF0fvfarI46CGwak0O7H1+KD92gLk4k8IOFHgusDk5QFx/F7hzGlmQspZYv
	 0UoFlaMU0GU9sCwTFF/5ARh88Wko2UGk6WMJBNQYvpMz0ExjP+v/OTjGmeBtYsT72jFn1
	 BcHhDdudZyw7atdqAxP79VPXIfBV4kvW9+oOtQq+IWjUJtEaF88RECIrIi0Y97S1wBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gLJi9cfDC9YYaSznkqgtyaJSBLqoTLno6UCDzw3ILpk=;
	b=tMT2lp7KsVLbadC7uV4+bnT7xZtVrGMKn46f5O5R1ujAux+7ykZ6F+hqZ2lSsA485tGD
	 KXwgRrccfwddDa1ruP9jEohF1E9tyHzKCBxWYyNtNdzQd3rSZftdvG1prcCWNg4fhnEjU
	 XUFsRJzhfCngOc849+OY6AK3/B66RT4dzxCs/SY6g3Bcq656y6XAvt0OB0gdrxBxw1Wq/
	 q0opvQW/0gpSdhe5Ip91kOJ2OGhWQMnq3NhhjOsmkXhh7gNXWV+8wvciWuL6ZSf/cMz35
	 s+7fu6g2j2lN4FVwKYVbXdB+47wpoFkx1jubX67Z6YMMsK5wRij+PgjRq1jtwpGxYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+o4B0vh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAEE606A31D;
	Thu, 10 Dec 2026 15:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+o4B0vh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98BD1F00936;
	Thu, 10 Dec 2026 15:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915936;
	bh=gLJi9cfDC9YYaSznkqgtyaJSBLqoTLno6UCDzw3ILpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z+o4B0vhEDCbv+a/XEb6X+qLu39NwY/kACXe+yC67Sg0MftlwtCSuxroSugB31O2V
	 GYnUA0lQSDiKb8Nn/g9zEe7/IZLvuia/2FmywTMOo2+W38HZdT3rdZTCvC2XmV6qBU
	 jjBH3yhKHn7g9bzc3XI0MMCcSw+OQtiskx9PQbGY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artemii Mashanov <ralerrdirsardx@gmail.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 205/502] net: mlx4_en: report the actual RX classification rule count
Date: Thu, 10 Dec 2026 14:35:53 +0100
Message-ID: <20261210134028.649958801@linuxfoundation.org>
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
index 07dced3c2b1c0..efca30dff38d7 100644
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



