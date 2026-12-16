Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434749;
	b=BUkjyzFdt+GIZOETYxzs9lhd9jtmRy0H26Y123eKvXRAaZqT3ItkwBAaO85FKenFdeGk
	 0GwfRqEU3c5k0Fr8Q9jV8Uk3hK4XYz/DuUqwXODRgYXKB4B80AxP0ozSygQmKlcwR4/6P
	 5eqsaBXSWmRcfk8hTQrZC4WyDGNMhxoxoixfudWt+N9uehWbVMs0RDQ0HHHzP2+qiqFP+
	 SYXCkXuUb9f3n4bDlVpV+KQom0nw7mfv+Y67JqnPd6dIYW12CJri6iWD6kUwzZ4KCFSaS
	 rF39l2n8Os3vuAYyWh+OTwQeNYbs043gwA26vaCp0NMSNbrUsmP6eda8YBD7M16saOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+hhcLxJ+zk6Q5/T/dxNklt3d44YumOCzPq7vSCz86Ak=;
	b=XmLl2laCIl8XNKwjAW4hTsfMFjArkvLfc7z8hHtgSbLQpqm84MYioCxu+9d/C2GoizQs
	 Ik4H2pBkpRznufTKyAK4I5AEf9eeZ2moB9SPmAPdgutTkFADnpDWUpG19Erh2iJTpeZ3H
	 nvxCS9UBkCleypTg2iMF1EKVNGhKoFIOvlyt8uqAcsO27xPAy8JUCW3x/YrQCNGrRLL7n
	 +GL8/4f/npWhvrIKTnoL5kglReurJxZukPdGEJb3mzH4oCIBKgJfNayHM48XGxnjlzs0p
	 rZgu2fxlGNeafFoR3btsw3DS4uKngUi8PaH7x9AyHrqMvnWxVggt1KgESYmByy20h0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5jOlZ2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63334606A322;
	Wed, 16 Dec 2026 15:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5jOlZ2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA54D1F01568;
	Wed, 16 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434749;
	bh=+hhcLxJ+zk6Q5/T/dxNklt3d44YumOCzPq7vSCz86Ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5jOlZ2Y03NNBvy0BmZeam/XRz72iWEk9pY2duWXHLvoe1YYkUO6nS2+VWjhwstZz
	 Ljp1t3EvgKDks7ekY6ZCJhOgmGLEpEokKB0q/qtedJeOFjgoWWe2Ef3mXXf/EU8aQk
	 NP9egy8MEHysFkdHDIF2sCkq2LfeUT/Rzr+EG2Rc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baokun Li <libaokun@linux.alibaba.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0416/1124] ext4: skip eof zeroing when the zero range covers the eof block
Date: Wed, 16 Dec 2026 15:42:37 +0100
Message-ID: <20261216145352.808794625@linuxfoundation.org>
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

From: Baokun Li <libaokun@linux.alibaba.com>

commit f0872c44eda1f936b766bf87a384286986ef1b7c upstream.

ext4_zero_range() drops the page cache of the range before allocating,
to avoid exposing stale cached data.  However, the dropped page can be
read back by the eof zeroing:

  fallocate(fd, FALLOC_FL_ZERO_RANGE, 0, 4096)
    ext4_zero_range()
      ext4_truncate_page_cache_block_range(0, 4096)
        truncate_pagecache_range(0, 4095)
          truncate_inode_pages_range()
            delete_from_page_cache_batch()  # drops the page
      ext4_alloc_file_blocks(..., 4096)
        ext4_block_zero_eof(512, LLONG_MAX) # not block aligned
          ext4_load_tail_bh()
             __filemap_get_folio(FGP_WRITEBEGIN | FGP_ACCESSED)
             # FGP_CREAT reads the dropped page back
             # zeroes [512,1024), marks the buffer dirty
        ext4_map_blocks(...)  # converts the extent to unwritten
        ext4_update_inode_size(4096)

The bytes below the old EOF keep the stale disk content.  The page is
left dirty, so read() returns old data while O_DIRECT reads zeroes, and
a write into the same block is not converted and is lost until the page
is dropped:

  page [0, 4096), 1k block size, file ends at 512
   0            512          1024                      4096
   |--- data ----|-- tail ---|---- zero range ----------|
   | old data    |           |                          |

For example:

  $ xfs_io -f -c "pwrite -S 1 0 512" f
  $ sync
  $ fallocate -z -o 0 -l 4096 f
  $ xfs_io -c "pread -v 0 16" f  # old data, not zeroes

FALLOC_FL_WRITE_ZEROES hits the same path.  ext4_issue_zeroout() zeroes
the block on disk without updating the page cache, and the block stays
written.  Therefore, writeback of the dirty page overwrites the zeroes
with old data.

Since the whole eof block is converted to unwritten or zeroed out,
zeroing it here is redundant.  Therefore, skip the zeroing when this
allocation covers the eof block entirely.

Fixes: c4602a1d09ec ("ext4: move zero partial block range functions out of active handle")
Fixes: f4265b8d32c4 ("ext4: add FALLOC_FL_WRITE_ZEROES support")
Cc: stable@vger.kernel.org
Signed-off-by: Baokun Li <libaokun@linux.alibaba.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261022122625.1744363-1-libaokun@linux.alibaba.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/extents.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4660,8 +4660,15 @@ static int ext4_alloc_file_blocks(struct
 	credits = ext4_chunk_trans_blocks(inode, len_lblk);
 	depth = ext_depth(inode);
 
-	/* Zero to the end of the block containing i_size */
-	if (new_size > old_size) {
+	/*
+	 * Zero to the end of the block containing i_size.
+	 * Loading the eof block back before it is converted to unwritten
+	 * or zeroed out may leave the page cache inconsistent with the
+	 * disk, and zeroing it is redundant, so skip it.
+	 */
+	if (new_size > old_size &&
+	    !(in_range(old_size >> blkbits, map.m_lblk, map.m_len) &&
+	      (flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN || alloc_zero))) {
 		ret = ext4_block_zero_eof(inode, old_size, LLONG_MAX);
 		if (ret)
 			return ret;


