Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914563;
	b=p31zs9hRwe153s0yZuYVeal5DLS/+qOrIngreKA6tPrtFhwDF0sNNeYsShcLkQ+jV5IZ
	 BsdsB2R5jRx+hBeTOwkoEe5DxkOlbDSr8BfHEwGd0oxVRG6ubnU2wrp9UQDfFcTS27iYJ
	 c5m3sThAn02+rg5BGxGtRVDQGBL2fBHBJ8Lw1I4RzS3VJ+8H6q5zNJSq2uK1UtU1GHGtK
	 yZ7zo6rryHyy/f97EJ7m7GrbCR3avmh535ZrMwxr/kNc2LvbTCS47wOGPnVnshdcjRFOz
	 LnXq/Jg41tFK4nb6ohv5qhgwQMifGbJOJplEzMq/V+JDZ3rkqcwNmFAOO3okwc/Nfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MnGQFUnvwqCixizDIysPFsIU8XRFlUwxk253Uleofuo=;
	b=hEtYbevfb3zWPy7QMAuwXfGXf8y1yQbFdMS5qMEWF6yPjIiQRlkEfyjeEsKM+f8ro7GE
	 euSskOkU4bNaibRHJ1k2GcYWGlW+KSP/f1bGqZNqteAVBj4uHDMR7VoOZB2/aLhGBg5mK
	 tx0S3jbt23+4vLmaSNLNv11ry4sIk6gTj3RiUm0rjGeutbZpnp6idYD9PJkgr4soKKZ4a
	 HBN3UECjAy2KN2PZ8FwqAPo1dnhTZmelZQW/k3ar02cgsgcGCoerdd2+G3ozzI6+4RmB6
	 Pu8PgIjIkEA8P0UJQg/AqBSReVB66DfMwUephoePmD/e0stp4J2WkJUttEhMilEw7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVBYFU32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12821606A31A;
	Thu, 10 Dec 2026 14:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVBYFU32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666971F00A04;
	Thu, 10 Dec 2026 14:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914562;
	bh=MnGQFUnvwqCixizDIysPFsIU8XRFlUwxk253Uleofuo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bVBYFU32iyEJe995FlSpGC77YHdau5RT7V2LAYu07wlh+PvmP6wnVKdwgCLqyr8JB
	 QbqknucJqIvdW5EZUxAC5pkRt/Y0g5oMauLXlm0nqHzf+jfuIQNb/ubI0THb5F33KH
	 zNxOk7pOOTAwNzhx93BVfMmXc5t8wdFfCeLQ+VyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 263/592] iomap: disable I/O polling when direct I/O must wait
Date: Thu, 10 Dec 2026 14:35:34 +0100
Message-ID: <20261210134039.163163952@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Fengnan Chang <changfengnan@bytedance.com>

[ Upstream commit a302736c8c0a9311280ee6b354eb10776bf68f2d ]

With IOMAP_DIO_FORCE_WAIT, __iomap_dio_rw() waits for the bios of an
asynchronous kiocb in the submission path. That wait does not poll, and
the caller, such as io_uring, cannot poll before __iomap_dio_rw()
returns.

Such writes usually do not poll, because a mapping that needs
completion work clears IOCB_HIPRI. But IOCB_HIPRI is only cleared once
that mapping is reached, and a bio for an earlier mapping may already
have been submitted as polled.

For example, an ext4 unaligned write that covers a written block
followed by an unwritten block needs sub-block zeroing, so ext4 passes
IOMAP_DIO_FORCE_WAIT. The bio for the written block is submitted as
polled, and the task then waits for it without polling. On a poll
queue the write stalls until the request times out; NVMe then reaps
the completion from its timeout handler, after 30 seconds by default.

Like synchronous kiocbs, do not poll the bios if the caller will wait
for them: clear IOCB_HIPRI before submitting any bio.

Reproduced with an io_uring IOPOLL write of 4 KiB at offset 2 KiB to
such an ext4 file on a null_blk device with poll queues: the write
failed with -ETIMEDOUT after the request timeout. With this change it
completes and reads back correctly.

Fixes: 9650b453a3d4 ("block: ignore RWF_HIPRI hint for sync dio")
Signed-off-by: Fengnan Chang <changfengnan@bytedance.com>
Link: https://patch.msgid.link/20261201034922.203226-1-changfengnan@bytedance.com
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 92eb494aa0f0f..a26369fda873b 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -605,6 +605,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
 
+	if (wait_for_completion)
+		iocb->ki_flags &= ~IOCB_HIPRI;
+
 	if (iocb->ki_flags & IOCB_NOWAIT)
 		iomi.flags |= IOMAP_NOWAIT;
 
-- 
2.53.0



