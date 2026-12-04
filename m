Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383517;
	b=2JrGq91w+LqM6t5PNRTyNZkbYOhSBI2eY92sEB0NVst+rARG1l6Kn7TzgCe+A3ZSTJys
	 8pzmFjybtFu4hji5t/ri0Pgn+YwHeiVNSnej5nZlAbSp80txWCpmWQUJFkFwGvBB0CDlq
	 7foOFIgiJSSQJO7l0pKxe4xBUpNTSiaHl/B3WE11tUUtzAuXyVmhY8HaiUKX0NTra5YTW
	 NDNeCccP/xvnMsANYuculkH9VsoxgZAZzqDtxH/tcogT+k42uDFomImZDQBM4FsEZAh+7
	 PFP8VEc3DOo1gbjzvi5SiVKXCNLy7RuyIRwvFGPveWZePloV1nxlVw3ewfZma/TPmEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S2B975ug2BMxFkEAZ3ep/bFnx/WCvSdMnPEhTilbUjI=;
	b=y7r32SC9kWIVfUzuy6QYuYN2WPL8SjX1qkwy861hGJZod3pKkDY8W57TO448Num421St
	 gfI70nMyHYVw/BPX3h7m43PkRCrT273vMN1v6RyfqacMmpO5ShoNdrI6A2kmgZNXoF7Fs
	 LMCL9ScyWI6D0n1wvjTiVLopp/MluSFiIMV+n/gVyESouYG6h/mnPyqiIAlFNztZ2hG1i
	 qdg0FwpOO9XUFUaP4pmboxtvo+SfxKXKaLQBLQcbYBnKQa08M8YXmCCjHW1PFPZeXzXJe
	 5OHUDBhN0094sNaE5ESkQafTZhIofRXKDwK6IvwABeuNYf+P4DMPXj93RBZJky1xl0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoVAdgy4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AF7606A322;
	Fri,  4 Dec 2026 11:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KoVAdgy4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E53C1F000CE;
	Fri,  4 Dec 2026 11:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383517;
	bh=S2B975ug2BMxFkEAZ3ep/bFnx/WCvSdMnPEhTilbUjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KoVAdgy4vJRkKHlmQs7CkfgPThcRO4FFHPzZx63OoXu1WGFB5VoaQqsVWR1wu7pdW
	 Iti4JculwkCvcYnFtBD5lwVcMCUtV/RxbCpbR7y3Sr/h5h5QR2I4nW31hdhR5cCGHS
	 ZAj3l4FdYGPdf2DDQS5uLj1Oit08jwrDARjvgzLM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 256/555] btrfs: use struct btrfs_inode inside btrfs_remap_file_range()
Date: Fri,  4 Dec 2026 19:04:59 +0900
Message-ID: <20261204100618.885807720@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: David Sterba <dsterba@suse.com>

[ Upstream commit 8b044e17e55aef2d64739a99f6f5d912a68f7f73 ]

Use a struct btrfs_inode to btrfs_remap_file_range() as it's an internal
helper, allowing to remove some use of BTRFS_I.

Reviewed-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: ad4bb983915d ("btrfs: fix race between concurrent sync direct IO writes")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index 9033fa5e1dd00..d0ab45ba9e51d 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -918,8 +918,8 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 		struct file *dst_file, loff_t destoff, loff_t len,
 		unsigned int remap_flags)
 {
-	struct inode *src_inode = file_inode(src_file);
-	struct inode *dst_inode = file_inode(dst_file);
+	struct btrfs_inode *src_inode = BTRFS_I(file_inode(src_file));
+	struct btrfs_inode *dst_inode = BTRFS_I(file_inode(dst_file));
 	bool same_inode = dst_inode == src_inode;
 	int ret;
 
@@ -927,10 +927,10 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 		return -EINVAL;
 
 	if (same_inode) {
-		btrfs_inode_lock(BTRFS_I(src_inode), BTRFS_ILOCK_MMAP);
+		btrfs_inode_lock(src_inode, BTRFS_ILOCK_MMAP);
 	} else {
-		lock_two_nondirectories(src_inode, dst_inode);
-		btrfs_double_mmap_lock(BTRFS_I(src_inode), BTRFS_I(dst_inode));
+		lock_two_nondirectories(&src_inode->vfs_inode, &dst_inode->vfs_inode);
+		btrfs_double_mmap_lock(src_inode, dst_inode);
 	}
 
 	ret = btrfs_remap_file_range_prep(src_file, off, dst_file, destoff,
@@ -939,16 +939,18 @@ loff_t btrfs_remap_file_range(struct file *src_file, loff_t off,
 		goto out_unlock;
 
 	if (remap_flags & REMAP_FILE_DEDUP)
-		ret = btrfs_extent_same(src_inode, off, len, dst_inode, destoff);
+		ret = btrfs_extent_same(&src_inode->vfs_inode, off, len,
+					&dst_inode->vfs_inode, destoff);
 	else
 		ret = btrfs_clone_files(dst_file, src_file, off, len, destoff);
 
 out_unlock:
 	if (same_inode) {
-		btrfs_inode_unlock(BTRFS_I(src_inode), BTRFS_ILOCK_MMAP);
+		btrfs_inode_unlock(src_inode, BTRFS_ILOCK_MMAP);
 	} else {
-		btrfs_double_mmap_unlock(BTRFS_I(src_inode), BTRFS_I(dst_inode));
-		unlock_two_nondirectories(src_inode, dst_inode);
+		btrfs_double_mmap_unlock(src_inode, dst_inode);
+		unlock_two_nondirectories(&src_inode->vfs_inode,
+					  &dst_inode->vfs_inode);
 	}
 
 	/*
-- 
2.53.0



