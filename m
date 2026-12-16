Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436937;
	b=VJsWAw4JOKEJlT79yXZwEHiD/HNXXkZ9cCWDLBdn7Auh6BcAFdMph4sxWuqM7p3SNsCL
	 GWgemPN4WUHqzZnlZEl6TDNIIHNBGDHYQ8Gv4iLP0HLcA7n567LeQlkkrEkeOp4Zwwn5p
	 YW0OJa6az0QkQbH6v2gE0JrYZNNVDoCgPTvxqFgMtYy/q25Rt+tOXxRnWcOpZ23WJe321
	 9bV/WO/dsMI/OsGucHUXaOisdgB7uzU8MM/L4B4RgV9Z0F1qJbqmhlKdYEIAga7p8T+3B
	 F2yFwsvXB9Xxt0PqTrhFHMxEnEQcvOPWCAaaPjotRxEOatAXsgbVUzhrFlsTZG2yKuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lXq0vMbG8Y6vecIB3c5Zt8uIBsHQypoWJO70ilPNRlQ=;
	b=jdTM9JimR8WznafxQEJn+ewg8zav++VDMe7ibkJ7JMalTB42cxuMLJaTkGf6KIYi5o95
	 hMT7UFp8bKWjF3p93GhfgBBbAA4D+z7lLIE7MHpaE57lupSlnjej3ZUA24hNU5x8UzvFT
	 VWmzTBv2irXl/EuBc/PfQK6J067JMzEVV0QujMTet8zFL2tKq9cfxJKkrDo4Q4U6R8+AY
	 Jlx77xSvvYGOvDlLmlMz93ihR7Z1ggiKL5ROc4BogPsAWhtm9rz+S7prkblgqNiQanhlu
	 mRPmDt8qVrb0VhZrDWAsdrnz4PAklGL1iMTMoFV7ZR52Wl7rXZ8/LejjQq+f0xkqeBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TjIVHkX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AC4606A31D;
	Wed, 16 Dec 2026 16:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TjIVHkX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494A11F00936;
	Wed, 16 Dec 2026 16:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436936;
	bh=lXq0vMbG8Y6vecIB3c5Zt8uIBsHQypoWJO70ilPNRlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TjIVHkX6GY8T3KLFOT+npYr99yNJkfMN2445Z4yX3U60elfL/Dc5zHB7OY3DQu5B+
	 izJbalk6CVl0QyU0QXqtMupGD05A620EfAPE0BV3RYnXIKUnnUl5fte1sDyqvMGOHv
	 4JtSQ92eIhQ9b9xawr7eG/aqJRRFPF/hZAK2fJuQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 112/986] net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
Date: Wed, 16 Dec 2026 15:39:31 +0100
Message-ID: <20261216145332.302922147@linuxfoundation.org>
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
index f88642c2be382..5314d5f18569b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -783,7 +783,7 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	struct mlx5e_umr_wqe *umr_wqe;
 	u32 offset; /* 17-bit value with MTT. */
 	bool sync_locked;
-	u16 pi;
+	u16 pc, pi;
 	int err;
 	int i;
 
@@ -794,6 +794,7 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	}
 
 	sync_locked = mlx5e_icosq_sync_lock(sq);
+	pc = sq->pc;
 	pi = mlx5e_icosq_get_next_pi(sq, rq->mpwqe.umr_wqebbs);
 	umr_wqe = mlx5_wq_cyc_get_wqe(wq, pi);
 	memcpy(umr_wqe, &rq->mpwqe.umr_wqe, sizeof(struct mlx5e_umr_wqe));
@@ -848,6 +849,10 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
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



