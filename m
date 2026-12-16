Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444564;
	b=xfVJM7D3XGTKGEkf/41/swFnW/rxOrd/3em7K7lKkaOsH0EwvLYk6HrYiadQ34d5Nj8j
	 IoGOOuFocVcmv7zqZ07uRhi3KhyqbFd/TzzRaxD7JHerOrbID0oC/XNhFyWX8p+I8AC6z
	 pW/KLT8XtXn2YK19ev9ZAS6AsPOwdphM/+qBMDhSXRBNaRanYWPO0rJfSaaiH2oFEj1bh
	 mPUuic1A18xKSuUmJF+GS9u5/n5aqI+CsK9MEUumz1ims0p/oJpQoL+NA8CknkVBmh2oY
	 B4KhblErxZHkJ6q7FKpYk4CKNReTGcIk7cubCXPN4F70ERT9THv+yWsxaTwrGJx/xKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9m9GG/7Y1RhsEJ1yZMc/0Qn4o8OZQ/HtOyRRsg6lQto=;
	b=tB+2R0QvGiGnAlFFtxo4Oj5+IqrE6WcOBY8qE4aCsMnzIkKdwkdoWUPZPZZ7Qog+TpXl
	 qnDevHHM8Y6iu37LRutekRIrnwtbzWXKyaVj2j+6uNPqik58qWAg9pmey+ePFg9jErRip
	 kpp1bHzI7l61D9z7bUtv/yDuoVS+7oBe01v+9xQwPrLPr/2abEAFLu1fEXKpOUJHUj19b
	 JqA7kWm7TGVrZWKHd9UE0HLiSYhDGlexVlZ3iX+ehqEcGM/hgSiggtdzk/5/Ro/4N7V7f
	 XMw7egZYsB9v++AOYAt54WDJJ6KvGqzZdPNVm8OoENj92fOp+zN7d/i2A7pancIs4Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ack13UR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659D7606A68F;
	Wed, 16 Dec 2026 18:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ack13UR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84EE1F00936;
	Wed, 16 Dec 2026 18:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444564;
	bh=9m9GG/7Y1RhsEJ1yZMc/0Qn4o8OZQ/HtOyRRsg6lQto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ack13UR19z8lSy8HsDQ+QREdP9NLrMbUcXDo0WsEqY2Aqe0+fdvXua9Dhq7qpMIY1
	 C0m+rjMCtkHdIC/1bnS7sDJSJUcMoQiWOr4bw5Mym7goPt4wxWxFN9hkZzOt8/yvW/
	 Ku7YwtGu/7w7YnE+WE0JJpcaN6tLLUhde9UH8mP0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 152/540] RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
Date: Wed, 16 Dec 2026 15:46:49 +0100
Message-ID: <20261216145250.379231857@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index db3cd0a9c7ec8..5b3b3e28bd834 100644
--- a/drivers/infiniband/hw/mlx4/mr.c
+++ b/drivers/infiniband/hw/mlx4/mr.c
@@ -522,6 +522,8 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 					      *pmpt_entry);
 		if (err) {
 			ib_umem_release(mmr->umem);
+			mmr->mmr.mtt.order = -1;
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 		mmr->mmr.iova       = virt_addr;
@@ -531,6 +533,7 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 		if (err) {
 			mlx4_mr_rereg_mem_cleanup(dev->dev, &mmr->mmr);
 			ib_umem_release(mmr->umem);
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 	}
-- 
2.53.0



