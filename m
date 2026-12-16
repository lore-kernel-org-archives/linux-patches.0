Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438552;
	b=5MkF2WpSYeJFb+zV4dPjrFzd6tgr7bQfG42suxYMLTt863mvDMNcm/HIspw8CDEu5Prx
	 FGUuGSq814mJ7dpOCzf7Lab5Nip+wumWayilYelzupRClaiQ7MBV/vbVlEFixteuZN894
	 yrst9fYkplaIUELXAVFy1d4dkgUrzrsmjAuw3Wq4WQq2Xi4fnnNKH1exIMk/1ZKmqLj+G
	 roKQumgFfBi4dBoY3OdfaVen0jhXZvBJMTG2sSVLrJpqzhdhpGYdGM8ywhB+qlcBtomlO
	 TzsjzYQH8qYwO3mXOYYiVA/6slAGh6tTh2/2eqsDOPO8OJFom9aEJzpBxIcipHXGeLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wqZ7cDq0Mno5rWF4+LLhaO1vRiE3Gr4zufN53kATxI8=;
	b=pFLyuESlMIoc6Kv6ix8c0ohEMaJ5GJZFl2da2QC+qRHsmSaYgc9M/L94m/PXYujYRTt+
	 JbBzibgj4y7tRVCYLrtnR99avRKbDxF7/mgusdgIQVmM2lUjwXXdnFS4vs0IDZGYClr/v
	 WtTDRn8FlZzAtTBo+SnoQ68cRAfZNgxyDPvGdNJ8G1z9qjhXqkFGGGxla4rsg/tZaxk2h
	 ZpLewkxar+d3F/drTn6BLdoBbv8Vhpl6SXXpXgVeQAcw13jRqWgwlTe1l5zzzLVKjZ2Rt
	 YrC+2QkJ2o4rlhsQiShcEJD2bKGyw538Zy+sflFPrfXe9ETmoHV7W11tV72tBpUPf6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gdJ4y76M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECBA606A31D;
	Wed, 16 Dec 2026 16:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gdJ4y76M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B3661F01567;
	Wed, 16 Dec 2026 16:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438552;
	bh=wqZ7cDq0Mno5rWF4+LLhaO1vRiE3Gr4zufN53kATxI8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gdJ4y76MuOJOcTgvXxd5MKPqB9Hjk6Z0SkBeohEdDvz0JG/IkIJFF423Xv9N0N0fq
	 /BEdEbuC/nPCUDrb0UUjHKqWvvni0KBdA2aRN6n4c9lU+nJaEha3XODZo5XqxwIjwx
	 PXZwyV4duZjIwv8rAw8vFKbPx7C2mgj2AIO0z8RA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.18 382/986] ext4: dont advertise atomic writes for DAX inodes
Date: Wed, 16 Dec 2026 15:44:01 +0100
Message-ID: <20261216145338.359479985@linuxfoundation.org>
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
@@ -3961,12 +3961,13 @@ static inline int ext4_buffer_uptodate(s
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


