Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382910;
	b=vCB41Q2g19PHD/HXGIDDNYRS6bzmRCLuqWeGd9xTET2N4LYcPOqx1flzVPjrFf7/zzK4
	 eCGO5UwQoawLhIx9O6V/aD4KqKttipilrZVxApw7Zkp4uo6E4Tgy/cGrH2pB/pLFqrEwV
	 RTKbicqyjvxAOI1dYtUjHMJS8sLeP23uZaDXErammEVz558jAzByuP3AdU5nxHRd4V4ZB
	 3rSc9QmmImPWwnlidCwVScVPIceI5scdepSSFD+6FARQt2IOckoeVA90YUN7lHDTebzX9
	 VYLJIuZe58PBqwtbcg/q3r6zosXGwrz9j6lamqyNMX2nWelRc2tkcqzeG7fTQ1VHkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9LR03ppicfiYDqvAxvVnFiGNxL+VBh361QMpz4iY6oA=;
	b=COA5VsZb3WiuYY4cmfg7ul2kgk2kxD75a1bqJ0NH/2r80gDUJG2qIsmvuf8nCw7IxFUQ
	 AIKqG/gareZ5CKXASDBauZGCh68QcXcW9hbVQpk8b/BpE3dM8dKl/3bF8tDYNXK6VqS8B
	 ls2PDyDA0JiOViMG+4wzKGLm/6YExAp8RJsH42Uh+zjbLdaK2H0XMBOuVxAxEqarZtzGa
	 9W/pM3TF/gIzBiwMUSQTCOI1yWGxn/YXSLlJoQt0BWuy0HpDtw7NdczYNWXqhVYuXEEkr
	 kMLCF96oUB7igmQMIt0qE8rS1nTBUMYEOrxGykENwXRK09VdjxsuUOd3LntgI38tWMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SFlK3sza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD1606A333;
	Fri,  4 Dec 2026 11:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SFlK3sza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4B11F000CE;
	Fri,  4 Dec 2026 11:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382910;
	bh=9LR03ppicfiYDqvAxvVnFiGNxL+VBh361QMpz4iY6oA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SFlK3szawV4mgrEfuXLpnGFkP6wNKUgCBXc+Ppvu/S61apqwT6pqFK/LyNNpQ8HLF
	 y8AdwO27wBMh5LlFNEkvB4nN7K+s5rMjq3cihZuMfs3dg+av0U+SUQCnZUM0zHf+Eu
	 fMQF14UkNY9ZHCONzynXB31px041AEXCEJw3Dk7A=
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
Subject: [PATCH 6.18 646/703] direct-io: remove IOCB_NOWAIT support
Date: Fri,  4 Dec 2026 19:09:05 +0900
Message-ID: <20261204100644.972301201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index 2267f5ae7f77a..9e49767169855 100644
--- a/fs/direct-io.c
+++ b/fs/direct-io.c
@@ -502,12 +502,8 @@ static blk_status_t dio_bio_complete(struct dio *dio, struct bio *bio)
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
@@ -1178,13 +1174,10 @@ ssize_t __blockdev_direct_IO(struct kiocb *iocb, struct inode *inode,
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



