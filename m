Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389594;
	b=UBptKyfDDsW2EuJVbDmdEs7dxkwi9gHoOP93WXfFfGJbS915N1psY93cIjy9uThQ3Fki
	 ZeXYaJMHzIS436ZeToPEO16LYlV7GbcK66dOFJ3fDb4qWETH/fEkxGOS82I7PI72r8yQs
	 LSchdpt8N/EM2rxQTd6Ex315qNnP8yvOQMlDmN2YhigLeYUGjPCIUGlmcvOVRNLnr1Ch/
	 AqxshaX1UW+rfWBWNdYf0Ofw/yHwfDRkUHcAMNt+JJM2USzoIMpR5lNPv18a5O6NCTQYT
	 EfWudprpUbwHWOMJYvGmVr8c+w6a2pWl+rq+Gmib9SrL9yz8GpMSltp6xU8LaYUaE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+v3OZ3HOFz2DKSm1o4vRM3KLQRfmwQ+mEDwilZ+HozI=;
	b=AAqTgfmUxL4rEwmZZwve3CADLD9BS6sAvWWuU84mR0BkistMcrZgRYwjH0zjhLt3GRcd
	 JW8/qgf0j06CFZ5jXViIx6ZPAscTVezQR6+lNrBExASTs1nKAY8FhB3Hl4J5w14TuAFAe
	 Z2JrMSdlRNyBxHxoukPw0mwMAXwTrCHzCcMTFsqBm2eWB1J8ibFf+IA81DplGwlAg+G2Q
	 O4nLIHd/FJZuVM34aUBoKyf2avWYxGee/c3w8Ek6HNAwfsRoKmq/KKP6hZ45DQTNTxind
	 +ELpBrn3h+p2kmUGgZA7zmnHMy8LMevz8uzS6Vf5jaGOFdHwGrSCWJWhaWT/lIQ/2OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWBocEVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E00606A322;
	Fri,  4 Dec 2026 13:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BWBocEVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA7E1F00931;
	Fri,  4 Dec 2026 13:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389594;
	bh=+v3OZ3HOFz2DKSm1o4vRM3KLQRfmwQ+mEDwilZ+HozI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BWBocEVE444Ej4YWj5L0TlNkri64Ojc80Zle0KJ21EDQTXsGbb9d833+NPy9NMYzM
	 n7y8cG4ij63Xu2iSfX4/+lhN6LXWjsZm7vKyTIMJVrLwDg7SfJ1oOpcFwVslJpvgUE
	 9bPxL7VRs2QA37TG/AyfWtzNhYKAoDakHvnckf0A=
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
Subject: [PATCH 6.1 1052/1059] direct-io: remove IOCB_NOWAIT support
Date: Fri,  4 Dec 2026 19:09:43 +0900
Message-ID: <20261204100711.210696013@linuxfoundation.org>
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
index 514042f12aea7..f0fc69efcb817 100644
--- a/fs/direct-io.c
+++ b/fs/direct-io.c
@@ -489,12 +489,8 @@ static blk_status_t dio_bio_complete(struct dio *dio, struct bio *bio)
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
@@ -1193,13 +1189,10 @@ ssize_t __blockdev_direct_IO(struct kiocb *iocb, struct inode *inode,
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



