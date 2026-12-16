Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442585;
	b=JtJYetkNvBvEJ47o4kBIwkbIvOzaYdZMAf6RwA3mKy6tF2Q7yV7+gHlhme0EPrzhJlhp
	 GQcRtXYqM4+GQeO0wax1YdVDyyV67nVFSeVdAtK/ytgbDZSNNYzo5d8cU6DdMZKaYarVt
	 XkiaU9KMC6cVWLzk+rVxjrubWY9Tb2Fm3rTgvaXqwr/FXlk9GWgCsJGuxY+B0alXkXv+n
	 Ur7cxF5aXy2nKaQojFXGkdmN92NkboFaAB9wjN54tMsgHoB5w4DRiQ2LJXxbp6mNoV8GS
	 CHacACmbGEYJhiGyCeMhTpKjGrs+54QSFadeO6+67Fo6bZUuippsJLB4Xzqr07BYkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKKodaRvEyAFz3Riddz0JvHv5RHosvjTZTqeJfkkUIg=;
	b=knWJYHNIKDCx5bzUSJ8h7RWA9sKCbQME1LCw651mU2tAYS37yeDtPMrkKcT34ndZLBTj
	 iH0wF1Nb3cuXRfuOwBtfo+qgkGzXChcbA95gHE40/i/pEHfKRMDdBPuZyGHopLjOnH1+1
	 78o8ecK5U+39o2cmFZZHyuf1q+27BDCcyUUUU5e4hSxIFAam9xbVcObJWJ3MNKtGFCzr0
	 y6G3lgiPMrBlZmNDbtGMTzRmwnzWOLMDOehhqYaTgugorwiMyY6P1axfoDgkvX6TbN27t
	 sPM7X/01rPGYGGrSRGX8QPnrtrflyomQ/1rR3p1q5nARYlCSMuct9TVlue8EruS7m8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbW8w1EP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C58606A31D;
	Wed, 16 Dec 2026 17:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FbW8w1EP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636061F00936;
	Wed, 16 Dec 2026 17:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442584;
	bh=FKKodaRvEyAFz3Riddz0JvHv5RHosvjTZTqeJfkkUIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FbW8w1EPVgEbnClLd1bwL7RDvQWBfBhBEtGk+zDOzI+wXePktX/ExSpX4AA+cJvkp
	 LVz0LB8QKTKqXfxTa7kNBZRmuLh8OKv0sjDKmExstsvhZ8CHx3aSvr8To2fnlndWfi
	 3nBGBUfS/NfSZ1N/sWsEC3lhj0rdhUHbvv2JUIHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 089/631] net/mlx5e: Copy back only replay_esn after an IPsec ESN update
Date: Wed, 16 Dec 2026 15:44:25 +0100
Message-ID: <20261216145256.432903227@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 004cf295eb249..1db85468d0474 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
@@ -298,7 +298,7 @@ void mlx5_accel_esp_modify_xfrm(struct mlx5e_ipsec_sa_entry *sa_entry,
 	if (err)
 		return;
 
-	memcpy(&sa_entry->attrs, attrs, sizeof(sa_entry->attrs));
+	sa_entry->attrs.replay_esn = attrs->replay_esn;
 }
 
 static void mlx5e_ipsec_aso_update(struct mlx5e_ipsec_sa_entry *sa_entry,
-- 
2.53.0



