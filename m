Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917354;
	b=gjcPI/900IdAl+tfGGmE+dhXNBgmHkqmLBMJ0zkZe9mw5nYj85cHDJGCrFxKIXFB7Eyp
	 ztviWMNQWU30MsShPsjwfhzltKTo30nF7hDIAngjvjSA34KBdt12+dfDlmw53CCnzNVPY
	 RA5jYoOwlyLXuoF3G72O19c253eraR3GZ5Wo+PN5Re/FW1vIWKGgdbuMKotKJbifGRkql
	 qvryNihoUgp5KFyJ9jI5bKZymtbv2KpAz3cYWATuyw+goNGe7JwwOYdBmQTN1zFyZqo3e
	 39B85gXQH0oBkSBu3QXoW5l3VC/Ik4VcrX76N8FHzwER2N1jDSJ0vtPFb3F9aqd5fOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GUSmUs9OaPWCsqN2XRBwRjGc7NES2rwL/qBAnPvJX3w=;
	b=srg02bmtwI5tGunk1iZzGxYO3MVeoJqbvXwDd+uJf5mf3ygnz3/iCLCdr0onP67RMNTj
	 kPwRNclaM1yPuvlQTu1aszsmHNyD4Bg3/QRUR92aaebYy/KiFYzyFzmE0HwfGHphSBo9C
	 90hKtINP0NmINDpP3Aow+Hbmz3lKpo4i+MPK56SBF+gsmqwJ3Yj3t2aAJ5seySsMOULuz
	 zIzeCyRGE4KF8+xnoJgRDZP4uCziXD99p5uBt1ZVyRLgzEsyF/ZfAtFZWMbFkfQdGiZF5
	 yQY49XylEPG7Z3tfpLIS2l0A3mwM95MrW5e9Urxw4yjxjxkXZvjtCafGe3UciQAb3dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXBsFMFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810D0606A31A;
	Thu, 10 Dec 2026 15:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RXBsFMFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D26E11F0092B;
	Thu, 10 Dec 2026 15:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917354;
	bh=GUSmUs9OaPWCsqN2XRBwRjGc7NES2rwL/qBAnPvJX3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RXBsFMFrEA6pYM2+6LcwCIXDo8ITi0Kpk9fhyuesnfD4sf3OTPWVAo1tV96e3dmfU
	 QqB/loXNXGvcVU6wRdgdViRLckflO4Sjr7XJG+08WV+nWzRQK0XJHxsavhtXD3J75I
	 k6y3BzMGWD2FYExGPlL7lg9OnmKBfH0Ub2zb206E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 201/443] btrfs: fix fiemap merging compressed extents
Date: Thu, 10 Dec 2026 14:36:44 +0100
Message-ID: <20261210134025.475256833@linuxfoundation.org>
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

[ Upstream commit 980fbbd041ac2538fdbe7cfda4253dfc28fdcad1 ]

Compressed extents are never supposed to be merged by the fiemap code and
reported as a single extent, as each extent's content comes from a
different compression stream and has its own header and context.

We currently rely on checking the logical and physical address adjacency
to prevent merging compressed extents but that is broken. Consider the
following reproducer which explains why the merging happens:

  $ cat test.sh
  #!/bin/bash

  DEV=/dev/sdi
  MNT=/mnt/sdi

  mkfs.btrfs -s 4K -f $DEV
  mount -o compress $DEV $MNT

  # Do a write that compresses to a single 4K extent and represents the
  # maximum compressed chunk size (128K).
  xfs_io -f -c "pwrite 0 128K" $MNT/foo

  # Sync to flush delalloc and allocate the 4K extent.
  sync -f $MNT

  # Now allocate a 124K extent in some other file, which will be adjacent
  # (to the right) of the 4K extent previously allocated.
  xfs_io -f -c "falloc 0 124K" $MNT/filler

  # Do another write to the main file at its current EOF that is
  # compressible and fits in a 4K extent.
  xfs_io -c "pwrite 128K 128K" $MNT/foo
  # Sync to flush delalloc and allocate the 4K extent.
  sync -f $MNT

  # Run fiemap which should report 2 encoded extents, each with a
  # logical size of 128K.
  xfs_io -c "fiemap -v" $MNT/foo

  umount $MNT

Running this, fiemap will report a single extent:

  $ ./test.sh
  (...)
  /mnt/sdi/foo:
   EXT: FILE-OFFSET      BLOCK-RANGE      TOTAL FLAGS
     0: [0..511]:        26624..27135       512   0x9

Fix this by never attempting to merge extents if the flags contain
FIEMAP_EXTENT_ENCODED.

Fixes: 4751832da990 ("btrfs: fiemap: Cache and merge fiemap extent before submit it to user")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Applied the one-condition change to emit_fiemap_extent() in fs/btrfs/extent_io.c, because the fiemap code has not yet been split out into its own file in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index c2ad6cafb33ad..fb649eef94a3d 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -3620,7 +3620,8 @@ static int emit_fiemap_extent(struct fiemap_extent_info *fieinfo,
 	 *
 	 * 3) Share same flags
 	 */
-	if (cache->offset + cache->len  == offset &&
+	if (!(flags & FIEMAP_EXTENT_ENCODED) &&
+	    cache->offset + cache->len == offset &&
 	    cache->phys + cache->len == phys  &&
 	    cache->flags == flags) {
 		cache->len += len;
-- 
2.53.0



