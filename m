Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386937;
	b=GvTDxRO/CRl4FUwWQvlWz8wrCm0RbJHHYhZKPWARtB+nqx+kFKaLu/i6m1CaSMgViNsa
	 ETVjmq6lG8rOtmAdwlSMGbsQoGn9n/XkJb2YMdxkr4i7uILqqbKM6JPWO1Pdm+1/NdsCC
	 67wpr69Zrl4bgE5EzYRmqINADvYzqh9cEEN/bqbkDv7KbI1mCS3hVWb/wHF1xxKkr/LcM
	 zbjPh3msuNo1t15hy8ZgeOpxU6nN9M3fZLC97HJEsTmMi6ZbmIiXgefEtWBIz4oDodyAg
	 oI7tRZ1n+TVA3QHwmRzjxX30dOm1e2FH6lNF8AB71HaJqNicIVYVWJ/xekyDM30vARQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9qEX1SCCVimeIh+GK1JauWFqtDjGDi9csBJfORJWwDw=;
	b=r98hWB4QfAS0lzAYJH4F0CU8KknVOqnEUckjWH8bkI9oePj9we9YZ4TA/jNYCTnCePMV
	 EbUcP7KtkZgycJlMdmGcixaNftIWH0MGf/y3zkDol3t8z12ivjmGjcxnGidDuuHt+LiUN
	 j/AQyUgGEHE5YI1eg5qVaAd3RaiNji8M+jSdJ9PVCmjk7iaAqBfamdaCoYKZ6GrgnewyW
	 mc0InmIX9R0slmFJTPbkbNhW9NNNl/+DQGLUR+w/wuVGoZIvgIrZKCOrcIFunMrOcJGua
	 RWXGN1yyGVvO07jwjGZgQ/PZ+yS2jLdywv1vjmilsGSK/t7Tcx7miGxt+yRrse8/j/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvMfBsV9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A26606A32C;
	Fri,  4 Dec 2026 12:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvMfBsV9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D891F00A0C;
	Fri,  4 Dec 2026 12:22:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386937;
	bh=9qEX1SCCVimeIh+GK1JauWFqtDjGDi9csBJfORJWwDw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvMfBsV9olLxTV7LdAfxUzpCdgycRhkkAb9vxtUir0CLq8q92dVNWTBq6upsd7K7i
	 2WpGGVGn2wk1cU/6C3WVXNxmse1AP0r98r/8OWpqrsBDBDXP/x0lLxHALZU67/sD1j
	 eLnhuD7XrLRT+3hWUTHbinuEtlkPK4l95uger3QY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Damien Le Moal <dlemoal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1164/1167] direct-io: remove IOCB_NOWAIT support
Date: Fri,  4 Dec 2026 19:09:51 +0900
Message-ID: <20261204100732.509315711@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Christoph Hellwig <hch@lst.de>

[ Upstream commit 38273e7b153d88562bddba9a24dafa733da4fd22 ]

None of the file systems using the legacy direct I/O code actually sets
FMODE_NOWAIT, and if they did this would not work, as the write locking
could not handle the retry.  Remove this dead code.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Christian Brauner <brauner@kernel.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Link: https://patch.msgid.link/20260518063336.507369-2-hch@lst.de
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/direct-io.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/fs/direct-io.c b/fs/direct-io.c
index 7bc494ee56b9d..0f0492f9e3aaf 100644
--- a/fs/direct-io.c
+++ b/fs/direct-io.c
@@ -501,12 +501,8 @@ static blk_status_t dio_bio_complete(struct dio *dio, struct bio *bio)
 	const enum req_op dio_op = dio->opf & REQ_OP_MASK;
 	bool should_dirty = dio_op == REQ_OP_READ && dio->should_dirty;
 
-	if (err) {
-		if (err == BLK_STS_AGAIN && (bio->bi_opf & REQ_NOWAIT))
-			dio->io_error = -EAGAIN;
-		else
-			dio->io_error = -EIO;
-	}
+	if (err)
+		dio->io_error = -EIO;
 
 	if (dio->is_async && should_dirty) {
 		bio_check_pages_dirty(bio);	/* transfers ownership */
@@ -1182,13 +1178,10 @@ ssize_t __blockdev_direct_IO(struct kiocb *iocb, struct inode *inode,
 		dio->is_async = true;
 
 	dio->inode = inode;
-	if (iov_iter_rw(iter) == WRITE) {
+	if (iov_iter_rw(iter) == WRITE)
 		dio->opf = REQ_OP_WRITE | REQ_SYNC | REQ_IDLE;
-		if (iocb->ki_flags & IOCB_NOWAIT)
-			dio->opf |= REQ_NOWAIT;
-	} else {
+	else
 		dio->opf = REQ_OP_READ;
-	}
 
 	/*
 	 * For AIO O_(D)SYNC writes we need to defer completions to a workqueue
-- 
2.53.0



