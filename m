Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441673;
	b=c7jkVGqOo0KVDToBIL0/TirXv4ufD9ASVlufsXZhMrDgBqWVThRwHxCyftMZ9Tej+kp1
	 QSPW5Qak9rBAQNVR/6xq6yceyKmD+3OSh7FnW9wtrMSGbC2XKtxBFBDaKkE48WEpK4uCI
	 J+Q+O3tmH5tC/AHRDOyLczOcwLX9uE/5raenzR1hP0ObHxg3A83k162ruoF065UugIbU3
	 laWgTQ7MaqWjgClBOr66EM+cIKWDof9SQNfnYa335Uwemntx0v3oGFXeAC1e11OskYN8K
	 mOtbMrC7j6OIQEyppTFpHLHyTWK16HUGECItfh0GxZMQG4VuPqC3d7oSDCbqvfzNmtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441673;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xmXJcvtb/hWJfmrVj35DHBFYC+KEX6W7yfaaTuz9dZ0=;
	b=I+Wa0yHmpkP6id7b73SejDPFtLDeKPYixRKimgUR4Cae9nrxnIdSHRrTkKeCnhO59dHU
	 gTXmwcT/zY5zZPZo+G3liNkIk8n2Qq4Q5+uTjtixT0ZpNzCpYvlGictOf6g0yGswVGWRs
	 pW/zocnthKy93uM/jeeUori6cKPMSCP2erCXsPLqwKceR/tMjhSgYmFTS7ZU/rkHbw6EG
	 7m89piz8BcWuE46dTLGC6/pSu7ReHdgopJbZnyFDnvBHyxmY4VxyJfK2mIUXIfUBlJHwf
	 adOUL1gciYpLani23gVGz9wU+wzR4ITkVzUT143ltfRl5bUsVItIFklpa0xxZ/rUO0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EzteVFpy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C575B606A31D;
	Wed, 16 Dec 2026 17:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EzteVFpy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266871F01562;
	Wed, 16 Dec 2026 17:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441673;
	bh=xmXJcvtb/hWJfmrVj35DHBFYC+KEX6W7yfaaTuz9dZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EzteVFpyFTyD0im5s0oiA2rPDLW1bTQDhfeVdIbqMq+ppyMEcShIjTh5QCuTEncNm
	 DLmlztJDKwx3/wFCZQiQqUB0abR0XVmDxsryDPBUkGDFd+v5iZNfQA+0KnJuCHelRu
	 xuW455WZAwhW3Ire5gP6RrBeRI2+U7q7vKhRQadU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Christoph Hellwig <hch@lst.de>,
	"Pankaj Raghav (Samsung)" <pankaj.raghav@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 470/747] iomap: dont update i_size of block devices on buffered write
Date: Wed, 16 Dec 2026 15:49:00 +0100
Message-ID: <20261216145318.742476390@linuxfoundation.org>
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
[ sashal: Omitted the unavailable IOMAP_F_FSVERITY check from the update_isize condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/buffered-io.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index df1964c1eef4e..289f9d7de13c0 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -950,6 +950,7 @@ static loff_t iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i)
 	ssize_t total_written = 0;
 	long status = 0;
 	struct address_space *mapping = iter->inode->i_mapping;
+	bool update_isize = !S_ISBLK(iter->inode->i_mode);
 	size_t chunk = mapping_max_folio_size(mapping);
 	unsigned int bdp_flags = (iter->flags & IOMAP_NOWAIT) ? BDP_ASYNC : 0;
 
@@ -1015,13 +1016,13 @@ static loff_t iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i)
 		 * unlock and release the folio.
 		 */
 		old_size = iter->inode->i_size;
-		if (pos + written > old_size) {
+		if (pos + written > old_size && update_isize) {
 			i_size_write(iter->inode, pos + written);
 			iter->iomap.flags |= IOMAP_F_SIZE_CHANGED;
 		}
 		__iomap_put_folio(iter, pos, written, folio);
 
-		if (old_size < pos)
+		if (old_size < pos && update_isize)
 			pagecache_isize_extended(iter->inode, old_size, pos);
 
 		cond_resched();
-- 
2.53.0



