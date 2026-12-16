Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445158;
	b=vJU73hyXZVFiFJdHpLr1TQeHck5o0QAtk1+LC/x5O5VexkGM9kJ/6YAgzDcF3k1Bo15g
	 aclW1dJ8BJ0neSpKIIymbA+SSOsoTSnHtlCHck9UD02BwRtx/Dcn/UGq/dxeCT7oBKfjm
	 3AjefYfo2ZbxxjBp7mF4JWEX26dkZ9EXwPnF4/YlrO2fi/2vYdv7d9C8Rx7iazC1A/TGM
	 UQKTmtDzrY62BpNrzoHvxbSMaUyAh2ZPg9f8UBL9cR+MAYMFcrVB93mixltwpKPEOo6Nm
	 G5h8si1ArzhHNgrJEhraew6nMEiUA3FBwJwZHcKOAidaoRauL5VvMUcp4wOlXzfDL+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zALe9kJeuZXAb5fzzS++JC0NS90CwwYX8+MIqF2fY8U=;
	b=H5/pY31B6FBXSxuzn5AvP7mVsjZoKOgIkK1t/H1IbUyAD/gUghVhDtsOqR2nSJUSvwKU
	 MVz8vV7O0hKLBNN5MrZuYmUFJhneEMWTS7i92PoA6L1UHqk6GdS0zBCDBolRkR2OAfJgg
	 v3hT+tLzSoIVXIzOCm1y8cO6nBwMAN8+j0vLk/bg/566VfDGoa1tm3V59MvwiDE6pj5kn
	 6DOp3AX0UuV4BW97zR88eSHLgTendzKKoYkvvzdf7bW5SK21W4F2aO7wX8h1ZRsWXE0e4
	 KE/YW5Ipchdbb0f2tksiZc1D2sn/k8IGQAwqnPx9o0TPRd5aW8g+gdnPz+sdCYWLuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M/LIQZAX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 383E1606A31D;
	Wed, 16 Dec 2026 18:19:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M/LIQZAX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86AB61F00936;
	Wed, 16 Dec 2026 18:19:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445158;
	bh=zALe9kJeuZXAb5fzzS++JC0NS90CwwYX8+MIqF2fY8U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M/LIQZAXXSSkvFF29UgFkVG19DA1Pi3ahwm5FRH/tp890WujdURXkZgXl5/GK6dWi
	 spEvCFuClbH9q6KLBTKe+BN4DbD10GTP7ulPinxgquUWrysbZbI/ENUSXce6ciNOZj
	 3cvs5gv9VT7eFBy6aex1KwOG6ZYmeOcKeZlADf9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Mark Korenberg <socketpair@gmail.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 354/540] btrfs: zoned: finish the zones of a relocated block group
Date: Wed, 16 Dec 2026 15:50:11 +0100
Message-ID: <20261216145256.099431385@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Moved the btrfs_zone_finish_relocated() call from btrfs_relocate_chunk_finish() to btrfs_relocate_chunk(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/volumes.c |  1 +
 fs/btrfs/zoned.c   | 34 ++++++++++++++++++++++++++++++++++
 fs/btrfs/zoned.h   |  3 +++
 3 files changed, 38 insertions(+)

diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
index ec03d020206af..be8d8996ec6f6 100644
--- a/fs/btrfs/volumes.c
+++ b/fs/btrfs/volumes.c
@@ -3528,6 +3528,7 @@ int btrfs_relocate_chunk(struct btrfs_fs_info *fs_info, u64 chunk_offset)
 		return -ENOENT;
 	btrfs_discard_cancel_work(&fs_info->discard_ctl, block_group);
 	length = block_group->length;
+	btrfs_zone_finish_relocated(block_group);
 	btrfs_put_block_group(block_group);
 
 	/*
diff --git a/fs/btrfs/zoned.c b/fs/btrfs/zoned.c
index bf101bcd172e9..b95ed78b601c8 100644
--- a/fs/btrfs/zoned.c
+++ b/fs/btrfs/zoned.c
@@ -2115,6 +2115,40 @@ int btrfs_zone_finish(struct btrfs_block_group *block_group)
 	return do_zone_finish(block_group, false);
 }
 
+/*
+ * Finish the zones of a block group emptied by relocation, before removing it.
+ *
+ * btrfs_relocate_block_group() tries this before relocating, but gets -EAGAIN
+ * while tree blocks allocated in the block group are not written yet, and for
+ * the data relocation block group. If the block group is then removed with its
+ * zones still active, it stays on fs_info->zone_active_bgs.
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
index 8bd16d40b7c65..b6e9eb58a500b 100644
--- a/fs/btrfs/zoned.h
+++ b/fs/btrfs/zoned.h
@@ -71,6 +71,7 @@ struct btrfs_device *btrfs_zoned_get_device(struct btrfs_fs_info *fs_info,
 					    u64 logical, u64 length);
 bool btrfs_zone_activate(struct btrfs_block_group *block_group);
 int btrfs_zone_finish(struct btrfs_block_group *block_group);
+void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group);
 bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices, u64 flags);
 void btrfs_zone_finish_endio(struct btrfs_fs_info *fs_info, u64 logical,
 			     u64 length);
@@ -240,6 +241,8 @@ static inline int btrfs_zone_finish(struct btrfs_block_group *block_group)
 	return 0;
 }
 
+static inline void btrfs_zone_finish_relocated(struct btrfs_block_group *block_group) { }
+
 static inline bool btrfs_can_activate_zone(struct btrfs_fs_devices *fs_devices,
 					   u64 flags)
 {
-- 
2.53.0



