Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912109;
	b=nuPXo1lLX3LUsRohWR9EFNAzfeITYz4QPoRfCYJBjl6YUJCU7tx1qJRTsWWTUhoSmzUr
	 l07PKA6fyWcxHiBqMuz/tZj/DNdvfC9zl4K8Yiq7Y8qhgObCMb8hMpVIzXkhp0/NYjs3h
	 Cmlb5JkUnfv/SQgAM0XBdh0i8ZvuF2eDO+Ou0PnPKem+k7IoAs2ayE4YBG865d3DIqMqy
	 aN3y9pJbGxAJuMUIGNLesx+eTHw4Yno8rEWJ3/gE5d1N18YBd6xwpGDQTFVJ2iaSJlyTv
	 Ra9SXl6GlDvg6YKt3cUlUadD4AdhswM22CXDLKy8LvRp7XIkSeWqvyx3OwMiCNL/ogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0jXvzeylpj5giroOE/bkZ65NEzrAGjGmX9vSMGx7TKc=;
	b=1rVvYqTW18SVetlceYvyfVYBBhe0C6shgjoe73SxWgNr3Mgt4FRYQzyPF6oUxXkUfHCc
	 1Xsd4wJIztlCuCaY7L+SVgS2DXekl2RtFXLncpqTbyx++eMUrR/G3H/epw+3CYJ7yDcR5
	 JOqa4n+evjb+x9wQm2IHRMnXq/X7bL2t3P5xM9ZW0uXYkhItuAU8Kv5Y3MhwBgUvJJgke
	 8mMAYTnUrWATyb1eof/1UxAeZaRMGdMfKFIhYfbls5/mVVnsVbA8cAt13LG5kMiXPypvu
	 tz98y5qHjje+4tUeYWv7sKMekGutSsbo3/TYoVyjaVz/XfNkJ+o2rG5CRXPBAFmtb4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V9yyYu76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31049606A33A;
	Thu, 10 Dec 2026 14:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V9yyYu76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18B41F00A04;
	Thu, 10 Dec 2026 14:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912108;
	bh=0jXvzeylpj5giroOE/bkZ65NEzrAGjGmX9vSMGx7TKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V9yyYu76ugw/G61nFH/f8IjxG+UMrd81x4ZR890acL7xfJ1xNFTM6MlS3PqMu2205
	 xRKYVPArszhBFlvLwv2Zbtxa3bV7lDz8n9kfwlh9s2tYq+gp4yg9c14RkNzOQbUZvg
	 qYF9j3msbRQ80F1e6Jzx+CKSruVOucIjn3Zz+tSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Mark Korenberg <socketpair@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 198/588] btrfs: zoned: dont treat a negative zone reservation as free zones
Date: Thu, 10 Dec 2026 14:34:30 +0100
Message-ID: <20261210134037.224646853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Mark Korenberg <socketpair@gmail.com>

[ Upstream commit d459ee05a113f4d6abd2722ed0361a219bc6eaa5 ]

reserved_active_zones goes negative when more metadata and system block
groups are active than were reserved. btrfs_can_activate_zone() then
reports a free active zone for data even when none is left, so the
allocator neither finishes a zone nor waits for one. find_free_extent()
fails with -ENOSPC on a device with plenty of space and cow_file_range()
drops the dirty range; only the next fsync() or syncfs() reports it.

A negative reservation holds nothing back. Treat it as zero for data
block groups.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Mark Korenberg <socketpair@gmail.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 17 ++++++++++++-----
 fs/btrfs/zoned.h |  6 +++++-
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index a7f1a1b908641..e5af293dd74a9 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2431,12 +2431,13 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 		if (zinfo->max_active_zones == 0)
 			continue;
 
-		if (is_data)
-			reserved = zinfo->reserved_active_zones;
 		/*
-		 * For the data block group, leave active zones for one
-		 * metadata block group and one system block group.
+		 * For the data block group, leave the active zones reserved
+		 * for metadata, tree-log and system block groups. A negative
+		 * reservation holds nothing back, see btrfs_can_activate_zone().
 		 */
+		if (is_data)
+			reserved = max(zinfo->reserved_active_zones, 0);
 		if (atomic_read(&zinfo->active_zones_left) <= reserved) {
 			ret = false;
 			goto out_unlock;
@@ -2673,8 +2674,14 @@ bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
 			break;
 		}
 
+		/*
+		 * A negative reservation holds nothing back. Do not count it
+		 * as free zones: the check below would pass with no active
+		 * zone left, and the caller would allocate a chunk it cannot
+		 * activate instead of finishing a zone, then fail with -ENOSPC.
+		 */
 		if (flags & BTRFS_BLOCK_GROUP_DATA)
-			reserved = zinfo->reserved_active_zones;
+			reserved = max(zinfo->reserved_active_zones, 0);
 
 		switch (flags & BTRFS_BLOCK_GROUP_PROFILE_MASK) {
 		case 0: /* single */
diff --git a/fs/btrfs/zoned.h b/fs/btrfs/zoned.h
index 5cefdeb08b7b7..acb30c5597042 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -37,7 +37,11 @@ struct btrfs_zoned_device_info {
 	u32 nr_zones;
 	unsigned int max_active_zones;
 	/*
-	 * Reserved active zones for one metadata and one system block group.
+	 * Reserved active zones for one metadata, one tree-log and one system
+	 * block group: the reservation made at mount minus the zones of such
+	 * block groups active on this device now. It is negative when more of
+	 * them are active than were reserved, which does not mean that there
+	 * are extra active zones.
 	 * It can vary per-device depending on the allocation status.
 	 */
 	int reserved_active_zones;
-- 
2.53.0



