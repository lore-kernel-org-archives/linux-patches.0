Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438703;
	b=XBfTN2zmFWH9cbGzw3Tmfec6becmY0qP3LeqFasjA41jd7WeFDc3knRZggdReaSsKjHO
	 RecDY3y+/s948wU/GKG+DwoST5A15y976B9inPYBjDPBZUVelk+XgXeCWzvD9D5N+2X/V
	 PwRLZEPLVQnLVUC7hA5wUFE51dCPEY6rxQENhcfrMpMFfDlKWxsjajBrj+n+KV+ik5dK+
	 J/kUNPDkKsTTuwbeLvqXAHjVW36VgiWYz0t+u7CuEGp0gumgJIcbha+V5Muw0EjTDQiXm
	 pP+vGfjRydVKe640aPsngUUfqbEMhJ2NxoNyCrsZhRivm2FbXZdPQ7d+pJK5/OAiaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ot+IL9dncY6gi8BeY3MDZbLJTUyMxxZQgXhgYSNuys8=;
	b=P3XcvuIkvO8Bg11lCKKg8fkIJvWWL4hAeXIQaI9YlVkZFNGeA0MX9ptYHMcAHMm8o8Ye
	 ZJV0x8DvD6hAe1aWioHZujJj/8NvoSxob6iGiCJLHHgy1A+ZxJB1BGjx0rX4svaJ3PRl4
	 tfide5I9cwrO/L0B4VYfMALj4Hwg+AIdhVKVwypPXQKmACLilVL/lRIdF1U0/+VA6gTAs
	 hTZ/Xm8tNNS6CVjMJwf5Vv5r9970PPw0ObYbpiWcFiqWgZT9DpafOSwTaZfCGp5csr/hB
	 m4P4DgoyhoZNFugJn4z6oFBHgM3OOnZde5sqdvxHsazKLfnL3W4zS2E2Ib5/7N1JpVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BKUeFb3H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC8606A334;
	Wed, 16 Dec 2026 16:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BKUeFb3H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2C651F01803;
	Wed, 16 Dec 2026 16:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438703;
	bh=Ot+IL9dncY6gi8BeY3MDZbLJTUyMxxZQgXhgYSNuys8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BKUeFb3Hpy6H2+i1Raq1QJTBc6Q7QEwMACdnJa6KUzPHW/lheTspOL45oss9n/9Hv
	 DQi6rVBUjU3PBA329nGcobKmO/zrXK8QIinc2BPTwei3lvWOzwWOC6D1BXjzSeOM3X
	 s6veyXS2cScyh4Uch1gpRjaaSrjoBJ0DnTJTbDH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Miroslav Cimerman <mc@raidlab.org>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 6.18 389/986] btrfs: zoned: skip missing devices when releasing active zone reservations
Date: Wed, 16 Dec 2026 15:44:08 +0100
Message-ID: <20261216145338.515978088@linuxfoundation.org>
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

From: Miroslav Cimerman <mc@raidlab.org>

commit e599b1a2275f9b8a4ac79fdd9ac8cf5f0c9ba5eb upstream.

On a degraded mount of a zoned filesystem with a missing device, mount
can crash in btrfs_check_active_zone_reservation():

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:btrfs_check_active_zone_reservation+0x369/0x5b0
  Call Trace:
   open_ctree+0x377d/0x4140
   btrfs_get_tree.cold+0xb/0x1de
   vfs_get_tree+0x80/0x2d0

The first loop of the function skips devices without a block device,
but the second one, which releases the reservation for the stripes of
the active metadata and system block groups, uses the zone_info of
every stripe's device. A missing device has no zone_info, so a RAID1
metadata block group with a stripe on it crashes the mount.

Skip stripes on devices without a block device, as the first loop does.
The same was fixed for zone activation and zone finishing in
commit 2bbc4a45e5eb ("btrfs: zoned: fix zone activation with missing
devices") and commit 35fec1089ebb ("btrfs: zoned: fix zone finishing
with missing devices").

Reproducer: two zoned null_blk devices, "mkfs.btrfs -d raid1 -m raid1
-O raid-stripe-tree", write and sync a file, unmount, remove the second
device, mount the first with -o degraded.

Fixes: a7e1ac7bdc5a ("btrfs: zoned: reserve zones for an active metadata/system block group")
CC: stable@vger.kernel.org # 6.7+
Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/btrfs/zoned.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -3093,9 +3093,14 @@ void btrfs_check_active_zone_reservation
 			continue;
 
 		for (int i = 0; i < map->num_stripes; i++) {
-			struct btrfs_zoned_device_info *zinfo = map->stripes[i].dev->zone_info;
+			struct btrfs_device *device = map->stripes[i].dev;
+			struct btrfs_zoned_device_info *zinfo = device->zone_info;
 			u64 physical = map->stripes[i].physical;
 
+			/* A missing device has no zone_info. */
+			if (!device->bdev)
+				continue;
+
 			if (!test_bit(physical >> zinfo->zone_size_shift, zinfo->active_zones))
 				continue;
 


