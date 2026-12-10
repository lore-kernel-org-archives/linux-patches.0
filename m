Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912131;
	b=gP3zcTS5QSE93lKGEsnb/bBqN1pE1v0az2sqhbAWupzBrjuWLPHKPK9LTWlyTO/cD/Dz
	 9PQ4MYBdBulcVR8L1qk1tzKj8Yp7PDpoph46dxTBKCY5XsLteDDT22oBfkFa22B4Tz3GO
	 aY65ViMGYO5+6+RPu+ovOBz53heN6FqQMS9DFWhYLXCmC9TY4+xb3AFQq/O+M56LkRAJ1
	 JigBACJsdd1Zgm0BxbG4m+dAaWi1CMLLKNyIvMDf4Wl83qey7l6KNpqgHxPRFAtvefJIP
	 w6PFcaCh7JnSOffKW6kuV+IEh2H96vYSZnkk8F6lgotA2sT9seSUnjFHzOVwDE+GPaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsR7G4r7GTm3xXNytKNYH9MJfnl5DDlZN5cTW/3/KQw=;
	b=vzKj/UweuNShMWzfSmjqahyLqHurJrRM4o5nVfefQnvPVZcBM0RXS9WIXahX+0HC1FXN
	 5rWM3mKygPCKvesZFm6S6G97NT6Sefp8E1FtweAPmHApo5fmsmIbDb5ISA9EIZaar1fn9
	 iJ2JjedvwxWgM6WKmxbYcs0z1letTQOn9oTpsNOTBnyhJIhvNr6xfXsFqbGq3UHbzwrSb
	 VGPB4k1vg74TmXg7S54CK4GN2oH7pu/dzISLUwctLGYsTGW7loR5L58pFeyRwaq2MlwGJ
	 FjIJ7QN8SK98Cprv0SlKHSkMQUGa/ltbJ5KbKYAmdi+RVlOq0cnmLdJrCQqghkF2/+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKLSHPhY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4054E606A32E;
	Thu, 10 Dec 2026 14:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gKLSHPhY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 917BB1F0092B;
	Thu, 10 Dec 2026 14:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912131;
	bh=VsR7G4r7GTm3xXNytKNYH9MJfnl5DDlZN5cTW/3/KQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gKLSHPhYnq3ki5UUJxhzQ9aE+H0QpZu4D6m142W0s2iDOQjZfCbRBmbYMbR2tZf/R
	 zOQLBIRtsCxk0w0+vvnftqiYq3sDnXdew+slDoC0OwdxTuy7Ud0e6rxEKs1wqFXHxE
	 XvUSuks5lwUCvzQkLvg2DEesR56E9XXHBV47Mw+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 205/588] ext4: dont use the kiocb after a direct read was queued
Date: Thu, 10 Dec 2026 14:34:37 +0100
Message-ID: <20261210134037.402431780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 149a7fe5a0962..dd8eeaa6efdcf 100644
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
@@ -94,7 +95,8 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	ret = iomap_dio_rw(iocb, to, &ext4_iomap_ops, NULL, 0, NULL, 0);
 	inode_unlock_shared(inode);
 
-	file_accessed(iocb->ki_filp);
+	/* The kiocb may be gone once the read was queued. */
+	file_accessed(file);
 	return ret;
 }
 
-- 
2.53.0



