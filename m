Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436831;
	b=DUURcuDxcQ5ekYBjbVQABPKhpVGavExVUrEPad5XbWs5DviEQe0XJy59qDM+jpPxxwdW
	 H85o8TaRxk1hlOz5m+Y6VB4EHDWqCmmctz80p5NCcyFfL6XwKa2SZ2ANJVOEXcQpkdFZH
	 j8jCsZEuI9CeAQj+cEPLg5VJBDpsIq9tnAbdoLdGZPvWtzxn6l7T+utIr+dLrUIZOezbH
	 MMPt03ikljfXf/MrbennFhCfIrAcziZdrFnLre8vsxx2KEZFh8PuMfO94G4c/0daLS5vt
	 OpbDvKbJgLckeTdHPxG3PGTdsZswNdkzxrkpxbREiBhScVZZZgmzJKfRvUJFMYHg7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wP3/Du32sY9JN3CZEep06n+5K//FiuqChMgtYrC9TRg=;
	b=lK25as6i7yEOAqdsX0O0p8YFgk7f/6vKtiFila55/7mAikVht26hnQZb9gowtdea7gwD
	 pbxi5AEMWtuZZihDsY7dKe2ghmeCiqJgEinldUGhFoLTev2LNbTS1k/1NG0kTP6l+f+T+
	 6hTaOgQeedMVJF+Wpd1BAiVeg/8haAZ3AUJs0WCFLqhbGfzytW4e/ImUgQd6T/Dl+Fx2i
	 xy+KWuYMmwCMJguq6XPzFrxWrlWtnRlYkmh00yMCkLJsm88itj0+UyI9wgrLfY+s0uqdQ
	 UJJY6R9ub3FCbLZFrgS4tM5m5mNDDwO+5HLFPzjX4ZF1NLcnGzz2mIl1cnFBiHMAKqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KlCYP0fI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D37C606A329;
	Wed, 16 Dec 2026 16:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KlCYP0fI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88A311F01566;
	Wed, 16 Dec 2026 16:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436831;
	bh=wP3/Du32sY9JN3CZEep06n+5K//FiuqChMgtYrC9TRg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KlCYP0fIu/qgPB6a3SyHX5JjqMhEgP/+QRJ4FSyI+O0VDC3WfCTXKR1P6DhoLULR8
	 JrCT6M/hHEFBgwGqtn/0WSPCTzPMErCKIPFQpxLehXa9bqIBv11ppoCBSl8+ETl1yY
	 rl90AbFAPbjDuiLRG1XRD28n5XX0vb8OtBgKrO3g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 074/986] net/mlx5e: Stop counting packets dropped by IPsec RX SA rules
Date: Wed, 16 Dec 2026 15:38:53 +0100
Message-ID: <20261216145331.426267305@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit e0fc6ed7500391b400372a4c395e18bed25ad327 ]

x->curlft.packets differs between crypto offload and packet offload
for the same traffic because packet offload counts RX SA drops.

With crypto offload, XFRM updates x->curlft.packets in the software
receive path, so packets dropped in hardware are not counted. With
packet offload, mlx5e_xfrm_update_stats() derives the lifetime from
the SA flow counter. When attrs->drop is set, the RX SA rule drops
packets in hardware but still increments that counter.

Remove the count action and counter destination from the drop rule
so these dropped packets stay out of the lifetime, matching crypto
offload accounting.

Triggered during code development. Reproduced on ConnectX-7 (fw
28.48.1000): 1000 pings to a tunnel RX SA in the drop state (peer
neighbour not resolved) give x->curlft.packets = 1000. With the fix it
stays 0, and counts again once the SA forwards.

Fixes: b2f7b01d36a9 ("net/mlx5e: Simulate missing IPsec TX limits hardware functionality")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-3-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 458637572450d..1fb4052f0cdd9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2045,7 +2045,6 @@ static int rx_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 	struct mlx5_accel_esp_xfrm_attrs *attrs = &sa_entry->attrs;
 	struct mlx5_core_dev *mdev = mlx5e_ipsec_sa2dev(sa_entry);
 	struct mlx5e_ipsec *ipsec = sa_entry->ipsec;
-	struct mlx5_flow_destination dest[2];
 	struct mlx5_flow_act flow_act = {};
 	struct mlx5_flow_handle *rule;
 	struct mlx5_flow_spec *spec;
@@ -2103,17 +2102,24 @@ static int rx_add_rule(struct mlx5e_ipsec_sa_entry *sa_entry)
 	flow_act.crypto.type = MLX5_FLOW_CONTEXT_ENCRYPT_DECRYPT_TYPE_IPSEC;
 	flow_act.crypto.obj_id = sa_entry->ipsec_obj_id;
 	flow_act.flags |= FLOW_ACT_NO_APPEND;
-	flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT |
-			   MLX5_FLOW_CONTEXT_ACTION_COUNT;
-	if (attrs->drop)
+	/* Keep decrypting packets even when dropped, to allow ESN state
+	 * updates.
+	 */
+	flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_CRYPTO_DECRYPT;
+	if (attrs->drop) {
 		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_DROP;
-	else
-		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
-	dest[0].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
-	dest[0].ft = rx->ft.status;
-	dest[1].type = MLX5_FLOW_DESTINATION_TYPE_COUNTER;
-	dest[1].counter = counter;
-	rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
+		rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, NULL, 0);
+	} else {
+		struct mlx5_flow_destination dest[2];
+
+		flow_act.action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST |
+				   MLX5_FLOW_CONTEXT_ACTION_COUNT;
+		dest[0].type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
+		dest[0].ft = rx->ft.status;
+		dest[1].type = MLX5_FLOW_DESTINATION_TYPE_COUNTER;
+		dest[1].counter = counter;
+		rule = mlx5_add_flow_rules(rx->ft.sa, spec, &flow_act, dest, 2);
+	}
 	if (IS_ERR(rule)) {
 		err = PTR_ERR(rule);
 		mlx5_core_err(mdev, "fail to add RX ipsec rule err=%d\n", err);
-- 
2.53.0



