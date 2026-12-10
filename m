Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914901;
	b=yEunY5VSydQ8YCTEFAxo0JKCbndgxC3nb4RIGVj17GiN5Np4ONapYc+XFz0mjnedc9/m
	 sjsoSxlEJqAmgoLT1pTQWN22Y8HM+i/APaTuZfD2obNosoDCTFLJMOnMxhCTh7XCILoBt
	 BEVK8DUQvMV1Ta4TiENPgONcTXmbCX0R8sGjNi+az+PFI/QislOuQzMsU6Sa25L+mdxXz
	 a52GNrhZpeZ9Az1hpyAVOrq416IoJy2R2Ku80VNsx9x/oebn11OQFY8EIF0bKPVLWptLh
	 FljFbMdCbzJLJEANYYCK56KAOjYVuzMUyYHHouSIW5otJ/ae4ELMV097pQnPTDtamlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7xG/J5I4NqG+7LknGB7VSP4hqq+54r3lhAuM0qyqe3E=;
	b=K1SrBKfmZbKthfimhxUTVYLxqcRW3sXKe57VHowvy/+c3gHl3NUBv6MMetfIOOqe4kqm
	 p4Ck7VWkdYGgE5UHaKJr6F+xw9ehrDpiRcOgb5O+k3sERG5vTKvCmz5lFms27b4ZQPxvG
	 HoYMrsJ6YUegZgWZuM4MNbE7BOgpHzcTH7z2O+/cPvEuSpbbc/1ARltEpejgiO0zZki8N
	 gDZK4zFpM77dfWXDOaqjcPw+jrqYk69t7nT/GP5Mcy/AYqXmINAvwWYUAceJ9/k6625+c
	 F9o0irtS9Ef1Iqe55+UKXZho5BfynmGdjHUdX2sXLpJlTRW6WzBXWSEumglGjbWehGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlU1fwvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5454D606A684;
	Thu, 10 Dec 2026 15:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YlU1fwvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7582F1F0092B;
	Thu, 10 Dec 2026 15:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914901;
	bh=7xG/J5I4NqG+7LknGB7VSP4hqq+54r3lhAuM0qyqe3E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YlU1fwvcRyYLyYPAuk5tl45c+hK22dUdCmeYIemGAmfZEFYr7ge+FcYZ18xnZpTEt
	 gUWgC71UMUh/QKV4dyaimIHq1JQ7KWl8lx1i11A5nnSZS9k5FUh6EKj+03+bpRRuAC
	 QfAUcnyWeFQCQ7CqxreTqgoG+Js9ztVdittdokUQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 393/592] net/mlx5e: Block E-Switch mode changes during IPsec state creation
Date: Thu, 10 Dec 2026 14:37:44 +0100
Message-ID: <20261210134042.277097776@linuxfoundation.org>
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

From: Cosmin Ratiu <cratiu@nvidia.com>

[ Upstream commit 0d09de8e4f11391e8468219dbbc7af027e39e9b8 ]

mlx5e_xfrm_add_state() reads priv->ipsec before blocking eswitch mode
changes. A concurrent profile change can free the saved IPsec context
and cause use-after-free.

The temporary mode reservation was added in commit 22239eb258bc
("net/mlx5e: Prevent tunnel reformat when tunnel mode not allowed")
after saving priv->ipsec but the race was actually enabled by the
"Fixes" commit.
Extend the reservation to cover obtaining the context as well.

Use mlx5_eswitch_block_mode(mdev, false) for the temporary reservation,
as policy creation does, to check operation ownership under mode_lock
without rejecting existing eswitch users. This allows reusing existing
IPsec tables while TC rules exist on VF representors.

Check the context only after taking the mode reservation, so a
concurrent mode change consistently returns -EBUSY and a missing context
returns -EOPNOTSUPP, preserving software fallback for crypto offload.
Keep the atomic acquire-placeholder path exempt, since it creates no
hardware state and cannot take sleeping locks.

This was found by Sashiko, during review of the last patch in the
series. No reproduction attempted, as it seems quite a tricky race to
successfully trigger.

Fixes: 7a9fb35e8c3a ("net/mlx5e: Do not reload ethernet ports when changing eswitch mode")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261105211637.1083978-8-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Added a temporary E-Switch mode reservation before reading priv->ipsec because the existing reservation was taken later during flow-table creation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../mellanox/mlx5/core/en_accel/ipsec.c       | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
index f34d36226b5c7..9a588332fdad4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -768,6 +768,7 @@ static int mlx5e_ipsec_create_dwork(struct mlx5e_ipsec_sa_entry *sa_entry)
 static int mlx5e_xfrm_add_state(struct xfrm_state *x,
 				struct netlink_ext_ack *extack)
 {
+	bool is_acq = x->xso.flags & XFRM_DEV_OFFLOAD_FLAG_ACQ;
 	struct mlx5e_ipsec_sa_entry *sa_entry = NULL;
 	struct net_device *netdev = x->xso.real_dev;
 	struct mlx5_core_dev *mdev;
@@ -784,21 +785,34 @@ static int mlx5e_xfrm_add_state(struct xfrm_state *x,
 		NL_SET_ERR_MSG_MOD(extack, "Eswitch busy, can't add state");
 		return -EBUSY;
 	}
-	if (!priv->ipsec)
-		return -EOPNOTSUPP;
+
+	if (!is_acq) {
+		err = mlx5_eswitch_block_mode(mdev, false);
+		if (err)
+			return err;
+	}
 
 	ipsec = priv->ipsec;
-	gfp = (x->xso.flags & XFRM_DEV_OFFLOAD_FLAG_ACQ) ? GFP_ATOMIC : GFP_KERNEL;
+	if (!ipsec) {
+		err = -EOPNOTSUPP;
+		goto unblock_mode;
+	}
+
+	gfp = is_acq ? GFP_ATOMIC : GFP_KERNEL;
 	sa_entry = kzalloc(sizeof(*sa_entry), gfp);
-	if (!sa_entry)
-		return -ENOMEM;
+	if (!sa_entry) {
+		err = -ENOMEM;
+		goto unblock_mode;
+	}
 
 	sa_entry->x = x;
 	sa_entry->dev = netdev;
 	sa_entry->ipsec = ipsec;
 	/* Check if this SA is originated from acquire flow temporary SA */
-	if (x->xso.flags & XFRM_DEV_OFFLOAD_FLAG_ACQ)
-		goto out;
+	if (is_acq) {
+		x->xso.offload_handle = (unsigned long)sa_entry;
+		return 0;
+	}
 
 	err = mlx5e_xfrm_validate_state(mdev, x, extack);
 	if (err)
@@ -869,8 +883,8 @@ static int mlx5e_xfrm_add_state(struct xfrm_state *x,
 		xa_unlock_bh(&ipsec->sadb);
 	}
 
-out:
 	x->xso.offload_handle = (unsigned long)sa_entry;
+	mlx5_eswitch_unblock_mode(mdev);
 	return 0;
 
 err_add_rule:
@@ -888,6 +902,9 @@ static int mlx5e_xfrm_add_state(struct xfrm_state *x,
 err_xfrm:
 	kfree(sa_entry);
 	NL_SET_ERR_MSG_WEAK_MOD(extack, "Device failed to offload this state");
+unblock_mode:
+	if (!is_acq)
+		mlx5_eswitch_unblock_mode(mdev);
 	return err;
 }
 
-- 
2.53.0



