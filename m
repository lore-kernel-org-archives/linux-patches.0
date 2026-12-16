Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433019;
	b=eEel7PAavrj8fdTySq6AGV0XqTV8MqhIrHW8i5kTf9Ex1w1mFz4pdzJfVsOwYNw/woKj
	 sgmu6a58/bVDE1N5Ef9XjYgWF1q6lXsP4E5yN2m0EAEJAYyY7pEnkF/t7vTCQpdZpsuUt
	 nv7KTDdIYo7GYd/s24uH4egDwOohW/TpHAoUcOCS67sdYohOdnTb7Xyo/Cj4C2ZA5DK3P
	 M9W9CjfcI3o0/68TYeDFo7PZH07vz96WwneD9nukGLyHIO6Ae8m9xYG52PbuI9Uco4/55
	 RasUW2hA7viqgX/zg6pM6hb9vqJYWX86E+Lxgg9vlZ/v3vtqjjmlBwV03eV7ZcAERKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+Q8ieO8VUM9K8xkOYLkjIktByMHf+HfXMrvbu5OiEc=;
	b=NjKUIJzQTcTm1LoFGyCulrDzz8/sDjTuoGZzwEtgQ1xAwwkNeAgSDCHB2j5B6Tdok9eL
	 oGGY+cpfff06KtvVUdhjQxTKRNU/L4CFujY9ohfhWW3iMsMf+KqpRloIw6HPCuDQGS8fe
	 D4MUE+cK/0jmVnfwsJMvFkya3xsaS/HJgbOTVoUBCFJg72gsuuawFIGfNwYlrhRnPEjL7
	 FH80HC0XWh6qAW+DTaZ9zrPKVPs0PNcJgWDeWItXdoDg9BaNEqSA2m+GgQzvjYhqcY0Lf
	 GD1JO9k0jAb+Fge3U7RSzNXnd9cid82FAahiccZfajGGwGbZlZhuCiLb7NYnqOmDafA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=brt6+fgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA6A606A327;
	Wed, 16 Dec 2026 14:56:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=brt6+fgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06A61F01569;
	Wed, 16 Dec 2026 14:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433019;
	bh=v+Q8ieO8VUM9K8xkOYLkjIktByMHf+HfXMrvbu5OiEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brt6+fgKC3hy+xzmj6aBfUKO+2yY8qb65EW5edtpgFBs5qE+8zDQ50UjElhKSCbno
	 Ex/g+UPYhvtLl0/wkA+xIQ4s0pgYdKpNbF2JP/4OM/KCJ2jPeAPwGm1DJ7lVM3G1Hk
	 3e4micL7bDuLZVUPdLAapB75T7hK8qlUloATujN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0056/1124] net/mlx5e: Copy back only replay_esn after an IPsec ESN update
Date: Wed, 16 Dec 2026 15:36:37 +0100
Message-ID: <20261216145344.076427190@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit 3af1d1597021988c9c078938160cff335f6ac0f1 ]

The ESN paths rebuild a full set of attrs from the xfrm state, and
mlx5_accel_esp_modify_xfrm() copies all of them over sa_entry->attrs
although the hardware modify changes only the ESN fields. The rebuilt
attrs do not carry what changed at run time, so an ESN update undoes:

- attrs.drop, set when the lifetime worker expires the SA;
- lft.soft_packet_limit, reset by mlx5e_ipsec_handle_limits();
- the MACs and the drop state programmed by the neighbour event
  worker, which runs on the same unbound workqueue and can also race
  the copy.

The software state then differs from the installed rules.

Copy back only replay_esn.

Discovered by code inspection in review of the next patch. Not
reproduced. The ESN update was tested on ConnectX-7 (fw 28.48.1000)
with SAs starting just below sequence number 2^31 and 2^32: no loss
across either boundary.

Fixes: b2f7b01d36a9 ("net/mlx5e: Simulate missing IPsec TX limits hardware functionality")
Fixes: d05971a413d3 ("net/mlx5e: Add SW implementation to support IPsec 64 bit soft and hard limits")
Fixes: 4c24272b4e2b ("net/mlx5e: Listen to ARP events to update IPsec L2 headers in tunnel mode")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-8-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
index 1f03465762e03..5182a79b0e998 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
@@ -299,7 +299,7 @@ void mlx5_accel_esp_modify_xfrm(struct mlx5e_ipsec_sa_entry *sa_entry,
 	if (err)
 		return;
 
-	memcpy(&sa_entry->attrs, attrs, sizeof(sa_entry->attrs));
+	sa_entry->attrs.replay_esn = attrs->replay_esn;
 }
 
 static void mlx5e_ipsec_aso_update(struct mlx5e_ipsec_sa_entry *sa_entry,
-- 
2.53.0



