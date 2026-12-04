Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381897;
	b=QqyvySWhr9M62WuERMRQK/fPA6Ywb+vhrVIIm8MnK+/f6/0sLEUtA2YWwqPO+NLfOcOT
	 er+Xn27xnc3mZVgZ9NkmAMor1mqnfHItfm5YvnGuzJv1X2QzhK3v2AydN436o2mSUT9kZ
	 dej8mBcu5sB2vspndyM+C9tthkeVNQWAXzFn7pXP+iu0BHCPxPpRu/nSckXuqHdLAZSlZ
	 JcAaid1dKsxX97xBYU9PV7753L51/Ufj8WnwCeOIdZlXJkM6ZUiLqLA3XdAuyi269VzFR
	 KXzw06FnDp++v9OCf/XCQHFfSUKPKekuk3UiVJj3ekr4IAjmOn5s0gGIxyHS1ArXoYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3L4HDr36fYF2AMgi1E8dbVi6suYliovT6CK7GMnA2/M=;
	b=4lSOjO9koe6HZ4sZFhcTwtZiYOYojm5aP4CAS2KB6/3IlYKyBVf3kODdOBv+nvGcLaX8
	 5yhPPvp1nDAS8AUiVrulOs52ksx7LrXW7QtgE1GZtNc+ELU/dFbdt0GLVNGiv1LN0wQBm
	 kVX3m/Mx1tEDPVS+0OmVce4j3NgO17Nq2o3jPGmmpqjCmX8l6lJEaeeKD2stSs0UWCnoV
	 fS3nfXk9U1qQeKw/kEqzX0pYKyTRQ73lEs8aLaqKymYRgclVMUOJnMLdPoog2OPcyPRG0
	 dWtPY9K96lLhAJFqTBrtn793PnHaqlcdjQIF1JUbLFbNWqQqUuufLj9/zNmgUyu37UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ObXVh8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB94606A337;
	Fri,  4 Dec 2026 10:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ObXVh8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 127081F00935;
	Fri,  4 Dec 2026 10:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381897;
	bh=3L4HDr36fYF2AMgi1E8dbVi6suYliovT6CK7GMnA2/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1ObXVh8NxmDp8Q+JX75zNS/WjSG7wxWwN5WRCfi/PevJ2xsCzRM26tft0eHS59O42
	 YQPYlvYE1dPRbJbKtPiPDMGioFrzHYSO01Y89Fjr5pWDQ+8zJTEkCrNTmVebbSZ2jA
	 yYvpzviYuFS4xqnYt3ve++8KIiBqlVcKa5DEo1TY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yevgeny Kliteynik <kliteyn@nvidia.com>,
	Alex Vesker <valex@nvidia.com>,
	Erez Shitrit <erezsh@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 220/703] net/mlx5: HWS, Handle NULL in vport destination action creation
Date: Fri,  4 Dec 2026 19:01:59 +0900
Message-ID: <20261204100633.687610105@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Yevgeny Kliteynik <kliteyn@nvidia.com>

[ Upstream commit c0ec15a586556c11583d8e336c3963c231c379c3 ]

mlx5hws_action_create_dest_vport() can return NULL. If this
happens, xa_insert() will insert a NULL entry into the xarray.
The next mlx5hws_action_create_dest_vport() failure will try to
insert NULL again, but xa_insert() will return -EBUSY, because
we already have NULL entry. In such case the code will go into
error flow of action creation, and eventually will cause NULL
dereference at hws_action_destroy_hws().

The issue was discovered by code inspection.

Fixes: 8e2e08a6d1e0 ("net/mlx5: fs, add support for dest vport HWS action")
Signed-off-by: Yevgeny Kliteynik <kliteyn@nvidia.com>
Signed-off-by: Alex Vesker <valex@nvidia.com>
Reviewed-by: Erez Shitrit <erezsh@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261118173227.1957670-2-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c b/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c
index 7b677653be5bd..543f12f51e3fc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws.c
@@ -441,6 +441,8 @@ mlx5_fs_get_dest_action_vport(struct mlx5_fs_hws_context *fs_ctx,
 
 	dest = mlx5hws_action_create_dest_vport(ctx, vport_num,	vhca_id_valid,
 						dest_attr->vport.vhca_id, flags);
+	if (!dest)
+		return NULL;
 
 	err = xa_insert(dests_xa, idx, dest, GFP_KERNEL);
 	if (err) {
-- 
2.53.0



