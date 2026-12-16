Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434681;
	b=gQf89N/xqAO4+89ziv2mGgeaIM8xZlwynU8yRPANdAEHcqwuh3D5aUuPaxhEXbctrgzg
	 nwxXVj3RmwQgGWA+Og0Ao5D57d/C92CUWoGV6q5N892sw3ZgZJZCylb87L8Cvr/M+OK+7
	 FK414/n+bsvfmEKOJFFo3mJQ1yXYH6fbPKUeDbDWwvVco+32X4z1BVb0egf+CBasYe97+
	 smkw0Uw2VHA0N6ypm57i9gVwEKH3U3lfzvcWyuNPUjrm1EjLFax6sTU9MnSO6YjFwtlVs
	 xTtugsabLryjvNcQjn93sf84zyk0oUIob+Nm8EUnA/l5YojbXt1kB5QZyt4eg8C3Rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JxvnHHXBs6WTaKbYVj+mzEUuX9Hh6+k2sDuE3RjhYmo=;
	b=odtwU+YFNKE7h/CpjpQ6KGNiug3TEgjtjf/3PigAsDTG+Dei+kawg0WzVbobZprKTEyH
	 M/Vx/GOh05Vlg1DK5dBaDGQ99A4W8O3TR5zb2HOOuKfVHdNy0IZEcgJ+PXJKeKKxQfAWQ
	 q5jh8ErbfneVnWbHwMqt67QZv+zptEGtD+wFjxeuW0bJleVaXYR0P11rAxQq8a4M5PHRm
	 vq5ODN9gcoCK0EvlHpdFw+qqPOQ4F3ylNh06z+gUD2dHUg5tJgLSHKzdgjHpZrqUeROR7
	 pvyxUQRaWYy8Ovb2PtkJaA1HWrgO0/4BgLRvkmX8mdgXEoVONVZGxNBo7G4c54hAMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=De7Fmbjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B8E606A339;
	Wed, 16 Dec 2026 15:24:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=De7Fmbjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF561F00936;
	Wed, 16 Dec 2026 15:24:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434681;
	bh=JxvnHHXBs6WTaKbYVj+mzEUuX9Hh6+k2sDuE3RjhYmo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=De7Fmbjo8M4BH0O8GitbPBnKcLh+s7KwNCdi5bBwvIippWKyDCtfIlm7arae9f9fB
	 tMs+fxPC7e84hlzgFckQuaPUtV0sBCkdZIgr0Ad1SvX7/VwVxiifeKQjzckmGatOyd
	 T1p0KNoi858xkCkfY5mxPkZyJLYQ0rFpeWxYOR8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0431/1124] ext4: dont advertise atomic writes for DAX inodes
Date: Wed, 16 Dec 2026 15:42:52 +0100
Message-ID: <20261216145353.214562805@linuxfoundation.org>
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

commit d4e9b9bb1e3848b139174c4fb268c3f19e707982 upstream.

ext4_file_write_iter() hands DAX inodes to ext4_dax_write_iter() before
any of the atomic write handling, and the DAX path neither checks
IOCB_ATOMIC nor provides torn-write protection.
ext4_inode_can_atomic_write() doesn't exclude DAX inodes, so on a device
that supported both DAX and atomic writes, statx() would advertise
atomic writes for such an inode and the VFS would let an RWF_ATOMIC
write through to a plain DAX write.

No DAX-capable block device advertises atomic write limits today, so
this isn't reachable. When XFS gained its corresponding check, Ritesh
Harjani suggested excluding DAX inodes in ext4 anyway [1], so that what
is advertised matches what the write path can do. XFS does the same in
xfs_inode_can_hw_atomic_write() and xfs_inode_can_sw_atomic_write().

Link: https://lore.kernel.org/linux-ext4/87a54e4cdn.fsf@gmail.com/ [1]
Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261012-ext4-atomic-no-fallback-v2-3-c4b30c60e500@columbia.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/ext4.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4074,12 +4074,13 @@ static inline int ext4_buffer_uptodate(s
 /*
  * Atomic writes are only supported through direct I/O, so an inode that
  * can't do direct I/O at all (journaled data, inline data, verity) can't do
- * atomic writes either.
+ * atomic writes either. DAX inodes bypass the direct I/O path entirely.
  */
 static inline bool ext4_inode_can_atomic_write(struct inode *inode)
 {
 
 	return S_ISREG(inode->i_mode) &&
+		!IS_DAX(inode) &&
 		ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS) &&
 		EXT4_SB(inode->i_sb)->s_awu_min > 0 &&
 		ext4_dio_alignment(inode) != 0;


