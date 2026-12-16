Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438511;
	b=V2xSfJs0tA5m9qBefgwt8X1wUVRrLA3XgAKcbdhsFbuBzAGOiTFCn+uXGLYfex7sjssZ
	 xMg46zCj0E2rTxZLTCJ3jnmDPXhzJSRNLLyN6fozU1fPt9SfdkUIFeo+FSVn4peet2Mlo
	 Ho8cJadKF+h/Ld3h7WaGWb8Mk7smad4UuHICszBqFZtYrIZDvmS9SQ5UJh80onaZuUZy7
	 EmIgzazpoiAudgTR9i/rBXwSncdaAyRPNFktcN90UfHMmXNtDDVfHwoAkk9acfH6LbRnr
	 jvxJSi+sW2KNrddGTJWUHMGhKMvizqKUdb34V0Bk3ZU7viN1hOnC8/EItDjYojTzjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cDMvJPUHRGcNeEYtGdGeD1F7SnevIQhHNXZDhoeF7Jg=;
	b=VcjOVp5yuyfnUmFq2+h1eJAtfdyJ9Ump/n2gBk4ZIuwwYY31Lh5Q+Rl3B0a17EN0MAdh
	 1GCuuZ9rrHYEixrJist8RqZNZIGaWzVQi1kkR91HE1GJYLoQAgYjpltI+Fd+bqFzIvTnK
	 58Y6K0XvVP8TZXzOGggBP/3JUgNgEApWAxrbDTxACva02WzHMKHHgvZQv7GEpzSzIyXjY
	 EUFogh4chTTyBrKg2fKUwA+7rcgtCiRS5Fy/YXI/Zl5eTZHcNWAiOb+SuoqSkV6smR7wc
	 Cz7hpzz14nOSCdojn5379jeWyU9pXEUXTfqmS7ks9ttcqC7B+7qVpe6rGrTgbqy0G3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bRCwvm6m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D8E606A322;
	Wed, 16 Dec 2026 16:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bRCwvm6m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5971F01566;
	Wed, 16 Dec 2026 16:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438511;
	bh=cDMvJPUHRGcNeEYtGdGeD1F7SnevIQhHNXZDhoeF7Jg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bRCwvm6mkJdfSwXwm8gcxBS/w5R1vCAbhVphDdSImNKwIc8dTWhQtk9DfO98xtDIx
	 TQ/QBBVRcFoUUbYw+Ca3aMDN/WktGoNnZE3sslTRzfmiomAJZhm/GvMIvAw3ilNudh
	 UXV19+8nk6rUJpl5fuVhAJkgPT8n19ZP9U2soa+s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 369/986] ext4: reject atomic writes on inodes that cant do direct I/O
Date: Wed, 16 Dec 2026 15:43:48 +0100
Message-ID: <20261216145338.075133771@linuxfoundation.org>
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

From: Tal Zussman <tz2294@columbia.edu>

commit a7fd013d368a4ae6480edcd12aa6827269011f9e upstream.

ext4_dio_write_iter() falls back to buffered I/O when the inode can't do
direct I/O at all, i.e. journaled data, inline data or verity. That
fallback runs before any atomic write handling, and
ext4_buffered_write_iter() doesn't look at IOCB_ATOMIC, so an atomic
write to such an inode is silently done as a plain buffered write with
no torn-write protection.

ext4_inode_can_atomic_write() makes it worse for journaled data by
advertising atomic writes for those inodes: statx() reports atomic write
limits and the file gets FMODE_CAN_ATOMIC_WRITE, so the write passes the
VFS checks and reaches the fallback. This is reachable with
data=journal, or with chattr +j on a nodelalloc mount. Inline data
inodes don't have the extents flag and verity files can't be opened for
writing, so those are refused before ext4 sees the write, but the
fallback would still accept them.

Reject IOCB_ATOMIC in ext4_buffered_write_iter(), next to the existing
IOCB_NOWAIT rejection, so neither fallback into it can complete an
atomic write non-atomically. Also require ext4_dio_alignment() to be
nonzero in ext4_inode_can_atomic_write(), so statx() stops advertising
atomic writes for these inodes and VFS refuses RWF_ATOMIC early. The
runtime check is still needed, as the journal data flag can be changed
on an open file.

Fixes: b7987a7d69a4 ("ext4: Support setting FMODE_CAN_ATOMIC_WRITE")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260909-ext4-atomic-no-fallback-v1-1-5a6b9539c002%40columbia.edu
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261012-ext4-atomic-no-fallback-v2-1-c4b30c60e500@columbia.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ext4.h |    8 +++++++-
 fs/ext4/file.c |    8 ++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3958,12 +3958,18 @@ static inline int ext4_buffer_uptodate(s
 	return buffer_uptodate(bh);
 }
 
+/*
+ * Atomic writes are only supported through direct I/O, so an inode that
+ * can't do direct I/O at all (journaled data, inline data, verity) can't do
+ * atomic writes either.
+ */
 static inline bool ext4_inode_can_atomic_write(struct inode *inode)
 {
 
 	return S_ISREG(inode->i_mode) &&
 		ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) &&
-		EXT4_SB(inode->i_sb)->s_awu_min > 0;
+		EXT4_SB(inode->i_sb)->s_awu_min > 0 &&
+		ext4_dio_alignment(inode) != 0;
 }
 
 extern int ext4_block_write_begin(handle_t *handle, struct folio *folio,
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -293,6 +293,14 @@ static ssize_t ext4_buffered_write_iter(
 	if (iocb->ki_flags & IOCB_NOWAIT)
 		return -EOPNOTSUPP;
 
+	/*
+	 * Buffered I/O provides no torn-write protection. The direct I/O path
+	 * falls back here for inodes that can't do direct I/O at all, so an
+	 * atomic write must be rejected rather than silently done non-atomically.
+	 */
+	if (iocb->ki_flags & IOCB_ATOMIC)
+		return -EOPNOTSUPP;
+
 	inode_lock(inode);
 
 	/*


