Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384638;
	b=lWRxVHBeTN2Bwcq9hxJ2PC8xVIYDZdyzTUCc7nFQfAWEEJOubo6+63rUsSa9MS+amp+s
	 a76VE+QyrSctwGQx2yNUkJ+cgtuRBeanTSdY2WiXCcSkBYQRgQxuussz9k9AgoU0HUBdm
	 6MPmNJ0bCyZHQTQTP4GRQAkhw9qFQ/D8yZ/5wu59IxD+dyLkpaiITL3JzivM2JP+GLGkC
	 A5hSZqxGE88ZnrH9ZB59J0o2uEmO3WMwlfTkeaqh6m1FVhluCXEAGAqpTHU8GNiI6kDE1
	 MUVbjASHhBqH0NKytXF7BV/f0/Wx9f86YBEpjWpYPIzJd73iTP1QBCChnsHoGDQ89WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384638;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rVP0dfeXh4BAfwnFI/K4DkIRDKThSdBAweE7W2QWhV8=;
	b=217GUrh8HUmAKbxDc0WNEII9wMYYttS205YF5rwIRFxhx9IUPoSAymYhEGxvcGIUVEnK
	 ampql90fK4phU9q+z1wVS8Hx6cFMdxKlXMcaycKf2FbmprOowqbogZ/HX+ctnbm/c2Dk0
	 2POgLdr6wNSEkDd4Yiyhcmj9e+aBDLDAE5YjKuy/tJpSYcuiBjRWOaCqk7BPAlH3wKHeJ
	 7rEAyb8BFTpfjEkp/tqm5kOKhDKqyuCjf1McKaNtcCj0WmhRkBOqfCfBnLtyE+YtFrPzD
	 b/rWlJLOPumf223WtsQFAlJa5xWVTBLMBec13prhMhJOZQWsNF/97ZzVNxZYrfLhH1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zdbc3Yfm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7874D606A330;
	Fri,  4 Dec 2026 11:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zdbc3Yfm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D051B1F00931;
	Fri,  4 Dec 2026 11:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384638;
	bh=rVP0dfeXh4BAfwnFI/K4DkIRDKThSdBAweE7W2QWhV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zdbc3Yfm+uGaULNAiBhX4Q7K9X5hoJobUMhowCjKNUznr2QD3ecAQqf80AOzd9nUu
	 Loa0ANMwsOq9IhSY4gW//p9SFRu+d2PJZikhMmZnhrpfdVrkvGvsXnoXw2PwhfYFS7
	 V/eKwGOak0tvJrjpj+TFztOFmK3gh9COmh04YO88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mark Bloch <mbloch@nvidia.com>,
	Shay Drori <shayd@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0231/1167] net/mlx5: Lag, free steering resources on LAG destroy failure
Date: Fri,  4 Dec 2026 18:54:18 +0900
Message-ID: <20261204100708.086349537@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index f6b1ac80c0af9..1b77440678be1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
@@ -700,7 +700,6 @@ int mlx5_deactivate_lag(struct mlx5_lag *ldev)
 				      "Failed to deactivate VF LAG; driver restart required\n"
 				      "Make sure all VFs are unbound prior to VF LAG activation or deactivation\n");
 		}
-		return err;
 	}
 
 	if (test_bit(MLX5_LAG_MODE_FLAG_HASH_BASED, &flags)) {
@@ -710,7 +709,7 @@ int mlx5_deactivate_lag(struct mlx5_lag *ldev)
 	if (mlx5_lag_has_drop_rule(ldev))
 		mlx5_lag_drop_rule_cleanup(ldev);
 
-	return 0;
+	return err;
 }
 
 #define MLX5_LAG_OFFLOADS_SUPPORTED_PORTS 4
-- 
2.53.0



