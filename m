Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917501;
	b=q7xroJp9hr0m/6zDIB6T8KuCfneaLJToSY/4JRWOgGCFYnfPjwI7n+V09xC0ZkVng+9T
	 Cm4iOe6c9I8rym/FtMODjsPvZPIopjOYkdyKJXhclik6KpXhZk9T5s8MGfM5TnGXeDCsI
	 epIV1J1qVXFWx/PyW2MU6EiYyMj9Q/ZrWI0VLmKCbc6aJP4WkhcPOCaN/C24gelIgPRSb
	 Lng9GXTM0l64A7OKcPGZZDqovT1hzdaS+oV5D+evdjSRsuvGX/+pPlSU/nqH74TSO7whk
	 rmLcSMYMQ7lcycgpzvRZc/4cR/vhwQHwOAF19P5Rw34pJn5LUqSPndITSrqOWnPqLKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917501;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=euxAXtH41eRQBSgLOc0JnY7D5+QjhERx3w6eREOeth8=;
	b=IE6+7fQWPerili52iPTCV1Of5mvPixlbDfm3G5hfjF0OmrebepkLg4h8qU/Bp4eygOt0
	 kQl1KfFWwumbncVq+3/8+4NE9MSZUS9bxff/YwNbmprrADvD7UWEys3giNAy3dwS+m+aD
	 4unLP92ga4B5huyuvdhtBA9pY8e8rTP+l7e496jxT22H6vnCDftUvp6RalmwVz5ugmyuY
	 XKHw5YN7/AxcKw0f2iNCAGEADvB1cJCRTsFXRuiC0xSSgucCN9kfXMuo4lF4uGzAGjX74
	 RYcICMKBw4Mx8Jn0sIGHoNT5n1K6xm2tk32pzvb8mYz5AWBNM2tR6WCtWKQ6R5ojVOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0VWT1R8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385D3606A336;
	Thu, 10 Dec 2026 15:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e0VWT1R8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D4951F00A07;
	Thu, 10 Dec 2026 15:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917500;
	bh=euxAXtH41eRQBSgLOc0JnY7D5+QjhERx3w6eREOeth8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e0VWT1R8W3GUaEaiS588rxakFGNvnejrrVyIl8VapK+K0NLP9jGxlKZZ4ZRI6jejG
	 LgYmgsDm9EQAzsjyakPttzGgBtsCnJ6QEjiefguXXsSyiWHXCgDaK5S03yNycuM4Mp
	 CCHaaq3OIO+pnB7Q9mhQiTPB2vgplNXLANks7BFw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 252/443] btrfs: zoned: dont wait for ordered extents in do_zone_finish()
Date: Thu, 10 Dec 2026 14:37:35 +0100
Message-ID: <20261210134026.819805858@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit bcad7df05237382237ad1517411721d839174009 ]

do_zone_finish() calls btrfs_wait_ordered_roots(), which holds
fs_info->ordered_operations_mutex while waiting for writeback. It can be
reached from writeback itself:

  cow_file_range()
  `-> btrfs_reserve_extent()
    `-> find_free_extent()
      `-> btrfs_zone_finish_one_bg()
        `-> do_zone_finish()

If another task holds the mutex and waits for that writeback, this
deadlocks.

In general, we want to ensure all writes in the block group to
complete before finishing the zone, as relocation does. However, the
current callers do not need the wait (or cannot wait) in do_zone_finish():

- Relocation already waits for reservations and ordered extents itself
  before calling btrfs_zone_finish().
- btrfs_delete_unused_bgs() checks that ->reserved is zero and sets the
  block group read-only while holding groups_sem, so there can be no
  in-flight data write.
- btrfs_zone_finish_one_bg() is called from the allocation path and
  cannot wait.

Dropping the wait is still safe. Once the block group is read-only,
->reserved can only drop, and for data it only drops after the ordered
extent's I/O has completed. So if ->reserved is zero, no data write is
left in flight. If it is non-zero, do_zone_finish() returns -EAGAIN,
which all callers handle.

This makes btrfs_zone_finish_one_bg() fail with -EAGAIN when it races
with an allocation in the selected block group.

Fixes: 393f646e34c1 ("btrfs: zoned: finish least available block group on data bg allocation")
Reviewed-by: Naohiro Aota <naohiro.aota@wdc.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Dropped the btrfs_wait_ordered_roots() call using this tree's 4-argument form (range_start, range_len) instead of upstream's 3-argument form. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index ce87fc19dbd72..bf101bcd172e9 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2033,10 +2033,10 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 
 		/* Ensure all writes in this block group finish */
 		btrfs_wait_block_group_reservations(block_group);
-		/* No need to wait for NOCOW writers. Zoned mode does not allow that */
-		btrfs_wait_ordered_roots(fs_info, U64_MAX, block_group->start,
-					 block_group->length);
-		/* Wait for extent buffers to be written. */
+		/*
+		 * No need to wait for NOCOW writers, as zoned mode does not
+		 * allow that, only wait for extent buffers to be written.
+		 */
 		if (is_metadata)
 			wait_eb_writebacks(block_group);
 
-- 
2.53.0



