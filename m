Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383530;
	b=ThWUqwLJjrwYssHUlLU/68LboiXmg/8+FTPTERpvAtjQGSkjqT/ke+p8+45OJBnlam/x
	 +d46L+LfYVLJhxCbgfPldm+QnxihmXys3T1ngk95kPmn7chvm+yAUkqqmhrlK4W5QBZjE
	 tFaAfVIBafBRZV0u+061qxnnIUI/DedLfrde3v835d/QrBAZ7XSnaDBmiZLOXBEXyVGEN
	 AL09j2myEA6BlovVBQZU3vWmkyS09GxUdB3Dx/kdDHZCnoMM86jmmucPNn4J+ogCplapS
	 uIsVKlcVNM3407PB/qFBujT/itbkkheRLr71zrq4h/adSPzOfEMZ3YG5Y4ADcGBfzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Myvg7SRwk3vdUS1SudNqKx38T3lcY7befDm0a6GdG9s=;
	b=Aat0C9OzlduxHiyKrIuDKlyQbBZQgQlvz5ZX9TouOqcKwRvxB3s5Q/JtiV9DAru5zd8w
	 Mw2cgAo3k07gcvk+nvUtWKYpDkLvhh3yHpxWe0U6qjbWNV3jOf/Sy1RXnMRLhJdaAEqbM
	 RnkSv9Yl9fLgkPuWpYSFTR0PDM9ulI/5+9TDyakElwq3dG/50kGWGaupvKkWdprCDXSQB
	 h0gCCUEO1W4Cqe0Zp2i6DZH3jcsNcFBvS97uh2abkrndAB8H/zJox8hrh2Vu33mCqbQyy
	 kFCVoyNjhTs0FJ6N4RnnE7KihBqtkeaZ43Pj9iuy/1tdd/9TJEErvmTpG2GkntHP/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eQT2Fn1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19577606A32F;
	Fri,  4 Dec 2026 11:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eQT2Fn1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D4A1F00A0C;
	Fri,  4 Dec 2026 11:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383529;
	bh=Myvg7SRwk3vdUS1SudNqKx38T3lcY7befDm0a6GdG9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eQT2Fn1lQg9nKbvAAjfnYEVbvdsbMdt/FpAXTiU6uNFZuM69407C8Tc5gzUQXD5Xk
	 jowlBr2zxUnDSW3kUUkduy62z/3qCVtCUUv0W0Bq6zxJe7X6tytb5XEI2++bWpFUmS
	 /MkHMxJrNYR91lQMXAKZSrvl+L8w/bzD4epRJMx4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 260/555] btrfs: fix race between concurrent sync direct IO writes
Date: Fri,  4 Dec 2026 19:05:03 +0900
Message-ID: <20261204100619.020151009@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/direct-io.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/direct-io.c b/fs/btrfs/direct-io.c
index 68d553d477d5b..29b9a95423e2d 100644
--- a/fs/btrfs/direct-io.c
+++ b/fs/btrfs/direct-io.c
@@ -871,9 +871,13 @@ ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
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
 
 	/*
@@ -905,6 +909,13 @@ ssize_t btrfs_direct_write(struct kiocb *iocb, struct iov_iter *from)
 		goto relock;
 	}
 
+	/* Sync writes must use exclusive locking, see the comment above. */
+	if ((ilock_flags & BTRFS_ILOCK_SHARED) && iocb_is_dsync(iocb)) {
+		btrfs_inode_unlock(BTRFS_I(inode), ilock_flags);
+		ilock_flags &= ~BTRFS_ILOCK_SHARED;
+		goto relock;
+	}
+
 	ret = generic_write_checks(iocb, from);
 	if (ret <= 0) {
 		btrfs_inode_unlock(BTRFS_I(inode), ilock_flags);
-- 
2.53.0



