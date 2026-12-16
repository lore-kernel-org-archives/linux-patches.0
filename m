Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433412;
	b=zCWDOs524snPy00nGPb7tlc7RWdb5oIhb6P8zPyHfn1QIC9QDUBvejpg/VpSWvzTu8Z8
	 TFHYpAHaEH7Nk1Gp7SinlcPyAvh33BddU4jg91TRSSReylwaZffvfrVGo52KCoyjBvVjW
	 vkSttrGKVuxyVzu7N3MMm3Ck0icrHXc2BPNkBFGgzQobzrRZMqvHcZbLTNEF/2uyAIY4F
	 WIApY/mE/DTXecQ3ImgPrx/QPuSZ5d3loz0MsuzLpM1sw49NAatajh8pY7L4NrROvjuGv
	 rI+KyQL2OGKcCTxL9GNZR+p+mG96d/EAq9hj/qo65iFh5vj8XaeMKCzWTPZAHIP0esA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wvm7hvfhRPTHmvThvUfanBVV3MeoSQsdMCA1EQEn1jw=;
	b=zbMpMXQ54fwT8xzGGEiuFP1deuJmiZqI6Hk3Ox3tY8IoCT8fNm6VznALpvKGymvAa5Pg
	 iseqCmGD1nFejo7a/XVLQijFBE405keIVmtE28mz43zlKERn/+zoacvoX6PqwRjTILo91
	 v7nJOEd/ckqvDaof9qYZXwpEBLzsi8/dqhv/98JK6UZSxDktCwNazolUdVM+U1pjiWny/
	 5DAdyEXKzQQahTB7C3GRLvdfivTBWHc6d3p6ABYSWBxfXSIuMGQzlmCAwAEhJStx0N9oR
	 vJ3YeJ6yTBPh9YjvX+DLiVoBHcCq0dxRloi8TytxrsWuZKw57T25dNGPgtwXks7D6Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zbmTQ19T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C117606A31D;
	Wed, 16 Dec 2026 15:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zbmTQ19T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BECAF1F00936;
	Wed, 16 Dec 2026 15:03:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433412;
	bh=wvm7hvfhRPTHmvThvUfanBVV3MeoSQsdMCA1EQEn1jw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zbmTQ19TJKKIhjHFwelkvyorKNtRPQpoek72J0A2HgoKOT+zqayD1pJ1S6OO7dKcF
	 c8IrPK+sNN5LWDG1b5ApIjiaGpKBIdtjM0PpzRWGL2rxuERsQfw+fEhPnnINKOtVUx
	 1InjpBSd9knjKweszAIzpfXPZZGeRSHD6H2kiW5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0194/1124] RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
Date: Wed, 16 Dec 2026 15:38:55 +0100
Message-ID: <20261216145347.399469056@linuxfoundation.org>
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
index a6b4abce1bfef..e7f524c28f1e0 100644
--- a/drivers/infiniband/hw/mlx4/mr.c
+++ b/drivers/infiniband/hw/mlx4/mr.c
@@ -268,6 +268,8 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 					      *pmpt_entry);
 		if (err) {
 			ib_umem_release(mmr->umem);
+			mmr->mmr.mtt.order = -1;
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 		mmr->mmr.iova       = virt_addr;
@@ -277,6 +279,7 @@ struct ib_mr *mlx4_ib_rereg_user_mr(struct ib_mr *mr, int flags, u64 start,
 		if (err) {
 			mlx4_mr_rereg_mem_cleanup(dev->dev, &mmr->mmr);
 			ib_umem_release(mmr->umem);
+			mmr->umem = NULL;
 			goto release_mpt_entry;
 		}
 	}
-- 
2.53.0



