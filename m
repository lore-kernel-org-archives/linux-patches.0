Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438017;
	b=V/fpXYeZPzXMyjUoj1HyVLvw2rwj2bgRm0cFZaXnvBEYNLDF4XsDMYTWEpslTUKRaiyA
	 t4czLKrqsnrf48Gcsu1sUzxS5xSnOELrv9hVzWxyr6NVg/1exx2xG8RLM3G0Qkr17ODBV
	 NdCzg8nqw8CnL+7FSdh+QeApmW/cqP5ccPjxmJwNyprxLLe9+w24Pxb2pfuNJkH6pNWxc
	 Sy3hhmEOehKruxsHOAFq0i+/gx+j6I50UX7d1ynctqu6NiO4WkkvIpLd7buDpntXX1/y/
	 fDv2AA2e85tRlhErp5Rrh+3prV2mfxce/xmHz7jUN/Vm/BevFfagWWe7zIBL32lcI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QitahfrYzOtc0L4QM68FooN945jFSvlOZDd749KSa9E=;
	b=nE+AS4fsCt79UDyaBeUJIC5bbn4x438tAU2odD8ywpMKjnY0Q51Wpy2gMZOaerAe7ssZ
	 dyFcqGmgOGhxWS0MkfUz62A4+mcvSeP+MJrlMRYQsgl8b2HBINr5cT7jr8vM+IQi40luw
	 SLaoC+NrE9aH7IlgKTX4ObIN2B9NriQ6OngK+3tifFfsa8ZxVXB/eAQwRHPrVnw1yPLcJ
	 j2w06J7Ir9BVAxSdo/LbtGvpaEH65UhEIzM49eDD50IQpXjarzZ8bxRddJ/LV1I2A72od
	 Xd+j0xL7sSEiQB+kSy8ptR2rTFpq6oAuvr54wBNxCovlSNd0ga/mLJ9aItWOoaxy5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEEwD1pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812EF606A321;
	Wed, 16 Dec 2026 16:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WEEwD1pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F3F1F01562;
	Wed, 16 Dec 2026 16:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438017;
	bh=QitahfrYzOtc0L4QM68FooN945jFSvlOZDd749KSa9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WEEwD1pl8HGlkLelfPrkDl5gVfa1XPyjZGsCEIgmpvdyRLbQQt4uqyb0tFpkAQ3qJ
	 /GRqyzTcLe0xXu/9V54If7b6kh114Y3TBkv4SZ7DRAFO7laKBSmbfqNj5rjIKcvUFB
	 JMkOt8unjxxkPpZdkvsGjVvIexSecqoqQMX0DnPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jacob Moroni <jmoroni@google.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 193/986] RDMA/mlx4: Fix stale umem and MTT state after rereg_mr failures
Date: Wed, 16 Dec 2026 15:40:52 +0100
Message-ID: <20261216145334.118105539@linuxfoundation.org>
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
index 62485337aed6b..83ea7b76eb953 100644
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



