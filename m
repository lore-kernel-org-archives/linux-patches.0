Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389624;
	b=1gfqBB/yP/hPL7suCk3h3FELsrlKUOCzpCRJ8a0zr7yiRjB/6hKR2+rbC/yGOq17lUqE
	 6A+XXJqOfzJgJd73b0VyFPfiFkXAdUm/0p0Fe1r12iRpzY/p8EJq+tV3vlJy8lkoEJ51b
	 jV0g2raI6ZX0dnKtVCJH2n90dAIA6Ps8lyBFar/njDk2G4LZhWGoCxfBXkTNtXJa05/w1
	 uAav1ymkdEb8Qt9abbjPUvHOGZOw1d6BzshA9kNB80UA2Z8K0E0yUMx52zNR0h/XB3K7M
	 EDY1LPpGARihcIVfhWPo8L5sGxTwsgqDo46lFXSnn4OeyH6FVEpVAGa5PtdSv9DehaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pISuL8osNrgrwyVOiyFHFTYuV24XK7j1iGaetpoVWAo=;
	b=Tm42h2LEI+IajqxbLp9A7vvZ3ykCrf+Xz3E4BjbFhcS44LudXN7ykWO3VLdIZG0d+i9M
	 RXospBZqU4Yr2xor34BqzEXjwqft6N2XEqOy0zWDo8pUkqRmjvoWWuv96tbkhkiPfNuKK
	 +xefkvtwNohHP3C+4Rplzrgun6Yhmrm0Y9bWxQQvFVGxN57jIII60oiihymn0vYhhEOP2
	 glNpPkJyZe++tqAPsn+OBzPdHWnMEtcPi9RQU3OyMztLh3+ppaEypKzvaPmTxJQ7KxJis
	 s9D3eHR2QYJumd6LZ1yo/f8awlmhmV/FkKWPcBH4LIshNEH4oUOueIDnj2wrYJTgyzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NF0iXJhf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45212606A32F;
	Fri,  4 Dec 2026 13:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NF0iXJhf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6347F1F000C2;
	Fri,  4 Dec 2026 13:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389623;
	bh=pISuL8osNrgrwyVOiyFHFTYuV24XK7j1iGaetpoVWAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NF0iXJhfO6kDNGMDYJMi0YHHBcYq5eVlenMc1Z1gj/pGnmcNkk16Okwt5z9f5G+jK
	 7PNor7EVwoRouzJgsNVDxjFDaJ7/y+v/nmkzGHJRcEGWZEFssXorUnGQEFjaPw/BFb
	 3eychKp7oC0QJoN3tIjm+D79EeTAu0JbbF4EF/EA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1024/1059] zram: fix synchronous reads
Date: Fri,  4 Dec 2026 19:09:15 +0900
Message-ID: <20261204100710.495557857@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Christoph Hellwig <hch@lst.de>

commit 4e3c87b9421df497d849ae61aab9762de7f66afb upstream.

Currently nothing waits for the synchronous reads before accessing the
data.  Switch them to an on-stack bio and submit_bio_wait to make sure the
I/O has actually completed when the work item has been flushed.  This also
removes the call to page_endio that would unlock a page that has never
been locked.

Drop the partial_io/sync flag, as chaining only makes sense for the
asynchronous reads of the entire page.

Link: https://lkml.kernel.org/r/20230411171459.567614-17-hch@lst.de
Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Acked-by: Minchan Kim <minchan@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ adapted to 6.1.y: keep partial_io and wait on the worker's stack bio ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/zram/zram_drv.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ef2f6687eeeea..6fc89548dc4e1 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -819,19 +819,20 @@ struct zram_work {
 	struct work_struct work;
 	struct zram *zram;
 	unsigned long entry;
-	struct bio *bio;
-	struct bio_vec bvec;
+	struct page *page;
 };
 
 #if PAGE_SIZE != 4096
 static void zram_sync_read(struct work_struct *work)
 {
 	struct zram_work *zw = container_of(work, struct zram_work, work);
-	struct zram *zram = zw->zram;
-	unsigned long entry = zw->entry;
-	struct bio *bio = zw->bio;
+	struct bio_vec bv;
+	struct bio bio;
 
-	read_from_bdev_async(zram, &zw->bvec, entry, bio);
+	bio_init(&bio, zw->zram->bdev, &bv, 1, REQ_OP_READ);
+	bio.bi_iter.bi_sector = zw->entry * (PAGE_SIZE >> 9);
+	__bio_add_page(&bio, zw->page, PAGE_SIZE, 0);
+	submit_bio_wait(&bio);
 }
 
 /*
@@ -839,15 +840,14 @@ static void zram_sync_read(struct work_struct *work)
  * chained IO with parent IO in same context, it's a deadlock. To avoid that,
  * use a worker thread context.
  */
-static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
-				unsigned long entry, struct bio *bio)
+static int read_from_bdev_sync(struct zram *zram, struct page *page,
+				unsigned long entry)
 {
 	struct zram_work work;
 
-	work.bvec = *bvec;
+	work.page = page;
 	work.zram = zram;
 	work.entry = entry;
-	work.bio = bio;
 
 	INIT_WORK_ONSTACK(&work.work, zram_sync_read);
 	queue_work(system_unbound_wq, &work.work);
@@ -857,8 +857,8 @@ static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
 	return 1;
 }
 #else
-static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
-				unsigned long entry, struct bio *bio)
+static int read_from_bdev_sync(struct zram *zram, struct page *page,
+				unsigned long entry)
 {
 	WARN_ON(1);
 	return -EIO;
@@ -870,7 +870,7 @@ static int read_from_bdev(struct zram *zram, struct bio_vec *bvec,
 {
 	atomic64_inc(&zram->stats.bd_reads);
 	if (sync)
-		return read_from_bdev_sync(zram, bvec, entry, parent);
+		return read_from_bdev_sync(zram, bvec->bv_page, entry);
 	else
 		return read_from_bdev_async(zram, bvec, entry, parent);
 }
-- 
2.53.0



