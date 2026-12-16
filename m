Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440719;
	b=e8SHOco43ae7u6/t4xJLet5jnitgfQ4W/8XHIFxC3jDczxSazw81jxPGprXug4tGhZfi
	 u9PGu5jOn6vSCzeehBT4n749U9xLDZHB+sWspmRVRq+US1UOidR9mgSl2Nx3W1RZQIixR
	 MehSPgw0iS4Y6CFM1Tt4WQ0xJ35lFo4eF4O9zvKz+ASCIwnRfm0DbCgzRLbwK8B25PXOB
	 VbF0ktGmK2WnSAyzc4wflaPehtz4M5wNhGZcxz5101kaMSpbxuyPOlNftWGTwq2lJXFM9
	 zsYA+YEFhK7fSCxQ9VBKFoe3nt+iDxILH352knd53fok6dBLASwuIUuUT9u5NlBF/qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440719;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YycvHFgE9F1RTNf2dbq4EZ2GKCrrZ0WIWFVX6O2t9tY=;
	b=yZPwMCusouEeOvwok3iyhaIoWEZA9XectGzfjO0EtSQLsc1MsNAOyKqe364d4O3yyGnf
	 s55W05PXZDiWEkXBVP2KqLASwLo9Oqcxk/mZJ64VqqELHTyHlCYsoEQbY3dE/o3Z16kNV
	 8khQC08a5wNf4S+g6MwjLc1ZX0WRuJnEqh7+OKU+WgeZYqwaSd+lc4GeJIdUIvI5LNVY+
	 w9iWB+pYQQ8c0IOkfhbamZDEjKlVGAQm8XYDwx/CvzyCY5Xr2+j7FdtMqeOPLPpC7e6UY
	 I54a18qrcda8mCTrTgRV9eynVsNjvhHIMiNQbluQj3LKtdcoC9fcu6DhDKpTq8u45Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4nJPxh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 794B3606A334;
	Wed, 16 Dec 2026 17:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q4nJPxh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EA31F01565;
	Wed, 16 Dec 2026 17:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440719;
	bh=YycvHFgE9F1RTNf2dbq4EZ2GKCrrZ0WIWFVX6O2t9tY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q4nJPxh0fBoAwPmppU/SUK1sIGpGyFo2yr1/zzTXfkj9K6G1782RmvZGsHrbXbZ1B
	 xooXiRoJsx3c9tGbiShKESJYOUI42vZXTpJfAwTAdm0TqkuWJwwyjG3l8VUHNsM0QW
	 VyaizHpdY8vuMjKqoK6PgVf4oA0ZE1pVLPsep2rc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 141/747] net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
Date: Wed, 16 Dec 2026 15:43:31 +0100
Message-ID: <20261216145309.469065681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Tariq Toukan <tariqt@nvidia.com>

[ Upstream commit 8e1a31aac17e3fe8bae9d5aa98677edd53dd9029 ]

mlx5e_alloc_rx_mpwqe() takes its ICOSQ slot before it allocates the
pages, and mlx5e_icosq_get_next_pi() may pad the SQ with NOPs up to a
page boundary on the way. When the allocation fails, the producer
counter is not restored, and the NOPs stay with no WQE after them to
request their completion. The ICOSQ recovery flow, which waits for
the SQ to become empty, can then time out and leave the RQ
deactivated.

Restore the producer counter when the allocation fails. The NOPs were
not submitted yet, as the doorbell is rung only after the refill loop.
The XSK flavor allocates its frames before it takes the slot, so it is
not affected.

The next patch relies on this: it posts a NOP only on an empty ICOSQ,
and takes a non-empty one as having a completion to come.

Fixes: be5323c8379f ("net/mlx5e: Report and recover from CQE error on ICOSQ")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Link: https://patch.msgid.link/20261202110207.3387859-2-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 6cbdab6018438..c3f9da1b9bc0a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -776,7 +776,7 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	struct mlx5e_umr_wqe *umr_wqe;
 	u32 offset; /* 17-bit value with MTT. */
 	bool sync_locked;
-	u16 pi;
+	u16 pc, pi;
 	int err;
 	int i;
 
@@ -787,6 +787,7 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	}
 
 	sync_locked = mlx5e_icosq_sync_lock(sq);
+	pc = sq->pc;
 	pi = mlx5e_icosq_get_next_pi(sq, rq->mpwqe.umr_wqebbs);
 	umr_wqe = mlx5_wq_cyc_get_wqe(wq, pi);
 	memcpy(umr_wqe, &rq->mpwqe.umr_wqe, sizeof(struct mlx5e_umr_wqe));
@@ -840,6 +841,10 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	return 0;
 
 err_unmap:
+	/* Drop the padding NOPs of mlx5e_icosq_get_next_pi(), no WQE follows
+	 * them to request their completion.
+	 */
+	sq->pc = pc;
 	mlx5e_icosq_sync_unlock(sq, sync_locked);
 	while (--i >= 0) {
 		frag_page--;
-- 
2.53.0



