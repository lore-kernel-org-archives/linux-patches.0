Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916202;
	b=JCUwea4WlJKYrFakwx6BYkXaEQJYh/bUejKYfHY3XDwS/7bk8wvIKuLGpMXfj1+UYJv6
	 XSfHCxhFid0vL1CFjYisJWq+fVKBpGNdBCDDz0WVMxYHGkmYV5tu+MVhpItQQGA/uUZVs
	 kUTFqC9oBXtem3IUwecZ5fV/GSj7GACPe1LGowppmKdDT+NHCmioNpXZYqM0EolKJXut5
	 SisFyFYwSBIKEJyv21sRhqbZI3oK6OQXTtEd+ZNRoTIAJIcNVQBR5aQ7E+YYXNbaKCUCX
	 1iA8m4ES15qZK6nTUQpcSh7bbF5B1I2hM6FSnCDaZ/Lj2nhpnyYgz/SPQTK2CjmWxuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lqPxM//fKuwSvsgeWARIqNtAc12WUk5Wv8hfZ3Cc93k=;
	b=HgbZ55fqeS5zStGU8H3Gomgt0Af3ZL/8BMNSn/2AGqTxQf0DXMnUatr4SH7RKP2gJAzy
	 ZEB6l0Mqs+dFOBpRNu0mYBGygMsvKjSO3AY5ujzS4CsHpBqjo2p0ZiEoV5wItsNh3HIZ2
	 ypzYn/jbfaRnIF2sGFJly6e5fyzyazLBqyyyZea+lYPCi+hKQCjX1RHgvYpt32cmLnrRl
	 Qwfvf7JGrFwU2jhnFvp9iWBRhnyhsjMw/r1GZ8RhJpgmqBUPjf6ag8kB0o52pi5emoFie
	 ZpkpeH+QuNvL3fK47rCGG1LxEJaIEqGEgtoFgQaoiekoUh3YDEvXZY8C8KQ7RatfQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x6REvz9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14278606A31D;
	Thu, 10 Dec 2026 15:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x6REvz9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6955F1F0092B;
	Thu, 10 Dec 2026 15:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916201;
	bh=lqPxM//fKuwSvsgeWARIqNtAc12WUk5Wv8hfZ3Cc93k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x6REvz9H9lJwhZm3N7+cfFAPvVFFxLR0r6ZzMn3BO++4mLnGE96gCf94VGJuIxP4N
	 F6hKeSsad3FAm0XnM5wc8mpJ8Piw9331GF/2s+R/oy0x3wWdIkYLc2qEOlK/nO1M4U
	 q8ojSJXho3XDr03kZGARo9VN8og0aSidRVoP2HzQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 295/502] btrfs: zoned: dont wait for ordered extents in do_zone_finish()
Date: Thu, 10 Dec 2026 14:37:23 +0100
Message-ID: <20261210134030.997417641@linuxfoundation.org>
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
[ sashal: Adapted the btrfs_wait_ordered_roots() removal to the call that takes the block group's start and length. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index 26bc1da6e4ed6..50e36ac38e652 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2161,10 +2161,10 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 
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



