Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387275;
	b=OitJN9TNM/wfwVApvs66Rt++1OIMoWRLddpRnIUur9apqzEx+MwxFG6mJi/1gP4n1M8S
	 s4RgyzhAx8Od5+oq4qr2426x9o9QzKYt7LaCzS6il1b3PV+LnVrSWrQXG55bQvivIywnb
	 wOdtO4jp2Jveczwsyh/76J3KtaeJVW7bpc8xlL/8DHNCXuE22hG7XED7iEA22KL9RA98o
	 2KkYBkbs7VS+M2XiuLNJ8bN7hwuQu7ToziS0ZAqKFWBKPF6iQV9JlGlrgDR5/r/qzieEf
	 89RnWoUj515y4kLYA2d3Cku7Rw4RwpHL08rah5Rcvc6T9N7NFiNkWzwLppzAaYrEh2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jxTXvzhcPWrHkWtaN6p1eYiH3NjdcTnG2AoaGHSwyO8=;
	b=RHutiKJX/r0eLH9x4VeKJTfNiKbYEkeVUEyJvdeq9dlcyd0zMWT/fLwwvk8Q2gabPAH0
	 tWR1b+z4xPdDsqM7O1WQIq986AJsID9yRjXSNmYHCE5n26/rheFeQ9ENSnuiUF/htGeNs
	 tz/izS7+awanzNdD3LGiZumB/sEnF4liju/FrpwTobQEHY+o+TNqRiemAkXu6wzllLDEq
	 eJ1YKmowHYDEvMIbpVJb67GtlM9vSz0OujmeMVIitJ6ocngWFvw9nndbTLFswYXNKqdmS
	 R5LfURnM49PMafHwj6qlCH1pp1cwqInliYXR3Qv8DZnOAfvRBblFevFYC/WvwPIvi8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rHU0nsWE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B49F5606A322;
	Fri,  4 Dec 2026 12:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rHU0nsWE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3238A1F000CE;
	Fri,  4 Dec 2026 12:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387275;
	bh=jxTXvzhcPWrHkWtaN6p1eYiH3NjdcTnG2AoaGHSwyO8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rHU0nsWEGyRnsLpiSJwNKto8A2AWTZFZFKA63ldf50KybCRCRMiATyA3XfIlCPelE
	 ck1nbBJwLqCZZEOMFn0bqwFBlRZB19OOI0up93I4IPVv2JdcCbg4GHw779UMfeK7E0
	 LNQKktp9kesPG1STeBKWjYoejgAtS/3U5spCHUO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bloch <mbloch@nvidia.com>,
	Shay Drori <shayd@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0176/1059] net/mlx5: Lag, free steering resources on LAG destroy failure
Date: Fri,  4 Dec 2026 18:55:07 +0900
Message-ID: <20261204100648.817531863@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Mark Bloch <mbloch@nvidia.com>

[ Upstream commit deceb70d1303105e4368a19b251a6fd94428eb11 ]

When firmware fails to destroy LAG, driver returns before releasing the
steering resources, leaking the associated software objects.

The bond is no longer eligible for offload, and the driver cannot
prevent its teardown. Release the steering resources even if LAG
destruction fails. Preserve the error logging and return the original
error after cleanup.

Fixes: da6b0bb0fc73 ("net/mlx5: Lag, use steering to select the affinity port in LAG")
Signed-off-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261104183947.772195-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
index e127cbdf2bbf7..ec1723118d34f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
@@ -676,7 +676,6 @@ static int mlx5_deactivate_lag(struct mlx5_lag *ldev)
 				      "Failed to deactivate VF LAG; driver restart required\n"
 				      "Make sure all VFs are unbound prior to VF LAG activation or deactivation\n");
 		}
-		return err;
 	}
 
 	if (test_bit(MLX5_LAG_MODE_FLAG_HASH_BASED, &flags)) {
@@ -686,7 +685,7 @@ static int mlx5_deactivate_lag(struct mlx5_lag *ldev)
 	if (mlx5_lag_has_drop_rule(ldev))
 		mlx5_lag_drop_rule_cleanup(ldev);
 
-	return 0;
+	return err;
 }
 
 #define MLX5_LAG_OFFLOADS_SUPPORTED_PORTS 2
-- 
2.53.0



