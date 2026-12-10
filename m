Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917656;
	b=mWVWk3Tph+Y+1xP2ZuK8msL87fePlVhpn1dfpjY1DZeGGxTSyBVqmNe5q9yqRTF+nE3v
	 hlVASI2UhJA/fa1M1C79s9NbCUhsPRXABpmxuTpGqg2ksahpcD1EFiksBZbi3o2fjG8FX
	 SlOxBh6trZOJbv08VOSgS1gETZ085tsp+1c0hU7qF2y1AEuTnA/fcPOX+nP2pEOLCSKqA
	 nsa2rEjpiU5dPQ9pYmpOoZnErmrOcEYfUd6Nqljk/gSrq1h+n2d+T5LvjVeT20jg6yAlw
	 pGbC0PpGj9kx2QxQi0Q21iCfetoOLdaz+WedgJwZ7ZRgR5A4Op+YCz7GHldIdNMxpuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917656;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DHH+hN+xt9NJeoYsCjFAV3fbxsYQQsVQ15qercEZEZY=;
	b=4OvKMFtGB4maunD4u5+GMxOtQbKLTspftm2EZGExVk4KwZFu/4EBxQci1VQ41actGkT5
	 sh5ruTujL4FHt0+biqFMKgKzZyZBT7QnkcJ3qDJAxqKJz3sLySQaZFqDsR2pufSlGgg8Z
	 n5u5X7Hjmag/EM5j6y+8om+njX6+uk8gb7NWX6CqE4mMHkdKBMxMwZbp3WH+LPuHY/VfE
	 Jz9ovBCXkkoZ6jb6Fd79rhCL/04jtkwiX3Rba1BZacP244hWu934PFrGO0WXU/Q8N71hA
	 SlJWgCPWd0flr6g1bPZ8dd7Y1xpFOpoMrd2lxQ60HLev6dvUm+4XK0vJ434wWDINagA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OssW0ieC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 902D5606A31D;
	Thu, 10 Dec 2026 15:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OssW0ieC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B021F00936;
	Thu, 10 Dec 2026 15:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917656;
	bh=DHH+hN+xt9NJeoYsCjFAV3fbxsYQQsVQ15qercEZEZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OssW0ieCCWIfvQXvwbRyp2hJF14Y0Vb5p0NbTAbDMuYOmsFZN5PWi+0UzsqPc0o6e
	 ZT934fN4Wposyn4LJgyQodX3hFnSlL9I8sk2KqDpaMNkYsCPIURUhrZndU1Vo2tznR
	 ivNBKK7t1CE8j0ZYu/rBbsFBdkVTnWekmVI4TTv0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 306/443] btrfs: fix race between concurrent sync direct IO writes
Date: Thu, 10 Dec 2026 14:38:29 +0100
Message-ID: <20261210134028.245252539@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit ad4bb983915d8588dc9dd3aeb60cf58aff574e3b ]

If we have a direct IO write within i_size, we lock the inode's VFS lock
in shared mode, which allows for concurrent direct IO writes within
different ranges of the file, which is an important optimization for many
applications such as databases.

However if we have a sync direct IO write within i_size, it locks the
inode in shared mode and then enters fsync through the call to the
iomap_dio_complete() function from iomap using the shared lock. This
means that if we have another concurrent direct IO write that locks the
inode in shared mode and the fsync is in fast mode (the inode flag
BTRFS_INODE_NEEDS_FULL_SYNC is not set), the fsync does not wait for
the ordered extent created by the concurrent direct IO write to complete
before logging its extent map. The fsync code relies on direct IO writes
to create ordered extents and wait for their IO to finish while holding
the inode's lock, while the fsync should hold the inode lock in exclusive
mode. This means that this race can end up persisting a log tree with
file extent items that point to extents that were not yet written when
the log is synced.

Fix this by always taking the inode lock in exclusive mode if we have a
sync write.

This issue was identified by Sashiko in the link below, which identifies
two different races between direct IO writes and fsync. The race fixed
here is the second case identified by Sashiko in the link below. The first
race is already being fixed in a separate patch from Josef.

Link: https://sashiko.dev/#/bug/linux-ee047626-2fa7-46d5-b543-861136993fc7
Fixes: 939b656bc8ab ("btrfs: fix corruption after buffer fault in during direct IO append write")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Moved the direct IO write change from direct-io.c into btrfs_direct_write() in file.c, using inode and err in place of BTRFS_I(inode) and ret. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/file.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/file.c b/fs/btrfs/file.c
index d34407035b6a1..147d45528c645 100644
--- a/fs/btrfs/file.c
+++ b/fs/btrfs/file.c
@@ -1433,9 +1433,13 @@ static ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 	 * If the write DIO is within EOF, use a shared lock and also only if
 	 * security bits will likely not be dropped by file_remove_privs() called
 	 * from btrfs_write_check(). Either will need to be rechecked after the
-	 * lock was acquired.
+	 * lock was acquired. Also if this is a sync write we will need to fsync
+	 * and therefore we must lock in exclusive mode, otherwise we would race
+	 * with other concurrent DIO writes and the fsync would not wait for
+	 * their ordered extent to finish IO before logging the new extent maps.
 	 */
-	if (iocb->ki_pos + iov_iter_count(from) <= i_size_read(inode) && IS_NOSEC(inode))
+	if (iocb->ki_pos + iov_iter_count(from) <= i_size_read(inode) &&
+	    IS_NOSEC(inode) && !iocb_is_dsync(iocb))
 		ilock_flags |= BTRFS_ILOCK_SHARED;
 
 relock:
@@ -1450,6 +1454,13 @@ static ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 		goto relock;
 	}
 
+	/* Sync writes must use exclusive locking, see the comment above. */
+	if ((ilock_flags & BTRFS_ILOCK_SHARED) && iocb_is_dsync(iocb)) {
+		btrfs_inode_unlock(inode, ilock_flags);
+		ilock_flags &= ~BTRFS_ILOCK_SHARED;
+		goto relock;
+	}
+
 	err = generic_write_checks(iocb, from);
 	if (err <= 0) {
 		btrfs_inode_unlock(inode, ilock_flags);
-- 
2.53.0



