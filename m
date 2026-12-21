Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868688;
	b=Xm/PrN81DJJZ5BSc3SyX212DRO201v6U/x966KNvjC2L5L/r5rat/4h26eN7NPp7434p
	 4W23UKsy09H2HJWPkRWs5jqtvxqsrJzejOf+QqW8Yf66nniUYhU3ETSJRxd+agBQPZTd1
	 v4LI9OYLnaBYNiq/q0/ULx923N8KH82HMtGKkAgxAjazjBBBfoBbrYZtfKkrhn+nK7U2q
	 WjdTDW89pYytTm4tm7ASKLqqZjTl5VgNu23TxDnTGneK6Blkmflgptmk7/gGo+n4sPjOQ
	 WOHT1iFdtGE+0EpMA2WnKzl6UzVtHI6+IQeu6pJD43Y4iW3uOIGegG1PhCc0owYKe8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0ZLu65W9CNCD3vEmvIXwUtwdCjLWOn1s27YwPyeQY64=;
	b=k0yDXjwFK8V/UsDWLKb+W5LohF/kiGFwHnYSpfDd1MhVOXijwRk6ilrxa9P4qqwEgUP2
	 +SiQ9SbvhzLL96QkQvoyaP1M89IYQPfGUCQyAMFFVy0oO/Uszju/8RuC2HyNGQn+DuCN1
	 3B1eEK8y7Sxop7FgBN20zKaArEmyzv04iUyjQs6tb0gvPcxNXbhm8V5ebOUkTIh8yOWRm
	 iZjeVE91+ueuuTVeiWmoNXRpNEdqIklUD1Tcm8RMqkTON6XwtGBAWripV+7XoxLuqZyD+
	 jjQ/1jcUG9XOqkrw484uIsmKu41hQ03qIxmbuIe5YW1nCsHZUhwC4KdKa0KuAiBCrhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SeFrbD0G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A6606A31A;
	Mon, 21 Dec 2026 15:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SeFrbD0G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45ACC1F000D9;
	Mon, 21 Dec 2026 15:58:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868688;
	bh=0ZLu65W9CNCD3vEmvIXwUtwdCjLWOn1s27YwPyeQY64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SeFrbD0G1Od3TIIWU6MHXSM2gX56+Sib1I9xD725waVvak5Ez4bs5TP9B4LJ1WW7p
	 vG2f8Z8uI+mQJJOQXMMDRGVmwoc69p1EYKj61/jQB/9dNTvECisPW4R/D64Jew8wjy
	 NwGy5elnNjMy8bTuSeQTqvnQYWbh0Vv4CgtXdkXg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Li Wang <liwang@kylinos.cn>,
	German Maglione <gmaglione@redhat.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 097/359] virtiofs: fix DAX range leak on unmount
Date: Mon, 21 Dec 2026 16:49:57 +0100
Message-ID: <20261221155108.310091873@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/inode.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index 3cb5f5a25b964..33f93b2431140 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -153,11 +153,16 @@ static void fuse_evict_inode(struct inode *inode)
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_VDAX(inode))
-			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
-- 
2.53.0



