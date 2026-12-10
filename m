Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911041;
	b=iPG7UiEVvQvOw02zowJ78T+1Fb/UKVJQvgjkDqZxBHYF6O0+41yvVWMXe29QpPQOHGNg
	 8v/VxhaOFd+3IW2fUX4y1uPcgBpxyiHMqRvRjcQfjiGVHzRTZzEGHq16TnAdFjJ3zUUvE
	 vAO3qdtCc9jIYZhEyVOqaCfdkBANtVYu2L0Sj1F/azwfWebEMbM7/Ja1foeMzmB4GEAts
	 Lk8EcFsFfhg1UzbaI+jCYx82Yvr91xruHWoOdg/2DdMbBmsJ0Po2p5R37qN4E/wFYZA81
	 ZBdmCZ/YzXPKeGrTC2YPzYwBmVKuBrzz+cN74UujMYTPrrIXCwWjTy+kDLA/Dq0I2CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LrRVkGYXRPeEzaNi41Sy4HIQhZqVnMHOIT8t7T2nd8M=;
	b=Gai2j0eHx/kW8B/FbJgcNKE53NkNNWUXNB3PJit/Pmlhx4gfJRSCuQlyUm/L18ZLxWP8
	 0IKVVOtcGqdxRdByYRXb1RUlb4K4f8xYSVkbjf41uzOt5YfUbeysXYEjynN4B4cDU4PM8
	 FksNkqrQjlim+mo8/AZLwRAG/WVQVnJH/la+RqMYLbYXwRH2/eLDF3lQgMdaq8QzPZLyK
	 DNa1idYGIzF1j1b77A/uNwjipRxg3pe3lFiZ/qBvwgrRKEliBy+y08phu2GF6GXwT/73w
	 y5NDBu6zC04Xp6X0sThtkmxNElf2VQ1AAxjp130/EcYZlj59ubVnoCVLS7FMBd2tZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qy6NK40V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159BF606A31D;
	Thu, 10 Dec 2026 13:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qy6NK40V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 362951F00936;
	Thu, 10 Dec 2026 13:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911040;
	bh=LrRVkGYXRPeEzaNi41Sy4HIQhZqVnMHOIT8t7T2nd8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qy6NK40VRPy/mOgnJ2tntWT6uxQIE825q/2DWPuYT5vQUpqypuX456g9kIErGbwRy
	 ZwnJrGCYOgmO0Hj8iw/h8BLeOYLDR9Xonp4zIixnq/FhLsKTHVKiVL64WXhhQZUNCO
	 G1E6Y4X3qc2w/6Os5afH4gXxTAllEyfAmV2sCPqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Christoph Hellwig <hch@lst.de>,
	"Pankaj Raghav (Samsung)" <pankaj.raghav@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 287/509] iomap: dont update i_size of block devices on buffered write
Date: Thu, 10 Dec 2026 14:37:14 +0100
Message-ID: <20261210134030.951459728@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Breno Leitao <leitao@debian.org>

[ Upstream commit dfd4ce60416c46e4ce997300a77c54029d2f25e5 ]

We are seeing this warning on an arm64 linux-next host while the ublk
selftests run (stress_01 deletes the ublk disks under fio buffered
writes):

  WARNING: mm/truncate.c:902 at pagecache_isize_extended+0x37c/0x490, CPU#40: iou-wrk-3496756/3497370
  Call trace:
   pagecache_isize_extended+0x37c/0x490 (P)
   iomap_file_buffered_write+0x38c/0x5d0
   blkdev_buffered_write+0xcc/0x138
   blkdev_write_iter+0x32c/0x4e0
   io_write+0x77c/0xff8

The theory is that the disk shrank under the write. del_gendisk() sets
the capacity to 0, which writes the bdev inode's i_size under
bd_size_lock only. A writer whose mapping predates that reads
old_size == 0 in iomap_write_iter(), sets i_size to pos + written and
calls pagecache_isize_extended(inode, 0, pos). blkdev_buffered_write()
holds i_rwsem shared, so a writer at a lower offset can store a smaller
i_size in between, and WARN_ON(to > inode->i_size) fires. Even without
the warning, the write path regrows the size of a dead disk. The block
layer owns that size (bdev_set_nr_sectors()), and blkdev_write_end()
never touched it before the switch to iomap.

A reproducer on linux-next supports the theory: 128 threads doing 64K
buffered writes to a loop device, while another thread flips its
capacity between 1M and 1G with LOOP_SET_STATUS64, hit the warning 6
to 18 times per 30 second run (4 runs). With this patch it never fires,
and data written through the page cache still reads back intact.

Skip the size update and pagecache_isize_extended() for block devices.

Fixes: 487c607df790 ("block: use iomap for writes to block devices")
Signed-off-by: Breno Leitao <leitao@debian.org>
Link: https://patch.msgid.link/20261120-iomap-bdev-isize-v2-1-f25cc668fbc1@debian.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Pankaj Raghav (Samsung) <pankaj.raghav@linux.dev>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/buffered-io.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index e56d1266a718e..146d2145dfb0c 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1191,6 +1191,8 @@ static int iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i,
 {
 	int status = 0;
 	struct address_space *mapping = iter->inode->i_mapping;
+	bool update_isize = !S_ISBLK(iter->inode->i_mode) &&
+			    !(iter->iomap.flags & IOMAP_F_FSVERITY);
 	size_t chunk = mapping_max_folio_size(mapping);
 	unsigned int bdp_flags = (iter->flags & IOMAP_NOWAIT) ? BDP_ASYNC : 0;
 
@@ -1256,14 +1258,13 @@ static int iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i,
 		 * unlock and release the folio.
 		 */
 		old_size = iter->inode->i_size;
-		if (pos + written > old_size &&
-		    !(iter->iomap.flags & IOMAP_F_FSVERITY)) {
+		if (pos + written > old_size && update_isize) {
 			i_size_write(iter->inode, pos + written);
 			iter->iomap.flags |= IOMAP_F_SIZE_CHANGED;
 		}
 		__iomap_put_folio(iter, write_ops, written, folio);
 
-		if (old_size < pos && !(iter->iomap.flags & IOMAP_F_FSVERITY))
+		if (old_size < pos && update_isize)
 			pagecache_isize_extended(iter->inode, old_size, pos);
 
 		cond_resched();
-- 
2.53.0



