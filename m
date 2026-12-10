Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910703;
	b=usJPaxl0OY5uK6WkBuBJRoxu5Nu9VXW12l/qOQXZfCWTZ8go1S2zqtV4ck1+vOuPc/Dg
	 ozDlVAqJIQQQOlZiMPw4aZ/j4M7gsN3rvEsvFekUCZentCj1x0424Nj6AcXTH/fbDCluP
	 AJiWftmOOo3jCItBy5uhHzWIIptZasHCrdMtHIIA7fRhm77DmY2yNvQW15YjdZsxiDU0w
	 kQTvVfJVhJbrqzqbm2S8FXQ1HDA8nPQavcN33SJUXImdibFntsRvxP1pzC+rrW8M+O49/
	 HRAHh4f6XaqnC8UEdtSVHZ0OiDe4nl5iFo5OAR0xN4yMvSUD8Pd8RCPUTgzXOBJioJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910703;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3XEGC8d7OPfx1A0G85TSkkm49aPgUhn4IJvgcYWHeuA=;
	b=NY7geLnakLkg5VpwPOLEKq0xH3iABib0cuGdnKXLZUHPQagNsVyem5liCpKSuRwb9uVD
	 PKk2AO9I8OSrQdg5yuQew0n0n6nvEU58ODUgzxGVUXz/Lnq9iTGLBVLGvdTWxHN4Yvzv9
	 M44fhophSYce6EpKgGteq0TWoQ1l8yFq20ZxrCrZmpiB9F/wkV3dSQ8u/pTqELyFT2oe4
	 YTpvPvZLn5ESsoloz0QRcYfOG7VZz9xX8cKKfxFjZp+apjuE002nR7FMG22MdensiJEXl
	 qrR/llTN1yUSzPLpSqTQvdACD9KAwXig6ilU+QwRmAm8uTRgB2+GgtYk2yNP3pnjVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yvMAWD40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC11606A31D;
	Thu, 10 Dec 2026 13:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yvMAWD40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2521F00936;
	Thu, 10 Dec 2026 13:51:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910703;
	bh=3XEGC8d7OPfx1A0G85TSkkm49aPgUhn4IJvgcYWHeuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yvMAWD40VVB3FVh/I4pXbChKqhacIWvHpU2EMAUVN2vUmgcir2j5w8GLw3GJXZSIl
	 y9HzwB/Zam+DSqUJZ2EHoh420fakLqidB14benTCV2XCIcMsvZxPLC8TcSTwVw8vVi
	 XLdUb4FqUY5y70B4s0Z3/5V3nHwsiq84aW0noG30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 208/509] btrfs: fix anon_dev leak when snapshot creation races with a root read
Date: Thu, 10 Dec 2026 14:35:55 +0100
Message-ID: <20261210134028.883444685@linuxfoundation.org>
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
index b25028ba74f68..b7cb097f3679a 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1284,6 +1284,8 @@ void btrfs_free_fs_info(struct btrfs_fs_info *fs_info)
  * @objectid:	root id
  * @anon_dev:	preallocated anonymous block device number for new roots,
  *		pass NULL for a new allocation.
+ *		If the ID is consumed, *@anon_dev is set to 0.
+ *		Otherwise the caller needs to release the ID.
  * @check_ref:	whether to check root item references, If true, return -ENOENT
  *		for orphan roots
  */
@@ -1370,6 +1372,9 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
 		}
 		goto fail;
 	}
+	/* The new root owns the preallocated anon_dev now. */
+	if (anon_dev)
+		*anon_dev = 0;
 	return root;
 fail:
 	/*
@@ -1404,6 +1409,8 @@ struct btrfs_root *btrfs_get_fs_root(struct btrfs_fs_info *fs_info,
  * @objectid:	tree objectid
  * @anon_dev:	if NULL, allocate a new anonymous block device or use the
  *		parameter value if not NULL
+ *		Check the comment of btrfs_get_root_ref() on the lifespan
+ *		of @anon_dev if not NULL.
  */
 struct btrfs_root *btrfs_get_new_fs_root(struct btrfs_fs_info *fs_info,
 					 u64 objectid, dev_t *anon_dev)
diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 5245ee0413791..37ffee9c06bd9 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -712,10 +712,8 @@ static noinline int create_subvol(struct mnt_idmap *idmap,
 		btrfs_abort_transaction(trans, ret);
 		goto out;
 	}
-	/* anon_dev is owned by new_root now. */
-	anon_dev = 0;
 	BTRFS_I(new_inode_args.inode)->root = new_root;
-	/* ... and new_root is owned by new_inode_args.inode now. */
+	/* new_root is owned by new_inode_args.inode now. */
 
 	ret = btrfs_record_root_in_trans(trans, new_root);
 	if (unlikely(ret)) {
@@ -868,11 +866,7 @@ static int create_snapshot(struct btrfs_root *root, struct inode *dir,
 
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



