Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440783;
	b=nksDerAR/6rGELekm7WThOmT4BKC/+38I/eOdOScfNRiA/dcWQQ22OjEgCxOjq+UB7UY
	 +heo1Ay6uAoIDvKKVZKBYN17HimXbaPTzY5LDNh9EEaG5uKQA/lQbnJ03cNnQdoOGKGuu
	 7hSK3h80Ii5CSS7RaIrs00NjZDbZ/zQogl5MZ04XlUlrthm2I35VP1TPo40nkRdjuZB2s
	 02U39IOKWOntAy5trUMBB2t4VHT8RDXoAy6cBTqrlczRaaVNEI3aEeYDVrPb0MM7+DZ66
	 mSr5JygD1P/Bti86vgiQtLSikJ5f3VKWglxPsQ8wh4ES4rNlt06t2udOtjfgB8Q7k4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f9TuoxRaseRlA1k3lTl1FoU6/RUri2LhsSGzgcOxIvQ=;
	b=hh8DufKgy2Vrp0JYNbZtbJpJZrw21yRBnaxGeJfxYrI0MsO4NOcAIrMzU8jIahVFlyVh
	 63gzDoS3BLkq/cacScLU0La8wHUcwHT8ALJlLdxt1+Aosy1G3pEbB+5926aSWhO1PsBiM
	 lsvDRZO6zWmDhqJk+MiAEQ5JpebILiTD2SjMQ/oGwbWiGPhW64cfI+RRkjFVmeU0S+pxY
	 9WYb/kYxcNL7FVFx+KUPOwy/Lx7bee9Ht2QoefIDv9hLChNMIyt9//f7S//Zc67MTz83V
	 eZJZMnUESf1eVidLuPMo5scR7YSoQTquN4Jfk2kjmEngUHfKK9IgfbsJbq9lo+zJtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVNqBu75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD00606A324;
	Wed, 16 Dec 2026 17:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sVNqBu75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 935C11F01569;
	Wed, 16 Dec 2026 17:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440783;
	bh=f9TuoxRaseRlA1k3lTl1FoU6/RUri2LhsSGzgcOxIvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sVNqBu75fe7t27/6c/nwgxCYwwIkallflxyn9nL4hzfj53TpR8z9ZeODpe0IokFuH
	 uZ3p8aXLjFUq0m/LRPcgrW99QzpJp0LY28XezQt1armt80NFs6cbL77rW6Wivec6F+
	 vnf9/wAKItzgv7CLh+XppASuLzPMyHH2mRU+jnfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 192/747] btrfs: zoned: fix possible race for reserved_active_zones
Date: Wed, 16 Dec 2026 15:44:22 +0100
Message-ID: <20261216145310.890540451@linuxfoundation.org>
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

From: Johannes Thumshirn <johannes.thumshirn@wdc.com>

[ Upstream commit e595d77ef1be9562b2aab7f8aeccf03df91fbe26 ]

In call_zone_finish() the counter for reserved active zones is
incremented without holding the per filesystem zone_active_bgs_lock
potentially leading to a race for the active zone count.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index cf95d3be20778..7a0420bc69ab6 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2469,6 +2469,7 @@ static void wait_eb_writebacks(struct btrfs_block_group *block_group)
 static int call_zone_finish(struct btrfs_block_group *block_group,
 			    struct btrfs_io_stripe *stripe)
 {
+	struct btrfs_fs_info *fs_info = block_group->fs_info;
 	struct btrfs_device *device = stripe->dev;
 	const u64 physical = stripe->physical;
 	struct btrfs_zoned_device_info *zinfo = device->zone_info;
@@ -2494,9 +2495,11 @@ static int call_zone_finish(struct btrfs_block_group *block_group,
 			return ret;
 	}
 
+	spin_lock(&fs_info->zone_active_bgs_lock);
 	cleared = btrfs_dev_clear_active_zone(device, physical);
 	if (!(block_group->flags & BTRFS_BLOCK_GROUP_DATA) && cleared)
 		zinfo->reserved_active_zones++;
+	spin_unlock(&fs_info->zone_active_bgs_lock);
 
 	return 0;
 }
-- 
2.53.0



