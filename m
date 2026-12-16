Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439045;
	b=BiEmD1PyO0kXnwQBHk2I2vj8azdwpciNj4w2++idPKLZJlUMmy5F3JpAfrvN5Yvzcpvt
	 f1FjdOdHstieFwLvgtbc+TzTbW7Dn38m5w444d8QSOcTrLGS6NLaO4T92pj167Ogzqkpu
	 u6jMBy6tLRZk74xe8yc5n6f6sjCw5sAv72XQ7+fNf6trALd0hk6sxDkPZFoLK+RfBoSRl
	 3GDmdlvZFen27iMFCEvv56uSwDcqIFKAr6Hpbcq4BD20Fon15J4/fUXtdLhb8wxjVjNvc
	 Az9DZ0TS8SFdTuBZF4ybbAvikq5S/VqJjRkVgbEmEAV4mtPJIsvLEooy4ppvSzonCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h51SxHO0JliuXvJ10JCtPBQQsblHHMIocRTWcCmjGW8=;
	b=EujYk6JgqJahlywJrba7AbG4sCcst6dHb6lDLV6Sj9ENMr4zkJH+D3CrmxC26UjYVqKq
	 9W19dmokVd0QwcXNyKBPO9uqjipvgQBdE14xh0ysFEQb4ef6JZ450/HC77tsnuCwIN3r+
	 2uB8ZDYjsnfNGgXTmnvkK7W6ww6/+ngTa4orUrBG8kYrVCcMCLELBkVkHPrKNeHvIS0UE
	 CPHOHfNuW/ehngynAMe29y2njY53K1lj6ryxBhff6WB4E6pPnbwxmoF0jUznQnrdEcf5i
	 1H7d7FIW1lb4CihZdfUqOHrB5zv9zk3pBgtImWGNPkvgKGZekmEZ71CvReD36C/kghA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wxk077nA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4EA606A324;
	Wed, 16 Dec 2026 16:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wxk077nA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38761F01566;
	Wed, 16 Dec 2026 16:37:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439045;
	bh=h51SxHO0JliuXvJ10JCtPBQQsblHHMIocRTWcCmjGW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wxk077nAX5cBhoanPkx05xRPtl+wQfVsMd7XC9gvcCwYctbnkNXNk9X2ZxhQtg5nJ
	 5N+fRCsESGpzyYKLKLtVKO7YQOqmwYnwfIe1PqEMSwIGHJpcbEWUS1masH7SWdebB8
	 sM2k1XtctWKxovj59jYGBvQTj8Bb8uV5aRNlFnRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 520/986] fs: validate atomic writes after O_APPEND and limits
Date: Wed, 16 Dec 2026 15:46:19 +0100
Message-ID: <20261216145341.449327251@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit bca5d7312f3772083a84f1fd172d11b7fc893701 ]

An RWF_ATOMIC write on XFS with reflink can expose stale disk contents
if O_APPEND or RLIMIT_FSIZE leaves it sector aligned but not block
aligned.

XFS and ext4 call generic_atomic_write_valid() on the range that the
caller passed. But generic_write_checks() changes the range later:
O_APPEND moves the position, and RLIMIT_FSIZE cuts the length. XFS can
then fill only a part of a new block, and still map the whole block into
the file:

    block size 4096, i_size 512, O_APPEND
    validated:        0 to 4095
    written:          512 to 4607
    new blocks:       0 to 8191
    stale below EOF:  0 to 511

The fix used here is to validate an atomic write in
generic_write_checks(), after its range is final, and to refuse one that
was cut. XFS no longer picks the path of an atomic write by the
alignment of the range that the caller passed.

Fixes: f096207d3276 ("xfs: Validate atomic writes")
Fixes: 43c696f9d094 ("ext4: Check for atomic writes support in write iter")
Signed-off-by: Chris Mason <mason@kernel.org>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Acked-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Carlos Maiolino <cem@kernel.org>
[ sashal: Retained the explicit iov_iter_alignment() check for atomic writes on always-COW inodes. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/file.c    |  4 ----
 fs/read_write.c   | 13 +++++++++++++
 fs/xfs/xfs_file.c | 20 ++++++++++++++------
 3 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index c18010d1e1868..1259e02cc2739 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -729,10 +729,6 @@ ext4_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		if (len < EXT4_SB(inode->i_sb)->s_awu_min ||
 		    len > EXT4_SB(inode->i_sb)->s_awu_max)
 			return -EINVAL;
-
-		ret = generic_atomic_write_valid(iocb, from);
-		if (ret)
-			return ret;
 	}
 
 	if (iocb->ki_flags & IOCB_DIRECT)
diff --git a/fs/read_write.c b/fs/read_write.c
index 96528614d4f33..e1c139a4f3448 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1776,6 +1776,19 @@ ssize_t generic_write_checks(struct kiocb *iocb, struct iov_iter *from)
 	if (ret)
 		return ret;
 
+	/*
+	 * O_APPEND has moved the position and the file size limits have
+	 * shortened the write by now, so this is the range to validate.  An
+	 * atomic write is all or nothing, so refuse it if it got shorter.
+	 */
+	if (iocb->ki_flags & IOCB_ATOMIC) {
+		if (count != iov_iter_count(from))
+			return -EINVAL;
+		ret = generic_atomic_write_valid(iocb, from);
+		if (ret)
+			return ret;
+	}
+
 	iov_iter_truncate(from, count);
 	return iov_iter_count(from);
 }
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index e00b6c2b7af06..9a09a4b34ed4a 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -890,6 +890,20 @@ xfs_file_dio_write(
 	if ((iocb->ki_pos | count) & target->bt_logical_sectormask)
 		return -EINVAL;
 
+	/*
+	 * An atomic write is at least one block long, and generic_write_checks()
+	 * refuses it unless its final position is a multiple of its length.  So
+	 * there is no unaligned case to handle for it.
+	 */
+	if (iocb->ki_flags & IOCB_ATOMIC) {
+		if (xfs_is_always_cow_inode(ip) &&
+		    (iov_iter_alignment(from) & ip->i_mount->m_blockmask))
+			return -EINVAL;
+		if (xfs_is_zoned_inode(ip))
+			return xfs_file_dio_write_zoned(ip, iocb, from);
+		return xfs_file_dio_write_atomic(ip, iocb, from);
+	}
+
 	/*
 	 * For always COW inodes we also must check the alignment of each
 	 * individual iovec segment, as they could end up with different
@@ -902,8 +916,6 @@ xfs_file_dio_write(
 		return xfs_file_dio_write_unaligned(ip, iocb, from);
 	if (xfs_is_zoned_inode(ip))
 		return xfs_file_dio_write_zoned(ip, iocb, from);
-	if (iocb->ki_flags & IOCB_ATOMIC)
-		return xfs_file_dio_write_atomic(ip, iocb, from);
 	return xfs_file_dio_write_aligned(ip, iocb, from,
 			&xfs_direct_write_iomap_ops, &xfs_dio_write_ops, NULL);
 }
@@ -1100,10 +1112,6 @@ xfs_file_write_iter(
 
 		if (ocount > xfs_get_atomic_write_max(ip))
 			return -EINVAL;
-
-		ret = generic_atomic_write_valid(iocb, from);
-		if (ret)
-			return ret;
 	}
 
 	if (IS_DAX(inode))
-- 
2.53.0



