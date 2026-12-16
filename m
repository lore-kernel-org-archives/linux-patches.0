Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438949;
	b=L8KFMp9rPj2A9siM7bK+D6VKPWmw8IJpR7YP4nmLK6N79kzCxaPALV5Hf4ENhmWR93/V
	 btCQzo7uo07Heydmh1RJIzajn81+KWSlwAqO0iMP8VMbvWdjY5AwFWkh9jMMj5Xf3sOCL
	 BHftHg5vP3pG3kJdl5NXQ1CtjuBlKlUzqvqwwZGxaqsnx06DjnnwUTsoJwuBTfj7U30rl
	 KjPeoiHeSYWcoLqTLm/+pgj2gmLR/l6Au2ZzQYRUXcPWTPVi5mPua4GeZ4uHViS35N41+
	 HNjU2Ie2GpjeWoi+Tq2Ucjt9i14j1Aj4gODOObdsachei4DVQubaoNZOhR+4pZheLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438949;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GO6XLwaWQh1KJey3eP7eTpgLVoxgMvLmqf6HxUBj0no=;
	b=nh2RLAUh6ZKjpJm6Y9nAIsGAclG4ahuTTZ9AZBGL5Yjx8dX62ZJ4uZBJVE4/3IJhRvy7
	 VTWGi3DhsIVw3ESlEpcxBf4g29l1nlLTzbBzDRVt65r/pEZV+Qe3zi5bODDSL7JAUFnes
	 3W6WWuo+TraoSlU3L1+BJTuPr1UOU5t22xqqt2dH9AH415bJm4Q67T2ecN1v8wsxMEkOy
	 PSyYiUVUWiV3tziO5ORDo4vL/LFOGu9xTC1CPKibipsG0+cJ67vFFptpipKtM6O8RL4En
	 K10XanHfSTYXouZCJix6rF+PFsNRayEA4c1cSA4Hu4lM+5x2cLlzkwkR8jsvOuTV66Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="nht9eg/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8D8606A32D;
	Wed, 16 Dec 2026 16:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nht9eg/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85D31F01565;
	Wed, 16 Dec 2026 16:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438949;
	bh=GO6XLwaWQh1KJey3eP7eTpgLVoxgMvLmqf6HxUBj0no=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nht9eg/yDlmAjdjioYvCxsyKT85QCY816qA1QwIQb+49RnzzJUjtn3aMORPBqqXpL
	 Cmo8ShkdnqzFKIJ/XkejAylXd2FVx+VjRHxOanagICwPPtanT89dggiK25KF058SI3
	 3Uwj7hWU9ywgc1iTH70wSiFAnlsTGMqaE3WVFhNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Christoph Hellwig <hch@lst.de>,
	"Pankaj Raghav (Samsung)" <pankaj.raghav@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 525/986] iomap: dont update i_size of block devices on buffered write
Date: Wed, 16 Dec 2026 15:46:24 +0100
Message-ID: <20261216145341.558394748@linuxfoundation.org>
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
[ sashal: Omitted the IOMAP_F_FSVERITY check from update_isize because the flag is unavailable. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/buffered-io.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index de46b588832b4..de29bc6d3e7c0 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -984,6 +984,7 @@ static int iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i,
 	ssize_t total_written = 0;
 	int status = 0;
 	struct address_space *mapping = iter->inode->i_mapping;
+	bool update_isize = !S_ISBLK(iter->inode->i_mode);
 	size_t chunk = mapping_max_folio_size(mapping);
 	unsigned int bdp_flags = (iter->flags & IOMAP_NOWAIT) ? BDP_ASYNC : 0;
 
@@ -1049,13 +1050,13 @@ static int iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i,
 		 * unlock and release the folio.
 		 */
 		old_size = iter->inode->i_size;
-		if (pos + written > old_size) {
+		if (pos + written > old_size && update_isize) {
 			i_size_write(iter->inode, pos + written);
 			iter->iomap.flags |= IOMAP_F_SIZE_CHANGED;
 		}
 		__iomap_put_folio(iter, write_ops, written, folio);
 
-		if (old_size < pos)
+		if (old_size < pos && update_isize)
 			pagecache_isize_extended(iter->inode, old_size, pos);
 
 		cond_resched();
-- 
2.53.0



