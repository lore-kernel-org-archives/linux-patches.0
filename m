Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910712;
	b=XdsXvA1V692H2ESq16NywKl3WvDUwVXhPsQdiY+Ddno5IHtyjCJUxLrfZLAs/zrYl+ej
	 tkjPDCX7hXgOo9WhiZ86wzj/VE+6fY2eOG77AnfK9c+4iPfNtc1K5TTVokBAAcl9UipGB
	 9jI0yAnQEhPzWcAHo4147ra4fiSIkpdqSPA6tupIgo9ZH38PPByyVC5pr7wbKeEyi0ZLL
	 NqOxop/lgJeGbudTRREyEbRjMnxQtpwd8Zo4GS4Xmsj7lOl74yzOACWLUKHRtvtqeeq32
	 inFCufmNOmohhZhqWUs1XSVa04er/O7/6J7eq5F1/scsBiOMW15Fk7bvY+wo3Y47OoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WZazdnXSSVx79bliOOOSRINVNqzHj18FF4D78LLitYk=;
	b=sSu2zEfGF7TrNTvmzZ4qUqbB3nmKWOpefmhxxa0RqhRIAMznOHHuSMPdqUD8wZPLGw3x
	 AjcrRx+KJRnz48wdbJQX2gbx57ye1AVfHxXmtl3iCicpsxVtLCBH3AY3g7YwKvgOqFulo
	 Ea5KXsrZYOYhzbACrYp9xypWuXLeep+bIFzN1pYdXJyG/RfoYldx5Hu1VPeDOWtVKQIJK
	 JWOIzDICbXb2XZ0TOeQGG3DwWeDLA9roKexCGEa7BoYaRmg/yNCUT8VaaNPBi1e7WDoC4
	 RE2efBabxaAwPdkS+YCFHt7jsN5P9OptRtRJ1aBTaa8nKoYU66tCg1pfad5zN7JmSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWlk5klZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB386606A329;
	Thu, 10 Dec 2026 13:51:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWlk5klZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AFC1F0092B;
	Thu, 10 Dec 2026 13:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910711;
	bh=WZazdnXSSVx79bliOOOSRINVNqzHj18FF4D78LLitYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWlk5klZYhW22vFyBi+I52hGRDFQ6QlFPYYsN9mMDRfDETfi2RcHn4vilfejEaZLB
	 RtGAAgtvZe1k/EW4q33ermFD6QFGR5Gbxz9b++oXVX/oRy5YNVTwHFACx6cciHYSbK
	 yn1xS/wrQFXKICXUeM4f2HJsq/+xGo7GeDDSxa3c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Mark Korenberg <socketpair@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 211/509] btrfs: zoned: dont treat a negative zone reservation as free zones
Date: Thu, 10 Dec 2026 14:35:58 +0100
Message-ID: <20261210134028.963366898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 5070e6e34478c..34d26a888b79a 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2466,12 +2466,13 @@ bool btrfs_zone_activate(struct btrfs_block_group *block_group)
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
@@ -2745,8 +2746,14 @@ bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags)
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
index 510e9d118c7c8..2225090839f34 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -38,7 +38,11 @@ struct btrfs_zoned_device_info {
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



