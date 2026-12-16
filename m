Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441258;
	b=k+cBJwOhHFP1O0qBJvhKMRbFRK7aHPzLI0tr4AX3yheIAHq21K5mkNGwOFQrl+7m+Eez
	 zTNW4fmavMOnrO5wBf+xqnxL8EvV3YA0N6Ayu4puAuL2ocg7wkTn2n9cEk70gNaW2Wzwp
	 Zw2QjxzvYJVbAPguyDw+qWqgWYw9i1APzCxNjQQkKNp16Gz1/OtnJ4dJ9Ty4mjXACKXpp
	 Qhzq7HcJrIt9PopEvsLVXo1JWk8G22VN8u7m/Ild1NlaPZTUtd8Kak3daE6DyNVg7sDOH
	 kYRfxPwqh8wnGKpKx0CLZlEyw4AWYIWz53hR38xadlODM1uLwQ9AW9fR48CbVtrKwpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441258;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vg/HjKE6VQ/M2C1sOfB+TtF1smh1jjIttDPeBYzVOGw=;
	b=yBK8qIJ0nbD72gYpi3INchppLBZ2QbciGP0uSCpymeV/aKVcUHJTr0zBtV11a7KjiXR/
	 ikPiISPmUbXIHqU794K8Jr9BrwdxzJYsmQgYKVzh3usBacC/gOK2ThxUceI06m5ffqzvI
	 eRrxAMrl2gxExoc8vNVS7MClqxzttIKytZV4DBp3494CDrIrzXCw7cFpEiXxtJqmdx88Z
	 EGji8yMtfZSYuimOuqFs6mu9jUQQJetXclMAtiVMIFhcv9A2qWhOV/LfX670nrtcpc03i
	 xZQbVAFOIHGLVxtQi1uv8tdUhcZ0bI2YjMBBCr6GFLDfWgIRC7OhZzytsb02eqwqL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuQezIva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15855606A324;
	Wed, 16 Dec 2026 17:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FuQezIva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4791F00936;
	Wed, 16 Dec 2026 17:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441257;
	bh=vg/HjKE6VQ/M2C1sOfB+TtF1smh1jjIttDPeBYzVOGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FuQezIvangcFeNuRPgx+ADcAkT7kZbyrZMEj1mAufHI7Q+RynLgnSVB1qtzsySTRs
	 FrKtf4sDYTDzd4fFMc/SqRywwynUWYekYOMnudp1uZ9EmT5Cmf9j4y/Tzn3iGjq257
	 K2Y7w8n1baBlgobtvTagg2whdyGI4bVZHhxpibDE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Miroslav Cimerman <mc@raidlab.org>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 6.12 361/747] btrfs: zoned: skip missing devices when releasing active zone reservations
Date: Wed, 16 Dec 2026 15:47:11 +0100
Message-ID: <20261216145315.755480243@linuxfoundation.org>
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
@@ -2957,9 +2957,14 @@ void btrfs_check_active_zone_reservation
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
 


