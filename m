Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441688;
	b=tMR08KzD+9qTEHrVc3eosUtS0gXX9HWLGz8h+OM70FUEJOtnuTOZYF16nqZwDZ+5QYym
	 Nx6+BoJ+nD/tqPBq7PgVSaunDXyHw26T3ASMbbzkF01Mo9NZ97U3E6y7VjgacG4d8lWO3
	 nIB+Rr0479YNfYtjgPxFZuJZm+B9TlDZKkKI6Mr3Mu4k/ov/UTZw4bhQA7lCRDBw02eIx
	 qZuNPu7HAAKHyC1m/xpHm/ylhemKGdeWT+WGTDpEK0hBkASRUUkhZHAKU04yhuEWVqIpy
	 GksmgY3SYnQBb/0xHr8VtsxvmM2XEPkvV+GGprL+ZpOeYfjT3xm2eKd44hwn2fwHUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jKxLN1FOjfv5xKI9fHRnKrqZhRnxemmonFk9iNdONk8=;
	b=WvApjzbNYtZN3mnE89TyXKdrVBMn3PFjmoKsQ4XAQki8m0GzsAoJtefVETZHFeqdzZx/
	 q1TMDFDjBmWaDz5q6dUx6Y4G/AXxDJ3cNdm9NtM8uv+DqUXHouMtQLYjmZrRs5Ju0AsMo
	 qfcK5ubmQrGYX8VuspRMCH81t35Ib7KNw9n7neN7fNtKjE4iA2/lKcLB1ZvDvN9sZfapq
	 UrFDoyoopRHklDmSIpW65F6KYd7hGMvvRvlaxPHUrO7yqbNVN6cQttyMq6qHhZ6AUtXuu
	 XsVL1fSEU1yHE08yyOxlm0W1MN1AG/XgUPS6ffCk61f0a3BBGhgEehAGPJKXj5y9sKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y8LvnB9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33629606A31D;
	Wed, 16 Dec 2026 17:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y8LvnB9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8811F00936;
	Wed, 16 Dec 2026 17:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441687;
	bh=jKxLN1FOjfv5xKI9fHRnKrqZhRnxemmonFk9iNdONk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y8LvnB9nK3sJRw1SdS+EHWm6FhF2BJu2RrkCfBRxPfzKJucS5YB4SQhKPJaI7ak+U
	 SzNy63m+s6eB4/YCQmpl6d/zJd7CnHDvkMQzo/T1d/WAJTVfbHXTmvWIxYOaRZVO9q
	 3sSezMUaCoTJCyPemlx5FMBMd4+34LZ2mSgqMJEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Mark Korenberg <socketpair@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 465/747] btrfs: zoned: finish the zones of a relocated block group
Date: Wed, 16 Dec 2026 15:48:55 +0100
Message-ID: <20261216145318.628625303@linuxfoundation.org>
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

From: Mark Korenberg <socketpair@gmail.com>

[ Upstream commit 8c3d1c20617ed449290075db7ad09bde0059b80c ]

btrfs_relocate_block_group() ignores -EAGAIN from btrfs_zone_finish().
A metadata or system block group with tree blocks not written yet, or
the data relocation block group, is then relocated and removed with its
zone still active: it stays on zone_active_bgs and its share of
reserved_active_zones is never given back. Repeated balances drive the
reservation negative, which ends in -ENOSPC and lost data in writeback
(see the next patch).

Finish the zone in btrfs_relocate_chunk_finish() before removing the
block group. Nothing is left to write in it by then: it is read-only
and empty, and relocate_block_group() has committed the transaction.
So only wait for extent buffer writeback and finish it as fully
written. Taking it read-only again, as btrfs_zone_finish() does, can
allocate a system chunk under ro_block_group_mutex for a system block
group and take the mutex again to finish another block group. If
finishing fails, warn and remove the block group as before.

Fixes: 7ae9bd18032e ("btrfs: zoned: finish relocating block group")
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Mark Korenberg <socketpair@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Moved the call from btrfs_relocate_chunk_finish() to btrfs_relocate_chunk() using block_group instead of bg. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/volumes.c |  1 +
 fs/btrfs/zoned.c   | 37 +++++++++++++++++++++++++++++++++++++
 fs/btrfs/zoned.h   |  3 +++
 3 files changed, 41 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index 8b210ba3eb642..ff91fd94caad2 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3598,6 +3598,7 @@ int btrfs_relocate_chunk(struct btrfs_fs_info *fs_info, u64 chunk_offset)
 		return -ENOENT;
 	btrfs_discard_cancel_work(&fs_info->discard_ctl, block_group);
 	length = block_group->length;
+	btrfs_zone_finish_relocated(block_group);
 	btrfs_put_block_group(block_group);
 
 	/*
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 5f89d8770c02f..b63f18fd6da0b 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2619,6 +2619,43 @@ int btrfs_zone_finish(struct btrfs_block_group *block_group)
 	return do_zone_finish(block_group, false);
 }
 
+/*
+ * Finish the zones of a block group emptied by relocation, before removing it.
+ *
+ * btrfs_relocate_block_group() tries this before relocating, but gets -EAGAIN
+ * while tree blocks allocated in the block group are not written yet, and for
+ * the data relocation block group. If the block group is then removed with its
+ * zones still active, it stays on fs_info->zone_active_bgs and, for metadata
+ * and system, its share of reserved_active_zones is never given back. After a
+ * few balances the reservation is negative and data writeback fails with
+ * -ENOSPC.
+ *
+ * Here nothing is left to write: the block group is read-only and empty,
+ * relocation waited for its reservations and ordered extents, and
+ * relocate_block_group() committed the transaction. So only wait for extent
+ * buffer writeback and finish it as fully written. do_zone_finish(bg, false)
+ * would take it read-only again, which for a system block group can allocate
+ * a system chunk under ro_block_group_mutex and finish another block group to
+ * activate it, taking the mutex again.
+ */
+void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group)
+{
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
+	int ret;
+
+	if (!btrfs_is_zoned(fs_info))
+		return;
+
+	if (block_group->flags & (BTRFS_BLOCK_GROUP_METADATA | BTRFS_BLOCK_GROUP_SYSTEM))
+		wait_eb_writebacks(block_group);
+
+	ret = do_zone_finish(block_group, true);
+	if (ret)
+		btrfs_warn(fs_info,
+			   "failed to finish zones of relocated block group %llu: %d",
+			   block_group->start, ret);
+}
+
 bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
 {
 	struct btrfs_fs_info *fs_info = fs_devices->fs_info;
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 83733f2983504..95a6f4323dc18 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -86,6 +86,7 @@ int btrfs_sync_zone_write_pointer(struct btrfs_device *tgt_dev, u64 logical,
 				  u64 physical_start, u64 physical_pos);
 bool btrfs_zone_activate(struct btrfs_block_group *block_group);
 int btrfs_zone_finish(struct btrfs_block_group *block_group);
+void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group);
 bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags);
 int btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical,
 			     u64 length);
@@ -229,6 +230,8 @@ static inline int btrfs_zone_finish(struct btrfs_block_group *block_group)
 	return 0;
 }
 
+static inline void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group) { }
+
 static inline bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices,
 					   u64 flags)
 {
-- 
2.53.0



