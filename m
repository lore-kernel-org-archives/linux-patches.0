Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916047;
	b=ASCMDC8vvStJdM5PW1i8YvQF/3P9iSOnCqAroHNFLd+Zr55APO+iESRGLsftRBQRml+U
	 LVTehB/rntrwlNKsNRB6oglH0j4eE/1WVnZw1GvNi8yhLDiHYakgJDQWoaLGyuf7gO40V
	 2fQqCKsiecpetEXb2NzPuYiLSokRLR7Fui0v0nsE4fP80SrkpWyAUfZ9KPZ55RdPyJPmH
	 BMnIBBanfHIQew7jHWGJCHMjOS+Kf/E/0ynwxtJdHxxwcxbbNh+onoB6c5M50OPXjovX2
	 R3L0ovtyNbiJH3v47Ow8TwD0b5Alax9JEUvKoWod7bH006Lb9dSyMldMsCeDPh5X/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+jpiIAKDMT9EzUkR2WE0AX7qBndQNOqYqJ0c/aclVc=;
	b=4Wcg4xjqYwJClzAECv0x3Jq2B1xqI7U8M6J3DCkNnt0y3DeD31UNXDpUlPENmC5aS+ip
	 pIs7meQY4GvjnhD5kx6cDLPMRmXd3ufvVOXprUSncCZ1qaa63jYbv1OOuyfRp4x5D9E/H
	 f3/1dmMJYHmZWYisOXPFluAZN9FivXzddNNzbj7VMD/fk2Y5nsmRJ6cZcXKJgrck3hZ5C
	 +B47eeK9TXyg5Rq+6wOjdn+pb049oGFoINLhgB3mfXMRObWgjJLnlPX+XrZHs8SFRIr87
	 BkOoBjdeW9p6clImleXunzmzuGtnDtC4g9/pJB+ors5n7StTEkKMhJ0RCGviVp2GNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DyFE6YTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04ED0606A330;
	Thu, 10 Dec 2026 15:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DyFE6YTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C7B1F00A04;
	Thu, 10 Dec 2026 15:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916046;
	bh=B+jpiIAKDMT9EzUkR2WE0AX7qBndQNOqYqJ0c/aclVc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DyFE6YTImjpPq0ulH6rzW9gJJqtP0o+oiOoKVvOOa23G4RNfF3lpV8V/wAFfCqTuJ
	 FrISSOFOQjq6ords0kHCQKiAQ4eddMg5lTH1KEZPp2BwoEzns35Vlen0P34BW0QXjb
	 UVjQlV2IIptmQJBo8rDnEV4pyXgXWZX7PEusAs7M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 243/502] btrfs: fix fiemap merging compressed extents
Date: Thu, 10 Dec 2026 14:36:31 +0100
Message-ID: <20261210134029.655255352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Applied the upstream hunk verbatim at the original location of emit_fiemap_extent(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 536c400e5964f..6d28cce43266b 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -2685,7 +2685,8 @@ static int emit_fiemap_extent(struct fiemap_extent_info *fieinfo,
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



