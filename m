Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441346;
	b=3W74s/DPTTwwJuDi+JriuPEjdRba/5RahOdouhN3idbcnxo/mOa/PlO0q+B5g2Z6cTtB
	 07+Gb6k5G8xu8FSisuDaNpVNAHV9hlPdUviaDrKhjuTIC0CKhOkMnfJMXeCJe4dtWfLrd
	 za0jspjpaXiNF9SBB6nz4UziblqGDssf54iT+s3YJg3gH4HWhHb7EDi9IzamHzFKbQrHf
	 HgcTth3HjbVhsHUCBOkO2V2jH4ezfNjjmgCZsEj68SmI17iGVBfZQ4C2e1aRqeukreNtO
	 nJsLE2CZ4r/bAyhHsd8YxJkJ7Vh1w3vjgr/LuQQu5cU1aDw32OVzg3kSsGdBSnw9KFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sgNT4fyd81bfofijbLb9rsLFPsqxEhAhB8Ce5bQVHJ4=;
	b=21ybIfeqLh/omMNk3dJbpPqBXqgEQb7s93eMSpA1vAagXhKToSCJChz3ME97M8BLbqUi
	 Qlcu3EJnlalGblpv2fL+1Rn0vnBvOJ33Gj/UCvXa9X3JkwFtlk7uRx4uYvfLsoww8uZpo
	 umJcMgwBP1RqfYaxI6FV/5Irj+I14Ift9boL6qH1uQBIT8hqYphC9vA2SFVRcuzm5XOLP
	 VgBQdg/MDQAiiWnhWIzXrqsl+EPjGW9yWBFmQ/mNFYU7di6dJ/mcuxkvTynRbFG+eJsPX
	 5UMhdoiNKTOXLjUGaqMuFlkWAZQdRNJ8bi//BJD2Zfh0EPTUnUJ3m34IhcTw+K/RbKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZpctNob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32794606A31D;
	Wed, 16 Dec 2026 17:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SZpctNob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856141F00936;
	Wed, 16 Dec 2026 17:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441346;
	bh=sgNT4fyd81bfofijbLb9rsLFPsqxEhAhB8Ce5bQVHJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SZpctNobvQ49wdcIaEwJKLaQ92Eq13HyI45ZWBeL6C4eE1eY0pb1NOf2zk79pr6l5
	 YzfO+RohC85VGjtb/78ASxFdP5686OWdqkr+b94TM9G37tKHcSUtv2Hthl76SH1RHh
	 GlXGD7Hb9YcLW/dQ/pTOMYxpkF+hMuKxCkT1LL7I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+03afbb29537f0336b7ad@syzkaller.appspotmail.com,
	Jan Kara <jack@suse.cz>,
	ThangNN99 <ngocthang2710.1999@gmail.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 6.12 343/747] ext4: avoid buffer/folio lock inversion in __ext4_get_inode_loc()
Date: Wed, 16 Dec 2026 15:46:53 +0100
Message-ID: <20261216145315.247087507@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -4507,8 +4507,12 @@ static int __ext4_get_inode_loc(struct s
 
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
 


