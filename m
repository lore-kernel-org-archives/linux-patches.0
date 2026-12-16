Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439930;
	b=dncyu8hwk6WfNi+TeWaRrzNAo/U5QA/o4s0PAF0eYA4GDZxiMAXcj93VOMyurQPw4ueN
	 OjWjFLel/mmRRr0YUKfErJA5cUYudGHpYJ5RKi+xLRjNa+34kEJw+ebVIhHMwIVPFhu/5
	 j8sTXGioSKmU4a6w78t3J3H4Sqewy91EPuwCIUQLNirXGsrZby+D8tWdpfJbMLZu9gQkj
	 8mL+lO62NAD4F8p54lOp2tLfn9+Xpyvu6Rz+ytSXKp7xW34RPD76vYiLfY+kUHN7A9rFl
	 rDnXqIcnQUbVMVx8xrEAh/D8EuSZ7dtE1AWH8gXjNmbAqSQ8itFUwKr1RNA/egTbV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439930;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8PrGkyIYXN/GtmnnSA7+dyS02NGWf31I6KqV2OTTcD0=;
	b=IyOnhngMaHZQyVROD41U2M17Ee75kcfmH3zMRWpImVS40LQXbUqRiqxnEQ5g7RPSp2Ha
	 XtgRvcwPHcPmDcck9EdMa+ujeYIuQb5QwQlF14Rdgy6WkanKfaaBTdfYV8D8UzEj2gKRe
	 eMcshMWORTKAdIAFCee/TKUWDqlCecZpTsJ2YmGTkFgey+rEZZFp8zlrE4lK3i+0rLGeh
	 sPsJn3Z/0xZvKBJL0WGZWH3BxHmL/TE//8REX6UjHk6V3CDZF2276o1OHVQuDZ8Im379g
	 DDq4O8L22egSxK1WG2aL8ONr8fcWU0fVRw9oT/VpZRaryArZq4ox1wzBT7mfnTgxoew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RN297SDE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6801A606A320;
	Wed, 16 Dec 2026 16:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RN297SDE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB0F01F00936;
	Wed, 16 Dec 2026 16:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439930;
	bh=8PrGkyIYXN/GtmnnSA7+dyS02NGWf31I6KqV2OTTcD0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RN297SDEOrgJWjmlYSyoS1Mims4Vun1IKGSGA2umcpgaNYlBJG7Qf0fjqvbf4IToW
	 PI7IYfxleZtawoyJlhMIGXEhSCbUnx0dyqfP7qFHJ2yriSkPDVnZx3PEi9+Irci3nt
	 3Fg9bSIyIDprwLpthOnqyxiCZxaJIXLYj2IsF+ew=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hengyu Liang <hengyul@cs.unc.edu>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 871/986] ext4: do not advance i_size on a buffered write that copied nothing
Date: Wed, 16 Dec 2026 15:52:10 +0100
Message-ID: <20261216145349.805840860@linuxfoundation.org>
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

From: Hengyu Liang <hengyul@cs.unc.edu>

[ Upstream commit e5db68ec43e9afc56ca3141ed16c70f0c6a48b0f ]

Commit 665575cff098 ("filemap: move prefaulting out of hot write path")
made generic_perform_write() call ->write_begin() and ->write_end()
before it finds out that the source buffer cannot be read.  In that
case ->write_end() is called with copied == 0.

However, ext4_write_end(), ext4_journalled_write_end() and
ext4_da_do_write_end() set i_size to pos + copied without checking
copied.  As of now, a buffered write() past EOF that fails with EFAULT
grows the file to the write offset, and the new size can reach the
disk.

The issue can be reproduced on an ext4 mount with:

    char *p = mmap(NULL, 4096, PROT_NONE,
                   MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
    int fd = open("/mnt/ext4/file", O_CREAT | O_TRUNC | O_RDWR, 0600);
    pwrite(fd, p, 4096, 1024 * 1024);   /* fails with EFAULT */
    fstat(fd, &st);

Before that commit, the result is st_size = 0.
After it, the result is st_size = 1048576.

This patch will leave i_size alone when nothing was copied, as
ext4_write_inline_data_end() already does.  Unlike ext4_write_end(),
the delalloc path does not trim after a short write, so the folio and
the delayed blocks that ->write_begin() set up beyond i_size are left
behind, and the blocks stay reserved until the inode is evicted.  When
the write ends beyond i_size, drop them as well.

Fixes: 665575cff098 ("filemap: move prefaulting out of hot write path")
Cc: stable@vger.kernel.org
Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261030040520.4138904-1-hengyul@cs.unc.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: inlined the delayed-allocation cleanup at its only call site ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |   33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1467,15 +1467,18 @@ static int ext4_write_end(const struct k
 	 * it's important to update i_size while still holding folio lock:
 	 * page writeout could otherwise come in and zero beyond i_size.
 	 *
+	 * If nothing was copied (e.g. the source buffer was unreadable), do
+	 * not move i_size up to pos.
+	 *
 	 * If FS_IOC_ENABLE_VERITY is running on this inode, then Merkle tree
 	 * blocks are being written past EOF, so skip the i_size update.
 	 */
-	if (!verity)
+	if (copied && !verity)
 		i_size_changed = ext4_update_inode_size(inode, pos + copied);
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (old_size < pos && !verity) {
+	if (copied && old_size < pos && !verity) {
 		pagecache_isize_extended(inode, old_size, pos);
 		ext4_zero_partial_blocks(handle, inode, old_size, pos - old_size);
 	}
@@ -1587,13 +1590,13 @@ static int ext4_journalled_write_end(con
 		if (!partial)
 			folio_mark_uptodate(folio);
 	}
-	if (!verity)
+	if (copied && !verity)
 		size_changed = ext4_update_inode_size(inode, pos + copied);
 	EXT4_I(inode)->i_datasync_tid = handle->h_transaction->t_tid;
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (old_size < pos && !verity) {
+	if (copied && old_size < pos && !verity) {
 		pagecache_isize_extended(inode, old_size, pos);
 		ext4_zero_partial_blocks(handle, inode, old_size, pos - old_size);
 	}
@@ -3277,12 +3280,12 @@ static int ext4_da_do_write_end(struct a
 	 * checked, we need to update i_disksize here as certain
 	 * ext4_writepages() paths not allocating blocks and update i_disksize.
 	 */
-	if (new_i_size > inode->i_size) {
+	if (copied && new_i_size > inode->i_size) {
 		unsigned long end;
 
 		i_size_write(inode, new_i_size);
 		end = offset_in_folio(folio, new_i_size - 1);
-		if (copied && ext4_da_should_update_i_disksize(folio, end)) {
+		if (ext4_da_should_update_i_disksize(folio, end)) {
 			ext4_update_i_disksize(inode, new_i_size);
 			disksize_changed = true;
 		}
@@ -3291,11 +3294,27 @@ static int ext4_da_do_write_end(struct a
 	folio_unlock(folio);
 	folio_put(folio);
 
-	if (pos > old_size) {
+	if (copied && pos > old_size) {
 		pagecache_isize_extended(inode, old_size, pos);
 		zero_len = pos - old_size;
 	}
 
+	/*
+	 * ->write_begin() only reserved delayed blocks, so drop the page cache
+	 * and the delayed extents beyond i_size and leave the blocks that are
+	 * allocated there alone.
+	 */
+	if (pos + len > inode->i_size) {
+		ext4_lblk_t lblk = EXT4_B_TO_LBLK(inode, inode->i_size);
+
+		filemap_invalidate_lock(mapping);
+		truncate_inode_pages(mapping, inode->i_size);
+		down_write(&EXT4_I(inode)->i_data_sem);
+		ext4_es_remove_extent(inode, lblk, EXT_MAX_BLOCKS - lblk);
+		up_write(&EXT4_I(inode)->i_data_sem);
+		filemap_invalidate_unlock(mapping);
+	}
+
 	if (!disksize_changed && !zero_len)
 		return copied;
 


