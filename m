Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389626;
	b=BrSqM/p8D4bIh+TkrTge3LyNHUJKvQi+GVkaW/ggu/s/0AbpI9i4uDrJP9WXLiMyZIPC
	 KIVvXUf+ZD/2acWAYWEObzBHyvdiIRq3+kqcwVcnYODF1QbXzrEbNQ2xAOea3v/reMh3f
	 lv9rJTddOGMNzsVvEXfB5zwzhZrF081NSaQcp7XiDOKWpNXDPVfrGxz7hlm8GfD5l8oK/
	 5/5K4DGZXqkvFTj9EmlDCGVC9zHrashhSpiq0qr18AzwEReWQos+XV6qLzhbADSuxk3k+
	 x3Jn6lMM96yR4gwjVTmXxONKXwJNQV9Iy69WL3+RdtMsUGWYdzGoo6zxFBNFocHspow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q0kydX95UqFgTCLdbp+9dGIfE3zB+3jTqo36Jq++XBk=;
	b=SSGpJ5sgbSiaqAki2ycUzKJVvBJnAKWYWTXbf7rj4wUprO/09WS4KoqK4Vzs9VwyE/x8
	 TGbIa6TwdIo5shqmrq6YhzHt1U2asl7XSWZRexR4tiVlPhYpDiMTNYK378N6Gbr15WIjY
	 lnC4WDxtaJ/jWQ0JSZEAeiwX7pqBoEWhdDJFuhcoBs2KKMtEKedUnXOpEEr831R32laHi
	 ryDmPGhzh9T/Ca/YwAYx/21laNRqlmxrYxRQXVYJTpvw7+rogmz05cM3Ebk467j2GiC3M
	 FX9ox3J8n1Y2NMf3z74oHJ/ELt4ylJ67ZSeqno+octWZXwfn0z+6OkoQyaJ4OD6vbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFUrcQm+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EB4606A322;
	Fri,  4 Dec 2026 13:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qFUrcQm+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251561F0092C;
	Fri,  4 Dec 2026 13:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389626;
	bh=Q0kydX95UqFgTCLdbp+9dGIfE3zB+3jTqo36Jq++XBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qFUrcQm+0aQpB7kEkUQbJ1fyxZd4Wt/IIgSam6xfgbrAAqFPiLFqCKw1Jzz5MuATz
	 7zLmAYlhOF8ulb1NFWwUBbcJiR8xNbjGI+CoIfnArGqqaSYQrjqrSgdekFjfVuzZIb
	 q/89yLv4ouLGnvBRR4fLhrPYGZazd2kV8mQQgSo4=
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
Subject: [PATCH 6.1 1025/1059] zram: return errors from read_from_bdev_sync
Date: Fri,  4 Dec 2026 19:09:16 +0900
Message-ID: <20261204100710.522671213@linuxfoundation.org>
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

commit 1e9460d132cc728941621f0f7a7b03a7d1c469af upstream.

Propagate read errors to the caller instead of dropping them on the floor,
and stop returning the somewhat dangerous 1 on success from
read_from_bdev*.

Link: https://lkml.kernel.org/r/20230411171459.567614-18-hch@lst.de
Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Acked-by: Minchan Kim <minchan@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ adapted to 6.1.y: preserve errors in int-valued async helper ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/zram/zram_drv.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6fc89548dc4e1..ee3fa4f22e426 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -606,9 +606,6 @@ static void zram_page_end_io(struct bio *bio)
 	bio_put(bio);
 }
 
-/*
- * Returns 1 if the submission is successful.
- */
 static int read_from_bdev_async(struct zram *zram, struct bio_vec *bvec,
 			unsigned long entry, struct bio *parent)
 {
@@ -631,7 +628,7 @@ static int read_from_bdev_async(struct zram *zram, struct bio_vec *bvec,
 		bio_chain(bio, parent);
 
 	submit_bio(bio);
-	return 1;
+	return 0;
 }
 
 #define PAGE_WB_SIG "page_index="
@@ -820,6 +817,7 @@ struct zram_work {
 	struct zram *zram;
 	unsigned long entry;
 	struct page *page;
+	int error;
 };
 
 #if PAGE_SIZE != 4096
@@ -832,7 +830,7 @@ static void zram_sync_read(struct work_struct *work)
 	bio_init(&bio, zw->zram->bdev, &bv, 1, REQ_OP_READ);
 	bio.bi_iter.bi_sector = zw->entry * (PAGE_SIZE >> 9);
 	__bio_add_page(&bio, zw->page, PAGE_SIZE, 0);
-	submit_bio_wait(&bio);
+	zw->error = submit_bio_wait(&bio);
 }
 
 /*
@@ -854,7 +852,7 @@ static int read_from_bdev_sync(struct zram *zram, struct page *page,
 	flush_work(&work.work);
 	destroy_work_on_stack(&work.work);
 
-	return 1;
+	return work.error;
 }
 #else
 static int read_from_bdev_sync(struct zram *zram, struct page *page,
-- 
2.53.0



