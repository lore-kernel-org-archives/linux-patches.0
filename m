Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433133;
	b=XOOcax9MqSTyKVMiRXoYuctWyWsRyw6Qc0s/3eWV6zTMhJsljwuWYgMOwbEeK/f5+D0y
	 ooDesQdU5s2V8H3ibN0c++PMjghyS09PiQEc3D7SZByQGF8px0CaYoIUfcU+j0A6uXxgQ
	 hEpQxQwVxsN2yKpVOKhiSDN63r78a/M3jeLi1DO9bpPhn4uIDx3dOuT/sTbMhMEcxVWbv
	 fxhdEHv85/c9m938kclMdjx5fJQMcVZgUx/kw5E+f2YPES9nk5E6xPAYHW2riFGyVxUcC
	 /bt6VBcSZCyk+udtj7DC00vCODC+lnzSEiWRC3Wmc4Cj3UOeI9gG801cEyHrlgHvzIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/vPvSFYYtJzFl384sEPlV965pCuuAaHhk770WzQtGpo=;
	b=4Y7NC9BMbyBCCHMJxnxK5zdQROApHJ+Bw0fNMeDjoPhPLzCqGRfwBm2OIGeMbTuoaV08
	 80JQchn5BpVtw9FFw1Ab/TnAaZ5lJw9c4iWzoHVVcJaPxD4z0atu0La8wbxNiC3ly10ew
	 ffwJuRPet5/veKKcTLdeIVbKEy73Qr+LnmPOuhnP3nshaTCk0+RbYzSEo3PGhA1KqeJ3V
	 1hgdqCWW8/tXP7YcR/AzrpmNuWFTxEoJcVaBKOugXX1mC7DV21e6IVtYhEJF7d0pReO3t
	 /6wch3UoJi8/cwEN1GxJUKGdnV5FbR9pUMqXstq5EHi4ceZBHrrAQHTQxRTt5lrRfrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPSgilrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733C9606A320;
	Wed, 16 Dec 2026 14:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPSgilrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD1B1F00936;
	Wed, 16 Dec 2026 14:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433133;
	bh=/vPvSFYYtJzFl384sEPlV965pCuuAaHhk770WzQtGpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPSgilrVUfczDL2PJBEM6rbAzdGrINJaUDspNJK7LQ1jykCPQUe5IU5nKYu2oEqoM
	 gU1lQT1YYE7tgR1imA7MDMdbxhGhR/jAJwrkW4LOvHdZiNL3QdXb7m7acWJrMKBq6g
	 fdfgf47VeCBPKS5NQn0lZEFhdU2aTkQB4iMig7q4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0096/1124] net/mlx5e: RX, Drop ICOSQ padding NOPs on UMR allocation failure
Date: Wed, 16 Dec 2026 15:37:17 +0100
Message-ID: <20261216145345.036747464@linuxfoundation.org>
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
index ffcb6ec760a57..ec1d7409a0640 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -651,11 +651,12 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
 	struct mlx5e_umr_wqe *umr_wqe;
 	u32 offset; /* 17-bit value with MTT. */
 	bool sync_locked;
-	u16 pi;
+	u16 pc, pi;
 	int err;
 	int i;
 
 	sync_locked = mlx5e_icosq_sync_lock(sq);
+	pc = sq->pc;
 	pi = mlx5e_icosq_get_next_pi(sq, rq->mpwqe.umr_wqebbs);
 	umr_wqe = mlx5_wq_cyc_get_wqe(wq, pi);
 	memcpy(umr_wqe, &rq->mpwqe.umr_wqe, sizeof(struct mlx5e_umr_wqe));
@@ -710,6 +711,10 @@ static int mlx5e_alloc_rx_mpwqe(struct mlx5e_rq *rq, u16 ix)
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



