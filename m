Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868686;
	b=iz1v2lAjcyTB+M6O/pBUutsHL4zgKypk/393wSOcUywVv/7x2Y4H52owJSbyX9F+54bw
	 8FJlzP2rGi+9SjT7H/3beX0srpTqkhRR1rX9mrs7xxpQEsLmNdQ5/DV/MeotzpjyzL4yt
	 eINlWV5F2k/MKPDMNyb5mcRsyfd9KmL2cTDNBNNF8VsOmfEECwg4p4fYhtgE5byCt4rIH
	 r3RLD96/HnPffKIKMC2TrdWQEXt/L7cfKCC/rTuf0MxIQ36DSArsNQRMArLgb5SPDfKhN
	 ZBhr8yQ8IpNjniN7tEM7Fv7rOawzke2ShO954BxV9SfcLWx2NwmQl72eHrWWsY3rBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hcIbHsxHM08Y09J/PJB1do2j7GaUL8fxfqCxLiMutXs=;
	b=1pmAWc6BlnFKbohEF7g6eKTr90tWDOP5srMo/X262xE2DZoheC6QnVcSsgtFUPBB8+nn
	 Oon8nsvL1H28oh1GoNXZh+dbuClOUq6Lw5O5vfxcHdR8XjLPLI8ALO08Ni5lGcSnu69ZI
	 unCo2bQPfkfM5qKJPe1c/dQWm/2kbkUZ1HkBuOiBspGSXGh25NhpXDDluaYKNm0QIKE23
	 rxXa9c7G2NJ69o8MNiv7l+Hf79WWQWepWT2c2Y6AzAt2st4otCZK1qWqI0uwT/X7Wy8sX
	 NgHs1r8jeOXcmU0UgyR4F6O/GwrQeUl37xRivHBZiIil/f1IHI5sdUElvUQmIyoPwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JFlTAwCa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C85F606A31A;
	Mon, 21 Dec 2026 15:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JFlTAwCa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD75B1F000D9;
	Mon, 21 Dec 2026 15:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868686;
	bh=hcIbHsxHM08Y09J/PJB1do2j7GaUL8fxfqCxLiMutXs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JFlTAwCakAmWpSy/LtvVQTxJDVHKpyWbTS0lNRSNG+Eqo1uVT2khsbxtJcT3Po8dr
	 X3bQ55KcPCBOjzNGwne1wE0mN3p92jYBihJSAmiZyocF76Q4hVL0O/0luRh6HbjUxw
	 ZHn4Qrky3OHAAr+pUQD/+wDLvDK4HkXARre0N50Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 096/359] fuse: use "vdax" naming for virtiofs DAX
Date: Mon, 21 Dec 2026 16:49:56 +0100
Message-ID: <20261221155108.287477609@linuxfoundation.org>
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

[ Upstream commit b6397651e5ef00968fe690bfcf1f03da2c0cc31e ]

We are introducing DAX functionality largely unrelated to the virtiofs
code.  Rename dax -> vdax for the virtiofs case for clarity.

Also rename CONFIG_FUSE_DAX -> CONFIG_FUSE_VDAX.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>

Use the virtiofs DAX names for FUSE_IS_VDAX() and
fuse_vdax_inode_cleanup() so the unmount fix can move the cleanup
call out of the SB_ACTIVE check. Keep CONFIG_FUSE_DAX and the other
DAX identifiers unchanged.

Stable-dep-of: af26326fe131 ("virtiofs: fix DAX range leak on unmount")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/dax.c    |  2 +-
 fs/fuse/dir.c    |  2 +-
 fs/fuse/file.c   | 12 ++++++------
 fs/fuse/fuse_i.h |  4 ++--
 fs/fuse/inode.c  |  6 +++---
 fs/fuse/iomode.c |  2 +-
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index b7912362b4355..34e145db7aa0a 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -384,7 +384,7 @@ static void inode_reclaim_dmap_range(struct fuse_conn_dax *fcd,
  * that fuse inode interval tree. If that lock is taken then lock validator
  * complains of deadlock situation w.r.t fs_reclaim lock.
  */
-void fuse_dax_inode_cleanup(struct inode *inode)
+void fuse_vdax_inode_cleanup(struct inode *inode)
 {
 	struct fuse_conn *fc = get_fuse_conn(inode);
 	struct fuse_inode *fi = get_fuse_inode(inode);
diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 8cb09aa8edc86..e3ad2cac7f3f9 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2178,7 +2178,7 @@ int fuse_do_setattr(struct mnt_idmap *idmap, struct dentry *dentry,
 		is_truncate = true;
 	}
 
-	if (FUSE_IS_DAX(inode) && is_truncate) {
+	if (FUSE_IS_VDAX(inode) && is_truncate) {
 		filemap_invalidate_lock(mapping);
 		fault_blocked = true;
 		err = fuse_dax_break_layouts(inode, 0, -1);
diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 0e8858ceafbf8..77abe2c562027 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -119,7 +119,7 @@ static void fuse_file_put(struct fuse_file *ff, bool sync)
 			 * DAX inodes may need to issue a number of synchronous
 			 * request for clearing the mappings.
 			 */
-			if (ra && ra->inode && FUSE_IS_DAX(ra->inode))
+			if (ra && ra->inode && FUSE_IS_VDAX(ra->inode))
 				args->may_block = true;
 			args->end = fuse_release_end;
 			if (fuse_simple_background(ff->fm, args,
@@ -256,7 +256,7 @@ static int fuse_open(struct inode *inode, struct file *file)
 	int err;
 	bool is_truncate = (file->f_flags & O_TRUNC) && fc->atomic_o_trunc;
 	bool is_wb_truncate = is_truncate && fc->writeback_cache;
-	bool dax_truncate = is_truncate && FUSE_IS_DAX(inode);
+	bool dax_truncate = is_truncate && FUSE_IS_VDAX(inode);
 
 	if (fuse_is_bad(inode))
 		return -EIO;
@@ -1861,7 +1861,7 @@ static ssize_t fuse_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_read_iter(iocb, to);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -1882,7 +1882,7 @@ static ssize_t fuse_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_write_iter(iocb, from);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -2425,7 +2425,7 @@ static int fuse_file_mmap(struct file *file, struct vm_area_struct *vma)
 	struct inode *inode = file_inode(file);
 
 	/* DAX mmap is superior to direct_io mmap */
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_mmap(file, vma);
 
 	/*
@@ -2896,7 +2896,7 @@ static long fuse_file_fallocate(struct file *file, int mode, loff_t offset,
 		.mode = mode
 	};
 	int err;
-	bool block_faults = FUSE_IS_DAX(inode) &&
+	bool block_faults = FUSE_IS_VDAX(inode) &&
 		(!(mode & FALLOC_FL_KEEP_SIZE) ||
 		 (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE)));
 
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 5f8616c9eceee..e3519e554b87a 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1219,7 +1219,7 @@ void fuse_free_conn(struct fuse_conn *fc);
 
 /* dax.c */
 
-#define FUSE_IS_DAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
+#define FUSE_IS_VDAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
 
 ssize_t fuse_dax_read_iter(struct kiocb *iocb, struct iov_iter *to);
 ssize_t fuse_dax_write_iter(struct kiocb *iocb, struct iov_iter *from);
@@ -1230,7 +1230,7 @@ int fuse_dax_conn_alloc(struct fuse_conn *fc, enum fuse_dax_mode mode,
 void fuse_dax_conn_free(struct fuse_conn *fc);
 bool fuse_dax_inode_alloc(struct super_block *sb, struct fuse_inode *fi);
 void fuse_dax_inode_init(struct inode *inode, unsigned int flags);
-void fuse_dax_inode_cleanup(struct inode *inode);
+void fuse_vdax_inode_cleanup(struct inode *inode);
 void fuse_dax_dontcache(struct inode *inode, unsigned int flags);
 bool fuse_dax_check_alignment(struct fuse_conn *fc, unsigned int map_alignment);
 void fuse_dax_cancel_work(struct fuse_conn *fc);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index e9552be3637bc..3cb5f5a25b964 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -148,7 +148,7 @@ static void fuse_evict_inode(struct inode *inode)
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		dax_break_layout_final(inode);
 
 	truncate_inode_pages_final(&inode->i_data);
@@ -156,8 +156,8 @@ static void fuse_evict_inode(struct inode *inode)
 	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		struct fuse_conn *fc = get_fuse_conn(inode);
 
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
+		if (FUSE_IS_VDAX(inode))
+			fuse_vdax_inode_cleanup(inode);
 		if (fi->nlookup) {
 			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
 					       fi->nlookup);
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index b31da3b021a5c..f2a01b288f60e 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -200,7 +200,7 @@ int fuse_file_io_open(struct file *file, struct inode *inode)
 	 * io modes are not relevant with DAX and with server that does not
 	 * implement open.
 	 */
-	if (FUSE_IS_DAX(inode) || !ff->args)
+	if (FUSE_IS_VDAX(inode) || !ff->args)
 		return 0;
 
 	/*
-- 
2.53.0



