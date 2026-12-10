Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916196;
	b=bJMLsxTUpRXRKD43VmRetiReBkGpHlPWDDcE5tQVw3fjX9Katpt3CG+gCi6yxDIgofPF
	 rlME4zaQqid2kLhyfrGweI/Joqsns4pfV6b2jGcCG8ktmyDaccoP0XmOc3MGaPhRmnjnI
	 2EL+5de5TyjvuH2fAwPW/yjd7Lo5zcq3plFq4FAzX6UF6+lhjJP7PQ+BtzhbrEYJtE2Mf
	 VRdatZMDK5AXoMsznLV8RLXdl5n5OePZl9SF3fDd5Qrk3fTidpuhwSONarOeE5X0uJMLu
	 gYNjdIKPvXnlsm8WTpyEgwIzAEVKpFYb+MEkotjyE/VGNRBaM/m1jQgJtEKfw9KTNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qbT1yBqVU4z12hc2xXul7M/Qr0LtyfTIutDvlW5INps=;
	b=P7jUCaanIRM1dXKhr8kEKZbG4SCYS6F3TUgN8CuEUy1W0FNcawrAL7N4aeAjSQ165sJx
	 sSJFr1cg4tRG88m0kEayKE+g+eKFVUfsq3/zQ/NX3lcw0iG0R9eAeZ2az5pjQ60BbwpO/
	 XFnxcABJYEaqDV2MLtkrri8DXjTekzZq4IFbQN8REGpF6wHoUamuW4Fu3vmdC1KjkBG0k
	 UgBT2rfYj/BOLIj89qJOlkkSgU4HSu7UlNEzuKJ901zcKcjqDaX7HCevWflQgWLP6bsnQ
	 H2nNlrz2mA1b4OwTvAaSiFGDYoAYwyCX1nJp4tihbdAmOMx0gKc1uitdHoENn2M9cIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOQTdi6v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECBC606A31A;
	Thu, 10 Dec 2026 15:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IOQTdi6v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F6D1F0092B;
	Thu, 10 Dec 2026 15:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916196;
	bh=qbT1yBqVU4z12hc2xXul7M/Qr0LtyfTIutDvlW5INps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOQTdi6vsYcKZAU+ttPFl/iNwvwFj+hwAWu24vgifuHOb6LMauXzTr0x+9kT9DNp2
	 +PWNABiq3MSX17vxB8O6ISPiUqBrzdDI9GatLONiCPkKGlncR6yDzBDC9x4rBz271E
	 9jybIY8AMDyoXEbSLjOW1CFQ4JZNWzCpdJOmEQnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Vacek <neelx@suse.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 293/502] btrfs: zoned: only change active zone counter on successful (de)activation
Date: Thu, 10 Dec 2026 14:37:21 +0100
Message-ID: <20261210134030.938443984@linuxfoundation.org>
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

[ Upstream commit 5e79f39fbeea78703ac389c67a810406fa09bc94 ]

btrfs_zone_activate() unconditionally decrements the reserved_active_zones
counter regardless if btrfs_dev_set_active_zone() fails to set the zone
active, i.e. because it raced with another call that already set the bit
in the bitmask, or not.

This can lead to a double decrement of the counter in case the bit has
already been set.

Only decrement the counter *iff* btrfs_dev_set_active_zone() successfully
marked the zone in the bitmap.

Mirror this behaviour when clearing the bit again.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
Reviewed-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Applied the call_zone_finish() changes inside the existing per-stripe loop in do_zone_finish(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/zoned.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index a8eab4a60027b..7aaa14751108e 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -1109,11 +1109,13 @@ u64 btrfs_find_allocatable_zones(struct btrfs_device *device, u64 hole_start,
 	return pos;
 }
 
-static bool btrfs_dev_set_active_zone(struct btrfs_device *device, u64 pos)
+static bool btrfs_dev_set_active_zone(struct btrfs_device *device, u64 pos, bool *new)
 {
 	struct btrfs_zoned_device_info *zone_info = device->zone_info;
 	unsigned int zno = (pos >> zone_info->zone_size_shift);
 
+	*new = false;
+
 	/* We can use any number of zones */
 	if (zone_info->max_active_zones == 0)
 		return true;
@@ -1125,23 +1127,29 @@ static bool btrfs_dev_set_active_zone(struct btrfs_device *device, u64 pos)
 		if (test_and_set_bit(zno, zone_info->active_zones)) {
 			/* Someone already set the bit */
 			atomic_inc(&zone_info->active_zones_left);
+		} else {
+			*new = true;
 		}
 	}
 
 	return true;
 }
 
-static void btrfs_dev_clear_active_zone(struct btrfs_device *device, u64 pos)
+static bool btrfs_dev_clear_active_zone(struct btrfs_device *device, u64 pos)
 {
 	struct btrfs_zoned_device_info *zone_info = device->zone_info;
 	unsigned int zno = (pos >> zone_info->zone_size_shift);
 
 	/* We can use any number of zones */
 	if (zone_info->max_active_zones == 0)
-		return;
+		return false;
 
-	if (test_and_clear_bit(zno, zone_info->active_zones))
+	if (test_and_clear_bit(zno, zone_info->active_zones)) {
 		atomic_inc(&zone_info->active_zones_left);
+		return true;
+	}
+
+	return false;
 }
 
 int btrfs_reset_device_zone(struct btrfs_device *device, u64 physical,
@@ -1993,6 +2001,7 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 	u64 physical;
 	const bool is_data = (block_group->flags & BTRFS_BLOCK_GROUP_DATA);
 	bool ret;
+	bool new;
 	int i;
 
 	if (!btrfs_is_zoned(block_group->fs_info))
@@ -2044,12 +2053,12 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
 			goto out_unlock;
 		}
 
-		if (!btrfs_dev_set_active_zone(device, physical)) {
+		if (!btrfs_dev_set_active_zone(device, physical, &new)) {
 			/* Cannot activate the zone */
 			ret = false;
 			goto out_unlock;
 		}
-		if (!is_data)
+		if (!is_data && new)
 			zinfo->reserved_active_zones--;
 	}
 
@@ -2188,6 +2197,7 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		struct btrfs_device *device = map->stripes[i].dev;
 		const u64 physical = map->stripes[i].physical;
 		struct btrfs_zoned_device_info *zinfo = device->zone_info;
+		bool cleared;
 
 		if (!device->bdev)
 			continue;
@@ -2203,9 +2213,9 @@ static int do_zone_finish(struct btrfs_block_group *block_group, bool fully_writ
 		if (ret)
 			break;
 
-		if (!(block_group->flags & BTRFS_BLOCK_GROUP_DATA))
+		cleared = btrfs_dev_clear_active_zone(device, physical);
+		if (!(block_group->flags & BTRFS_BLOCK_GROUP_DATA) && cleared)
 			zinfo->reserved_active_zones++;
-		btrfs_dev_clear_active_zone(device, physical);
 	}
 
 	if (!ret && !fully_written)
-- 
2.53.0



