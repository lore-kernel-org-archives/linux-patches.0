Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434713;
	b=dnBfoRznh5Cd3L98rpYS1HaIJ1URT9FnvnEafxErXUNeQyOk8IA8zsz172mZBYSoUwwA
	 JdoHCGngrTjAQ32ih/g4LbSzWoaA8qVsY0QOXnmHBMzv4DBz/m4yC2TmGpYm00I7xz7Ye
	 3qi/0hWhOjbJi/iWg52zkEDiemGKiFDEK3FVcbu3Hr/KHTrdRVRXEVdU58C9wjCPoAybE
	 JPhIQT1hcGH+7jrQsx5Wzv6FWlqYdy5dIGZB+CP6NzogAcNBuZp7kkVYQFE9fuawItVME
	 OxIM3/l3ZYlFKfN8c4XUK2NsvLfxYfUrShFsOSdB79YLtwO8PXr1YUqN36Quwln1RZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RFMVkjmpNvNF4LzUAeSlOtixuqsHFbNQsxCZISPEdYc=;
	b=WVOrJf7PC0vCi/1PVl/5HGsdQLrfFPyJftQgJsFpQw7APzwcXYqF3HR5jjdEILlxijlO
	 hyweLJOh8XWrvpqwEBaFv+NKy1z1/i9Rw0kGBFkxloPPCtQ2XO9Y9DSV0MVcgN1AC0AvC
	 hG5BWogRCaImt+qDrk2Am38i0M4TnUNAOwg/h7YBkUuxN5mqAPEDZ1Mq2eVCGF/R7fOMf
	 pG7g62FtOSA/d+XPJaNmqD/lQ1NYQdRvxElsYx2eqLZycQFJz0Pe8Hz8Y848HfqjX7DwF
	 3Bhj3b4R8UVfePFNxm1ceSG2kEeyg25OOrKZew06Xh9QzH0DTK8w5JaWkU/S8lRDyzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=brU4UUbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15305606A31D;
	Wed, 16 Dec 2026 15:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=brU4UUbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6404C1F00936;
	Wed, 16 Dec 2026 15:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434712;
	bh=RFMVkjmpNvNF4LzUAeSlOtixuqsHFbNQsxCZISPEdYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=brU4UUboAPAbcs6XlmuPe7L/Z+kUd+XAgKVREpCqPgbVwaPty7HLjVMeQH64ocDY2
	 Meoig5B58jrCDV3SmOx3qnvD3JNyihQjlZjCsB78yNCi2/639nw6I6QAj8ZSB5faug
	 muT5WqfDVNWwgTZXLiuN7rfvPNt/MKyLDj+m3mEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Filipe Manana <fdmanana@suse.com>,
	Mani Tofigh <mt4022@columbia.edu>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 7.3 0441/1124] btrfs: fix loss of fsynced file after link into new dir and unlink
Date: Wed, 16 Dec 2026 15:43:02 +0100
Message-ID: <20261216145353.486744670@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Mani Tofigh <mt4022@columbia.edu>

commit c0c1d820ec6485511775521d7b9368a5ca5ef901 upstream.

If we create a file, add a hard link to it in a new directory, remove
its old name and then fsync the file through a file descriptor opened
before the unlink, the file is gone after a power failure.  Example:

  mkdir /mnt/A
  fd = open("/mnt/A/foo", O_CREAT | O_WRONLY)
  mkdir /mnt/A/B
  ln /mnt/A/foo /mnt/A/B/bar
  unlink /mnt/A/foo
  fsync(fd)
  <power fail>

After log replay, B and B/bar don't exist and the file is gone.

The fsync uses the file's dentry, which is still the unlinked A/foo.
The inode is new, so btrfs_log_all_parents() finds no parent in the
commit root, and log_all_new_ancestors() then takes the fast path for a
single link.  That path walks up from the dentry's parent A and never
logs B.  On log replay the inode ref for B/bar is skipped because B
doesn't exist, and the inode ends up with no links.

Fix this by not taking the fast path when the inode had a link, unlink
or rename in the current transaction.  The slow path finds the parents
from the inode refs in the subvolume tree and logs B and A.  Also return
early for an inode with a link count of 0, which has no parents to log.

The problem is old, e.g., v7.1 has it.  It was hidden by a transaction
commit fallback between commit 0f24ea456ae1 ("btrfs: tracepoints: add
trace event for btrfs_log_all_parents()") and
commit 36f9aafa46f5 ("btrfs: fix unnecessary transaction commit fallback
from btrfs_log_all_parents()").

With the fix, the file survives log replay.

CC: stable@vger.kernel.org
Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Mani Tofigh <mt4022@columbia.edu>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/btrfs/tree-log.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -7510,11 +7510,18 @@ static int log_all_new_ancestors(struct
 
 	trace_btrfs_log_all_new_ancestors_enter(trans, inode);
 
+	if (inode->vfs_inode.i_nlink == 0) {
+		ret = 0;
+		goto out;
+	}
+
 	/*
 	 * For a single hard link case, go through a fast path that does not
-	 * need to iterate the fs/subvolume tree.
+	 * need to iterate the fs/subvolume tree. But not if the inode had a
+	 * link, unlink or rename in the current transaction, since the dentry
+	 * used for the fsync may then be an unlinked one.
 	 */
-	if (inode->vfs_inode.i_nlink < 2) {
+	if (inode->vfs_inode.i_nlink < 2 && inode->last_unlink_trans < trans->transid) {
 		ret = log_new_ancestors_fast(trans, inode, parent, ctx);
 		goto out;
 	}


