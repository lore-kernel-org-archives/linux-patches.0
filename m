Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915903;
	b=KI5YmVS8mQbtXBy30elqyNlLFS8Vjh8SUu0czUhtRbzISAddfGYhPhZEqLr9yP1SmaSY
	 1GOiHjxVU/r3yDh54mBwikLtTRcyznYbDFchDogRtkzVVvkijqevVCezUfC4N1UaFeTFP
	 GlRusIuT6TpEfS/RgmF+JIxIpKVLunsVS+yrPwsMsjvNIJc4GchtJYw1NauX0d/uGwXSg
	 z+pT62NsKbxZj1SYU809fpTUWaPne92oTU8cC8GVA9phkAuWIbXIrK8KCEg/FcpGee1R4
	 JI/kHKKXx9Eq1oFLJIvgfYJXD/LUk6Ulv6AvMYiZqZ7i0+nY4HbZEL1B5qMhT5JgeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915903;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VcWgevO945z8M1I9IK4rZ7IGIXaRnSngJVAEdo6dLVM=;
	b=brs97g64NaR4jfL9wcpHlhZX0JONOMs5Y/JMnxxXbK7ExQNwDL/y6Kqx90lWbaj3W+N3
	 rEPe+fq52CVOdUCz2iPXMlZU/4Aw0SC2Ftdi/ivnQ7VzmWa3uGl350ovohJnwl/fIfOEq
	 eiA72XYDgZlYs5ADyTekgGBYCpQlxYxZd1A3rFJy2ZqX6sIl/NtpNzLd/tM2Ue8u6nMPH
	 uoCytmXotASIcWabHxzCDNqaCd48mPe3VGtbEDjj9vMZU7foy/mYY2QlIe38hzqZHbA8S
	 i6rmA/22D/9lrPXsMmlcdbXNmbS1lBOeMmC/sS2uTKFWvumLTgBQ9W8ceXcI4URFOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S5KvqA3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953EF606A325;
	Thu, 10 Dec 2026 15:18:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S5KvqA3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EABF21F0092B;
	Thu, 10 Dec 2026 15:18:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915903;
	bh=VcWgevO945z8M1I9IK4rZ7IGIXaRnSngJVAEdo6dLVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S5KvqA3ifUbIGfTmQrK7zI1JMzB2Z1AndahzNSCbCYeGoZpeaMHMaq1Oim3+qXTJv
	 8lYCzIa8tNjofI5u70Sx89UOyMnwkLUGO4DMZ+ToME+b8LmG3WCG4gVt5xCe1wMHSd
	 A3PmI0BLLUi91rs3qBO6F9ms59j0Myjb42vSq+X0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jin Qi <jinvas@126.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 195/502] net/mlx5e: fix NULL pointer dereference in arfs_create_groups()
Date: Thu, 10 Dec 2026 14:35:43 +0100
Message-ID: <20261210134028.380846053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Jin Qi <jinvas@126.com>

[ Upstream commit 21a41535cf1730fb2dceed58d6fbd53f6d297f8a ]

arfs_create_groups() creates up to two flow groups in ft->g[], and
increments ft->num_groups for each group that was created successfully.
If creating the second group fails, the error path frees ft->g and sets
it to NULL, but leaves ft->num_groups at 1.

The only caller, arfs_create_table(), calls mlx5e_destroy_flow_table() on
the error path, which calls mlx5e_destroy_groups(). The latter walks
ft->g[] from ft->num_groups - 1 down to 0 and dereferences ft->g[0].
Since ft->g was freed and set to NULL, this is a NULL pointer
dereference, and the kernel oopses.

The same error path also leaks the flow group that was created
successfully before the failure, since ft->g is freed without the group
being destroyed.

Freeing ft->g here was added by commit 3c6d5189246f ("net/mlx5e: fix a
double-free in arfs_create_groups"). Before that commit, the group
failure path did not touch ft->g at all, so the caller destroyed the
flow groups that had been created and then freed the array. That
commit fixed a double free in the allocation failure path by freeing
ft->g here as well, and in doing so changed the group failure path
too.

Rather than also resetting ft->num_groups, leave the free of ft->g to
the caller: mlx5e_destroy_flow_table() frees ft->g exactly once, and
also destroys the flow groups that were created. This fixes the NULL
pointer dereference and the leak, while keeping the double free fixed.

The bug was hit on a virtual mlx5 device whose firmware answers host
mailbox commands. The device took longer than the firmware's own
timeout to answer one CREATE_FLOW_GROUP command, so the firmware
reported the command as failed even though the device had completed it.
The host then took the error path and oopsed:

  Oops [#1]
  epc : mlx5e_destroy_groups+0x38/0x6c
   ra : mlx5e_destroy_flow_table+0x10/0x30
  status: 0000000200000120 badaddr: 0000000000000000 cause: 000000000000000d

Note that the host oopses on any error returned by CREATE_FLOW_GROUP,
no matter where the error comes from, so the trigger is not specific to
that firmware.

The fix has not been tested: the patched kernel was not booted, only the
original crash was reproduced.

Fixes: 3c6d5189246f ("net/mlx5e: fix a double-free in arfs_create_groups")
Signed-off-by: Jin Qi <jinvas@126.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261124091455.1714-2-jinvas@126.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
index 415fec7763bd2..91821aa3c7e8e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_arfs.c
@@ -265,10 +265,8 @@ static int arfs_create_groups(struct mlx5e_flow_table *ft,
 		return -ENOMEM;
 
 	in = kvzalloc(inlen, GFP_KERNEL);
-	if (!in) {
-		err = -ENOMEM;
-		goto err_free_g;
-	}
+	if (!in)
+		return -ENOMEM;
 
 	mc = MLX5_ADDR_OF(create_flow_group_in, in, match_criteria);
 	outer_headers_c = MLX5_ADDR_OF(fte_match_param, mc,
@@ -338,9 +336,6 @@ static int arfs_create_groups(struct mlx5e_flow_table *ft,
 	ft->g[ft->num_groups] = NULL;
 err_free_in:
 	kvfree(in);
-err_free_g:
-	kfree(ft->g);
-	ft->g = NULL;
 	return err;
 }
 
-- 
2.53.0



