Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434668;
	b=B1Fn88UyBNvZifDJPZShLso3bYvVrqqe5pvYMwSJ4mQwyP7burN6QJIt5nbDTRPUMeTx
	 bPjY2L6QFn8lfBXHDxv3pLRo09lUn6lGCarVxT5SaFM/+9irt3d1FDTalYTmbyBr+YNxj
	 EXh95mruN3K0PQHJxkRlbJfyzolAYcxWcUNN2oUa58zpj8EQWg7zGDtKmrqple2LmP6nD
	 1ljgj8MB7KBEV0eo/sOv1XMF0Bdkc/phref/B6lh8s+IBnHu2A1xK3l+VkC9O9JH8a4N0
	 E5oGtLJMP+4Z7P83x7dmYZTnr5aVoHa3TudQFUfas08sGG/Gie1pCkdZ1uqosNKKQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vXNJh8FMLz6N86s6YhQHIZy+qSluT3RhaO+AG49FPWI=;
	b=tWIM5C9eN0L7kjEOywsZbXbeOeeId9XHzJtm5LOLAabn6BOR0SvcAn6iXNgEff2k8D7H
	 8LsowlqUbaumC7tp1cb3tmu1OqW6uxsJj2Ojy96AW7L+aYXnLMHrqtdxNqfmH0NZzlxSU
	 W+vOO4wgGklLaGDOpXiciDLntX9jlW0lkquMxf4j+JQ4c8jejaBIBpDISba5Z37sZZ1Ke
	 cpbc2tcUXYnSw+fnCFrldBEhncPpx0dqS5GcJqId9soLsQNHl9PkPrKh56fT7u3ekNse4
	 fB+94/bZkAX2c53BPlUEfHYyvVy2iTDz1vboEygQZSVVT+X/f+ukHvpzzfXFyC0EUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUu6Dzbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253B4606A33A;
	Wed, 16 Dec 2026 15:24:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUu6Dzbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F39571F00936;
	Wed, 16 Dec 2026 15:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434667;
	bh=vXNJh8FMLz6N86s6YhQHIZy+qSluT3RhaO+AG49FPWI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sUu6Dzbh8wgEvJ1rLmBRNxne2P1d/guau5VQD1zS/B4AMIX2zL5jSd+PIfdoU+oGV
	 mljHDYQU8hplQtcdByJIRmFZ87DOP1WUEvqONwEYiXgOyQ9C/ClL87m+/TKyOfp/SZ
	 kIEwrKO9r6mkBdSLmZ4wt3y3KNpK91aDfMOAtvGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+03afbb29537f0336b7ad@syzkaller.appspotmail.com,
	Jan Kara <jack@suse.cz>,
	ThangNN99 <ngocthang2710.1999@gmail.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0409/1124] ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()
Date: Wed, 16 Dec 2026 15:42:30 +0100
Message-ID: <20261216145352.632109936@linuxfoundation.org>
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

From: ThangNN99 <ngocthang2710.1999@gmail.com>

commit bb94c7a5d31b9a5ea2237ef53d050ddd29e2cf74 upstream.

__ext4_get_inode_loc() looks up the inode bitmap bh while holding the
lock on the inode table bh:

  __ext4_get_inode_loc()
    lock_buffer(itable block)
    sb_getblk(inode bitmap block)
      __find_get_block_nonatomic()
        folio_lock(bdev folio for bitmap block)

whereas block_read_full_folio() (e.g. userspace reading the bdev inode
directly) takes the same two locks in the opposite order:

  block_read_full_folio()
    folio_lock(some folio)
      lock_buffer(bh in folio)

With blocksize == foliosize this can't overlap, but once foliosize >
blocksize the inode table block can land in the same folio as the
inode bitmap block, and the two orders deadlock on each other's lock.
Use the non-blocking cache lookup for the bitmap probe instead; a miss
already falls back to make_io exactly as before.

Only ext4_reserve_inode_write() reaches this probe with a real inode
(ext4_iget() passes NULL, which skips it), and it normally runs right
after the read that loaded that same inode, so the itable buffer is
still warm and the early "already uptodate" return skips the probe.
The window needs the folio reclaimed between load and writeback, which
is why this is rare and why syzbot's bisection could not pin it down.

Reproduction status: root-caused from source and confirmed against
both syzbot stacks (inode.c:__ext4_get_inode_loc vs.
buffer.c:block_read_full_folio); the lock_buffer()/reserve_inode_write
path was exercised live (orphan cleanup on mount) to confirm reachability
and to confirm this patch introduces no regression there. The deadlock
itself was not reproduced locally -- doing so needs the itable buffer
genuinely reclaimed between inode load and writeback, which a small
single-shot QEMU test doesn't naturally produce.

Reported-by: syzbot+03afbb29537f0336b7ad@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=03afbb29537f0336b7ad
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: ThangNN99 <ngocthang2710.1999@gmail.com>
Link: https://patch.msgid.link/20260907155017.75543-1-ngocthang2710.1999@gmail.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4990,8 +4990,12 @@ static int __ext4_get_inode_loc(struct s
 
 		start = inode_offset & ~(inodes_per_block - 1);
 
-		/* Is the inode bitmap in cache? */
-		bitmap_bh = sb_getblk(sb, ext4_inode_bitmap(sb, gdp));
+		/*
+		 * Is the inode bitmap in cache? Non-blocking lookup: bh above
+		 * is locked, and blocking here would folio_lock() against a
+		 * block_read_full_folio() that locks bh the other way round.
+		 */
+		bitmap_bh = sb_find_get_block(sb, ext4_inode_bitmap(sb, gdp));
 		if (unlikely(!bitmap_bh))
 			goto make_io;
 


