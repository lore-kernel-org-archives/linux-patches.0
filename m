Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440836;
	b=BjgnmsQqndbFCvlQFQmsN5yjro0ktb62l5dVMEONHGUq57nw9BBdWnjUv4DrxfhqFe5V
	 xMrUH0xt1bsiEKs8JJMDoSVjN1/5TzNngdLFPbAuHfNdxNiXVlOsy8kJ3K8XHBvo9ZEuw
	 2LaRru/IyKM3jPGeNaKCBig0n9mM+UNY5km2JFuhjBYG0uGRMUmOPSJQFPRYSTj6sZr1/
	 QXXPUGlkf2FnkhnBUzum7edgVT6O9RU9vFrXn/e4deYfPFlIUPZN+9yioXV+2BXfbCzxU
	 mFSBSHQEBXDg5pjgl+FFhIyEGiofc7Nv0CgqXFgV8K2wahy3qa8dUZ5X6b8NHBxGlcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n81CGH5oZeCptbByfSIzr0eIk153OoJZ5OpbOedGofg=;
	b=mljc2ym75Tk9jfgW35PLlSN/Tse3BYgP1u5wvAavFCF70cpXNTbmmGKEzYwQoopVwMmX
	 nNsi0eBv36deAGReB4tkHrQYwwhfuUM5oOYTeC2+tny/BHVqoTnSoULZEd5ZkQ1ZMBsjF
	 OMxmhcQlo5TpoTUSX0GVOWYC+EzYEtm8UxcTOqUA4u7uMcCx5BPXRUT2PDk4Ei+K5VeWv
	 IRuzxbAeoRYdrVNJhSlPX4W9vjibNxQhAet2AiOmGqJE/To1f/BIzT7Vnia+mj2a2rj3n
	 kZjDJR8oxyRpQqlCy8ir4mw7bWOrb1pzmTSI1+gZHWgoCLXRUTFK9Ty0l15YYGz7Usw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KwNfnOcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F10606A321;
	Wed, 16 Dec 2026 17:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KwNfnOcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A720F1F01562;
	Wed, 16 Dec 2026 17:07:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440836;
	bh=n81CGH5oZeCptbByfSIzr0eIk153OoJZ5OpbOedGofg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KwNfnOcTnm7PsE2P9GKXg+O9yrROaAcLGjG/1a7YkM85y0DOAxXlDYCO8gbHDh3iB
	 SR2RwXZs2h6QW9sZVUEdf7CibKpG7Toi+5pZGaWXELec5CfUXCmtKg8aBXmKq2BLho
	 YbW8Sw0yG8yKsAH19+w5WLimHu079wtrgGxt62G8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 209/747] RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
Date: Wed, 16 Dec 2026 15:44:39 +0100
Message-ID: <20261216145311.456296397@linuxfoundation.org>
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

From: Jacob Moroni <jmoroni@google.com>

[ Upstream commit a7ff66ebcb81abf65967513cc51788e5bdb32a92 ]

During rereg_mr, the umem is released in various failure cases
but mmr->umem was left pointing to a freed umem, so it could end
up getting double-freed when the MR is finally deregistered, or
cause a UAF in ib_umem_check_rereg() if another rereg_mr attempt
is made.

Fix this by setting mmr->umem to NULL after ib_umem_release().

Additionally, when mlx4_mr_rereg_mem_write() fails, mtt.order is
left set but with an invalid offset, so during dereg,
mlx4_mtt_cleanup() ends up freeing an MTT range that was never
allocated. Fix this by resetting mtt.order to -1 in that path.

Fixes: 9376932d0c26 ("IB/mlx4_ib: Add support for user MR re-registration")
Signed-off-by: Jacob Moroni <jmoroni@google.com>
Link: https://patch.msgid.link/20261029132740.1169950-1-jmoroni@google.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx4/mr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/infiniband/hw/mlx4/mr.c b/drivers/infiniband/hw/mlx4/mr.c
index 1f2f924b5c30e..c8db4365269ae 100644
--- a/drivers/infiniband/hw/mlx4/mr.c
+++ b/drivers/infiniband/hw/mlx4/mr.c
@@ -526,6 +526,8 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 					      *pmpt_entry);
 		if (err) {
 			ib_umem_release(mmr->umem);
+			mmr->mmr.mtt.order = -1;
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 		mmr->mmr.iova       = virt_addr;
@@ -535,6 +537,7 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 		if (err) {
 			mlx4_mr_rereg_mem_cleanup(dev->dev, &mmr->mmr);
 			ib_umem_release(mmr->umem);
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 	}
-- 
2.53.0



