Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869655;
	b=u9i6FLT1Gr5ZxdVQZnu9Y44vcza3NE0gKbrAWGt98vKJW2XfvAtOSOepzvXaOh+A+ML6
	 JAt84JTC3PqYXPoC9ZZevINxjp0+ba4D4LukwTmv11sL40OqufIZnpSVHfZuwdPIrotRq
	 LTrKV+JHs7Uk+/iKQcpqJPSzjGwQ7tHPDcYEIdyh7K5o+f/ZYs4vO59Lwy13zQ47gr+pI
	 QKel7VxGex+GCF/T2Y0IMFBtGz2SYL5Z4ALst/J2P2GFZ+T8F0ilJpgqXLM+KQBr7LB9t
	 VKxeWIHo+qaQQKB6niXjSkPZZNmypxudRacSwpHss2KphYBkS+D0ZTRBkwGYQ0x8kYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zMf6YfwV4NlucGB2Bcx76+J9A36k6/AIk3LzafGeEwU=;
	b=avPb8ZoWZDyFcTqrwWif41lkPeMacgMeI7A+wKj9bRezfjFH+mr75wU2NRo/kVhZrY0c
	 MmuTROK6Knq42qSwwlqmwtKPtkwcG/pGUzrth3bIL+R2/DocJdMAEFeyjc5djRrgET9jK
	 /56upXe3g8z8rz+uf1D4eez2QMXpq9mz/kb2fzXsDW8fVd+f/p7bawnTMtJLyF1J7poBr
	 tizNVAnJO2SMWcCrGXm/d809uj796S99YdR6lKLJu66qIY6P3xE7z0d/yMOoDT6s2fYPs
	 Da4vqXbG5E/egKaGHEsKC1WPItQQuFoEpJwGeqyrP+ZVMVHe3NvamzqWijgGzCXl49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MZMju35y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824F7606A31A;
	Mon, 21 Dec 2026 16:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MZMju35y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15151F000D9;
	Mon, 21 Dec 2026 16:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869655;
	bh=zMf6YfwV4NlucGB2Bcx76+J9A36k6/AIk3LzafGeEwU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MZMju35ym4nQoW4tNnWfi+DYLe5jgo++bhLmJPmTkoweP30xRpeAcYpB1T3pGUy+t
	 CenFP8YY6Jy1G2Wi0ymsLZU5lLsygeM7AI/0XVWSutc6KJiKIIP1CrC1r7+YHa8yzq
	 0aS3QpI72vsHUK5F28jzJRUb+Phsxrg9kZFS+ses=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 121/336] virtiofs: fix DAX range leak on unmount
Date: Mon, 21 Dec 2026 16:51:02 +0100
Message-ID: <20261221155106.149248069@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit af26326fe13156b7352d6fb31300322703f7d276 ]

generic_shutdown_super() clears SB_ACTIVE before calling evict_inodes(),
so at unmount time fuse_evict_inode() skipped fuse_vdax_inode_cleanup()
for every remaining inode.  The DAX ranges owned by those inodes stay on
fc->vdax->busy_ranges instead of being returned to the free pool, and
fuse_vdax_conn_free() only frees free_ranges before kfree()ing the
connection, so the busy fuse_dax_mapping objects are leaked.  Nothing
warns about it: fuse_free_inode() kfree()s fi->vdax without checking
that the interval tree is empty.

Call fuse_vdax_inode_cleanup() regardless of SB_ACTIVE.  That is what
virtio_fs_conn_destroy() has always assumed ("Soon evict_inodes() will
be called which will free all memory ranges belonging to all inodes").
Unlike the FORGET in the same block, which is pointless once DESTROY has
been sent, the DAX cleanup is the only thing there that owns memory.

On a full unmount virtio_fs_conn_destroy() has already run by the time
evict_inodes() is called, so the FUSE_REMOVEMAPPING requests sent by
fuse_vdax_inode_cleanup() fail with -ENOTCONN, which
inode_reclaim_dmap_range() ignores.  On a submount unmount the
connection is still alive and those requests are both valid and needed.

Fixes: c2d0ad00d948 ("virtiofs: implement dax read/write operations")
Cc: <stable@vger.kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-3b38f8c0-5e4a-4c21-87a6-4f96cc3cf147
Reviewed-by: Li Wang <liwang@kylinos.cn>
Reviewed-by: German Maglione <gmaglione@redhat.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
[ sashal: Replaced FUSE_IS_VDAX() and fuse_vdax_inode_cleanup() with FUSE_IS_DAX() and fuse_dax_inode_cleanup(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 091a375c32a8d..c25a2e41674f4 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -167,11 +167,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_DAX(inode))
+		fuse_dax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_queue_forget(fc, fi->forget, fi->nodeid,
 					  fi->nlookup);
-- 
2.53.0



