Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914293;
	b=0zHnq8tB9IS4sAHCah7uSkKIwJa2BXXfLQVTdBDdfLja2nAnI8BS3EnG9QQMoHhrv703
	 97zXf9SwxqR9XPrcrz/cq6a5wUBsJ8wzwswk9iKIfwUMKC8e/Ws3btDn7d8RNSENBX53J
	 bD+H22aBx4nciWQApHLeO7pJp6oQmgebbyQ0K5ed1eCVf2nGP4mZLYbRvJmiYvVLqTA5p
	 6orvN46vmAbxeDRnwb0JlpSvjC/DtjuQ5UAHN+MAs7iYH2lt0htMyYTHR9kBxW+vuR9cc
	 ptUnoGlcARdJckdrZBjgqjEUOk0p1MPrvO40HS4fAxj2w/dQYvLBpQ6cz6IF2PhFXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KszPLEwZ/uxHGOgkl011Sy+pYZM30FYn/5gz5ZWsSxI=;
	b=tfq8YXv3HhbzSUJfU5PNZUtD839EJuZkaDD+yDLWHpyHoGado4esYv9fiGLiWt1oJhok
	 LsdP9zezcdt0m+IVD5V0ajzVj7cwk7YBYANEH6HqukoK3oRmDY4qQS1o8WrCo/15GgZEK
	 8HfrjExbxrdchTsOLK5uyJK2WC6irPOPF3vo06A3hz1keRSvB2wSasUdVwGTEGIw0+fxr
	 SnfeFSZN54w16XqERjnlsrjtEhCke/sTSH1R1jM2Dv0HrYVBnEX1xQDjSlG25ba13zTX5
	 NghYJQarIgeZCxm3KroQhlAcICb2KGULKKN6o2W4DRQbDpR/o4vbskSzLep6M1rC1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EJ6H/Do/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21419606A329;
	Thu, 10 Dec 2026 14:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EJ6H/Do/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7832B1F00936;
	Thu, 10 Dec 2026 14:51:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914293;
	bh=KszPLEwZ/uxHGOgkl011Sy+pYZM30FYn/5gz5ZWsSxI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EJ6H/Do/hBp0mG1fxYyJVaGmRIVBv2g0wcPw7bnCT4xB7hCfAWuJEfC2VkIigYsUd
	 eNZLs7XNiP9jKJ0h0Lnxnqkax7EQd/vG2XRCn/xCHfOjWTdlDPaowyIZhKnL984j0D
	 aocsZGhbLg9TZklI+mH996qtENHsNXxhpfijGy4o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 215/592] btrfs: fix anon_dev leak when snapshot creation races with a root read
Date: Thu, 10 Dec 2026 14:34:46 +0100
Message-ID: <20261210134037.924145742@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 3d636a60fcafca5fa70a5d419111708429c53d48 ]

[BUG]
When create_snapshot() fails after the new snapshot root is already
cached (e.g. by a backref lookup), an anonymous block device ID can be
leaked.

[CAUSE]
The leak call chain looks like the following:

 create_snapshot()
 |- btrfs_commit_transaction()
 |  \- create_pending_snapshot()
 |     \- pending->snap = btrfs_get_new_fs_root()
 |        \- btrfs_get_root_ref()
 |           |- free_anon_bdev(*anon_dev);
 |           |- *anon_dev = 0;
 |           |  ^^^ found the cached root, freeing the preallocated
 |           |      anon_dev and retry
 |           |
 |           |- root = btrfs_lookup_fs_root()
 |           \- return root;
 |              ^^^ now pending->snap is the cache root.
 |
 |- btrfs_orphan_cleanup() fails
 \- fail:
    \- pending_snapshot->snap->anon_dev = 0
       ^^^ clears the cached root's ID which is not the preallocated ID.
           Furthermore, the old ID is not released, causing a leak.

[FIX]
Make the ownership of the preallocated ID explicit: btrfs_get_root_ref()
now sets *anon_dev to 0 whenever it consumes the ID.

This makes pending_snapshot->anon_dev non-zero only if it has not been
consumed, so the "prevent double freeing" hack in create_snapshot() is no
longer needed.

Remove it, along with the now redundant anon_dev resets in
create_snapshot() and create_subvol().

Thankfully this is really hard to hit, the window is pretty small, so
it's just to make the ID ownership more explicit and consistent.

Fixes: 2dfb1e43f57d ("btrfs: preallocate anon block device at first phase of snapshot creation")
Assisted-by: LLM (planning and coding)
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/disk-io.c | 7 +++++++
 fs/btrfs/ioctl.c   | 8 +-------
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index e49072f7ea027..5f8b24ca928ab 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1276,6 +1276,8 @@ void btrfs_free_fs_info(struct btrfs_fs_info *fs_info)
  * @objectid:	root id
  * @anon_dev:	preallocated anonymous block device number for new roots,
  *		pass NULL for a new allocation.
+ *		If the ID is consumed, *@anon_dev is set to 0.
+ *		Otherwise the caller needs to release the ID.
  * @check_ref:	whether to check root item references, If true, return -ENOENT
  *		for orphan roots
  */
@@ -1362,6 +1364,9 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
 		}
 		goto fail;
 	}
+	/* The new root owns the preallocated anon_dev now. */
+	if (anon_dev)
+		*anon_dev = 0;
 	return root;
 fail:
 	/*
@@ -1396,6 +1401,8 @@ struct btrfs_root *btrfs_get_fs_root(struct btrfs_fs_info *fs_info,
  * @objectid:	tree objectid
  * @anon_dev:	if NULL, allocate a new anonymous block device or use the
  *		parameter value if not NULL
+ *		Check the comment of btrfs_get_root_ref() on the lifespan
+ *		of @anon_dev if not NULL.
  */
 struct btrfs_root *btrfs_get_new_fs_root(struct btrfs_fs_info *fs_info,
 					 u64 objectid, dev_t *anon_dev)
diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index aa49622cd302a..1583379c7b8cb 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -738,10 +738,8 @@ static noinline int create_subvol(struct mnt_idmap *idmap,
 		btrfs_abort_transaction(trans, ret);
 		goto out;
 	}
-	/* anon_dev is owned by new_root now. */
-	anon_dev = 0;
 	BTRFS_I(new_inode_args.inode)->root = new_root;
-	/* ... and new_root is owned by new_inode_args.inode now. */
+	/* new_root is owned by new_inode_args.inode now. */
 
 	ret = btrfs_record_root_in_trans(trans, new_root);
 	if (ret) {
@@ -896,11 +894,7 @@ static int create_snapshot(struct btrfs_root *root, struct inode *dir,
 
 	d_instantiate(dentry, inode);
 	ret = 0;
-	pending_snapshot->anon_dev = 0;
 fail:
-	/* Prevent double freeing of anon_dev */
-	if (ret && pending_snapshot->snap)
-		pending_snapshot->snap->anon_dev = 0;
 	btrfs_put_root(pending_snapshot->snap);
 	btrfs_block_rsv_release(fs_info, block_rsv, (u64)-1, NULL);
 	if (qgroup_reserved)
-- 
2.53.0



