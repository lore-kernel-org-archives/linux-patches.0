Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443460;
	b=5sqMK+mBjUCRXx0oc0H+mMJAMSNmziv4NIIg0FKAvRRaDXRilGmfWfdH3tbgB8DF3OD2
	 F8FoqwuAsAWOz1KXe6evxJI7cr2tWOWAejxro4GfSoqPQonp1qiHLi8L68FXd5abKg+3g
	 FJaxro3/2HGtSK0y9D2RYnZPSZepZ9ebQTCAjb1/xLl16IkW/REHrYaTaQ7uZavnVKsMS
	 cAQNBTBz2MM53+eVWf2uBFXqWmwqj8VkDYAo8+xDPDmZeO4WarKx5F0Qg2OnTOJp7swIu
	 q6TlCfMzw6mt4qGV4Vf4+zYkojWU9mqNZRN0KPjN/mvef2qXeUU+wO1G99zMvcGQ3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nE7YDKgdUFobLmOAhncnkARnkwIbkIcswVIbJ56vJT8=;
	b=4E7yhrKEQ9rkLpRxb3Tf+6wrGBiIR7erehG90uyPO4r54cBkM4WfF6GDziH+5VsqS50f
	 ihvTbez9wbkR8hLJ9Q4ywcA6mhWpuv0zMdm2oBzJeJy3Ex3OCdhR1qWJ6vIFc2xV5/WB3
	 MXQvn3Fjgp6+YWwGsqqI8TcKhMn6rw7ESs0If/+mY5X9gTpl5VJvGorHwQVDWh2MeK/2Z
	 gnLntAok+HnsbkhdChptzk0ryF24UrgsTKyfiLtltMAidjPabTOrR8pGlAfybWgxFgHP6
	 SdAEMX4ExqnstLhEkNrva7jmRpO6dI2PPIcE59aKphoywcM9owm/TK9K/UR99+rHI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0pPBlaK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C5D606A31D;
	Wed, 16 Dec 2026 17:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u0pPBlaK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C121F00936;
	Wed, 16 Dec 2026 17:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443460;
	bh=nE7YDKgdUFobLmOAhncnkARnkwIbkIcswVIbJ56vJT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u0pPBlaK/5ibHZsPXOahMhWaW2nqQD2a28Fuark99/xRi99uIUIxp6yW4HR9quQt4
	 3npf40pJcwjmMPMY1891kV+5vm/s9S2EPXL7OK+0vGtSGvhLBoj4oDi9xZz3R323Ts
	 TQtnbvP/hNZ0FhCdxlo1xxm/nseIuCZMiOa5YOEQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Christoph Hellwig <hch@lst.de>,
	"Pankaj Raghav (Samsung)" <pankaj.raghav@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 392/631] iomap: dont update i_size of block devices on buffered write
Date: Wed, 16 Dec 2026 15:49:28 +0100
Message-ID: <20261216145304.444640590@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Adapted the size-update guard to iomap_write_end() instead of iomap_write_iter(), omitting the unavailable IOMAP_F_FSVERITY flag. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/buffered-io.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index d74a8f38612ed..92e65072cbff2 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -875,6 +875,7 @@ static size_t iomap_write_end(struct iomap_iter *iter, loff_t pos, size_t len,
 {
 	const struct iomap *srcmap = iomap_iter_srcmap(iter);
 	loff_t old_size = iter->inode->i_size;
+	bool update_isize = !S_ISBLK(iter->inode->i_mode);
 	size_t ret;
 
 	if (srcmap->type == IOMAP_INLINE) {
@@ -891,13 +892,13 @@ static size_t iomap_write_end(struct iomap_iter *iter, loff_t pos, size_t len,
 	 * cache.  It's up to the file system to write the updated size to disk,
 	 * preferably after I/O completion so that no stale data is exposed.
 	 */
-	if (pos + ret > old_size) {
+	if (pos + ret > old_size && update_isize) {
 		i_size_write(iter->inode, pos + ret);
 		iter->iomap.flags |= IOMAP_F_SIZE_CHANGED;
 	}
 	__iomap_put_folio(iter, pos, ret, folio);
 
-	if (old_size < pos)
+	if (old_size < pos && update_isize)
 		pagecache_isize_extended(iter->inode, old_size, pos);
 	if (ret < len)
 		iomap_write_failed(iter->inode, pos + ret, len - ret);
-- 
2.53.0



