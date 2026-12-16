Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434741;
	b=4Nw9ZC1ILD7DGKMpYUOD9Djw4QCpIr9KPFpervhXb0g1tLCtHdF7o1SmaQR1eLDhhQ/c
	 y8lfjXFoiLYX/OV+DRMgMJm2m8pi6vUCXOHCJpZLPsrqMwbQcnhhfOuLHz1KG8DR24Ae+
	 gMYhOuFMxkX9VHzwZgXQbzBPvchu0wnR7kW1+1n69KqsxSikCBVOxEB3hQjb/j8UOwX+B
	 LuNFIQA4Rd6goB8BE7SbSSJamHfdPNxxucQh332+e6HJhgxKo1q/QAJHN1Q4nAUMhci4Y
	 CmviZ/T4N+3UwHP0fNrQsLdzo05MPL7NeZEBfM4SAYHNLPQLF7gEAZJw+gk86WLkWEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434741;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aB6kAPBCBO4hTDKfxD9JbdNK/Xb3jD8+NpcdPkTzxWY=;
	b=ozNGEwBNJEA5IDM0xSv+lbp0RghbTbL1rLEin9UAQ7K0FtQAgb6x3FFKWxMZGH6DulnP
	 SC+D+c+gqGBipHUSVXliwoTpsZ1d5bOef+XO4w42d39NxYOSrpF9341wgLPhS28rICHIT
	 CjhJXFwSbgoM1hEzus4XpuEGJ0/BCVUvDThxeP7QadcrGBscsdEwWSr262mrUcgftAHqe
	 oNE4fO7mdsFX7/Rv4veSDnYSWreOAcgxa+2gsopEdCmTTsfyjMdIVVqxoOi6rN2W+w77q
	 j22zaH+s/5pE0ag0dgDakyvr1hOK3MDKD1GJvIaWqLxWT4iO35iQxVtEPZkisGeGnpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjwtWWvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B94606A31D;
	Wed, 16 Dec 2026 15:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UjwtWWvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4571F00936;
	Wed, 16 Dec 2026 15:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434741;
	bh=aB6kAPBCBO4hTDKfxD9JbdNK/Xb3jD8+NpcdPkTzxWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UjwtWWvdELKovx+qGqhGMpB9cqlHwcX77k0UEqsXbA3lKhTbo/9BVMoR2uRYtb6df
	 jWf3BpfJ0056MDjWAnUaFfvlCARuMb3GzMeoenfi0fn9ewm7lQxinW6T74GEE74rok
	 JmaQzkkUtSufnbZUaWOv9P1diyTlHDhx8JqNKuK8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0413/1124] ext4: reject atomic writes on inodes that cant do direct I/O
Date: Wed, 16 Dec 2026 15:42:34 +0100
Message-ID: <20261216145352.735105985@linuxfoundation.org>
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
@@ -4071,12 +4071,18 @@ static inline int ext4_buffer_uptodate(s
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
@@ -341,6 +341,14 @@ static ssize_t ext4_buffered_write_iter(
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


