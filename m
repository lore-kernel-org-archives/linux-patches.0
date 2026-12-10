Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910745;
	b=d6yFNfrX8HDOUfX9NKHRVILGIwy8/y4mK9qt1bPtprvZgSoYu8rVH3euhcq7/ImKNPjA
	 6/169bGqdthuCQQYrp8op9h9qKKLOOnQYJKeQCLEfK35q3BWZOeaufJZL5IywP26TK3lh
	 NrrXlHdsIWHhPhDn2FKo4uHC2CO42sH3joVCxqOeFGknKxEjn1G6yuN8Ioc7G9qzs8Czn
	 8pAR8eNO9m0l1IJ3f+zEiI82uFXSMjUn9rq6b5Ulq442trxR7+DKk+nzWf4/ZC7mR6oB8
	 J+wXJ69rkHGa1FqXQ8RH9OlogXlCRhk1HWFCdAcNaFIp4TGu4kx1Axrs0LVxTtWba4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910745;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MMJRey/GXfQ++W0mj7VJtL045OaF2jtn7hS15wGjHW4=;
	b=c6WOwr96LrzrjyBB9dNdsv8boujkAW+W7bC5NQ4qFP//OJlkZMS9jup4gJ0ZTu0lYYT3
	 Q6Fl2j7wnnryxkcq20bIwN5TQQPll2UpjmOnv52kJ+METlvd5+0+Hrzb3r37LCpl16/SN
	 9PX0+eYrUXHuvGyLLCGZtr00qYyRk0++R+X52ncDZpNyBKDBtwVNrfXzd5MfCi+MPnTG6
	 d7csYWLVYjFcusJ5wvJHNh31dY2xLpkidMOsLuB6oZg9ukbTADtq2obCQV0JNP++8gqvZ
	 FKT6DKlRQyS0dS4u3MzHqEOQuhpQHXY00YlwhkvmIl6n6/jvTxI6LVky36pIbPLAVjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PQcw7uQV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF25606A31A;
	Thu, 10 Dec 2026 13:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PQcw7uQV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94A981F00936;
	Thu, 10 Dec 2026 13:52:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910745;
	bh=MMJRey/GXfQ++W0mj7VJtL045OaF2jtn7hS15wGjHW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PQcw7uQVCgYpMQFpZbPT+aX5GJUWxikU+OrBP1GNJcXhFDTdBFKLBEAcLJrOS0feE
	 GHgtH4loJZkqkrKW5Yhv48xOq3ADjx18GY/ceGdgf1SDSC89s1QNG3xwpSHdwcThIz
	 ZsWTDs2zR2Shp2kATseUoTZYIVyVvrqtv40W/cIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 222/509] ext4: dont use the kiocb after a direct read was queued
Date: Thu, 10 Dec 2026 14:36:09 +0100
Message-ID: <20261210134029.258359320@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit a63f17c4cacafcc9ff8c88651b42cd62b936d729 ]

ext4_dio_read_iter() calls file_accessed(iocb->ki_filp) after it
submitted the direct read. But once the read was queued the kiocb
belongs to the completion handler. If the read completes before
ext4_dio_read_iter() gets to file_accessed() and the completion handler
frees the kiocb it reads freed memory.

aio and io_uring hold a reference to the kiocb until the submission
returned so they don't have that problem. The fileio backend of the
scsi target with fd_async_io=1 frees the kiocb in the completion
handler:

  BUG: KASAN: slab-use-after-free in ext4_dio_read_iter+0x5e1/0x690
  Workqueue: target_submission target_queued_submit_work
  Call Trace:
   <TASK>
   dump_stack_lvl+0x5d/0x80
   print_report+0x14b/0x4b0
   kasan_report+0x108/0x130
   ext4_dio_read_iter+0x5e1/0x690
   fd_execute_rw+0xd30/0x1700
   __target_execute_cmd+0x53/0x190
   transport_generic_new_cmd+0x65a/0xdb0
   __target_submit+0x12c/0x380
   target_queued_submit_work+0x73/0x270
   process_one_work+0x946/0x1820
   worker_thread+0x4f1/0xd60
   kthread+0x364/0x460
   ret_from_fork+0x525/0x770
   ret_from_fork_asm+0x1a/0x30
   </TASK>

  Allocated by task 59:
   __kmalloc_noprof+0x223/0x830
   fd_execute_rw+0x766/0x1700
   __target_execute_cmd+0x53/0x190
   transport_generic_new_cmd+0x65a/0xdb0
   __target_submit+0x12c/0x380
   target_queued_submit_work+0x73/0x270

  Freed by task 14:
   kfree+0x267/0x6a0
   blk_update_request+0x3f5/0x1260
   blk_mq_end_request+0x59/0x450
   blk_complete_reqs+0xb0/0x130
   handle_softirqs+0x20c/0x860
   run_ksoftirqd+0x31/0x60

Remember the file before the read is submitted. xfs avoids the same
problem by calling file_accessed() before it submits the read.

Fixes: b1b4705d54ab ("ext4: introduce direct I/O read using iomap infrastructure")
Link: https://patch.msgid.link/20261113-work-ext4-dio_read_kiocb-v1-1-172a88be803c@kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/file.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index 6750d46fe31c4..04c8f4ad25569 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -68,8 +68,9 @@ static bool ext4_should_use_dio(struct kiocb *iocb, struct iov_iter *iter)
 
 static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
+	struct file *file = iocb->ki_filp;
+	struct inode *inode = file_inode(file);
 	ssize_t ret;
-	struct inode *inode = file_inode(iocb->ki_filp);
 
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock_shared(inode))
@@ -96,7 +97,8 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		ret = iomap_dio_rw(iocb, to, &ext4_iomap_ops, NULL, 0, NULL, 0);
 	inode_unlock_shared(inode);
 
-	file_accessed(iocb->ki_filp);
+	/* The kiocb may be gone once the read was queued. */
+	file_accessed(file);
 	return ret;
 }
 
-- 
2.53.0



