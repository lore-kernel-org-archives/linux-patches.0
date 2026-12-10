Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912284;
	b=QHqE5exNqRPkjRVViLLxrZA6aZRkQvQpFMbFIvUO8FqZRVKYgk4Ia4/lBhSBBCGeLw1t
	 qUK3AzxSBKeIJ48a6hisGx8O+TK6UbfhCvnds4kvQGZTRHnb//8AovSSu1NO4grOQTxzh
	 NhIxJiq7UmTB7g7GKVNOgLKf5J5kdhwKFHUzSraOx8B9d0Rj27z+3tsLHi6ev6Nm78gyw
	 0PZNq5gXgQyRdd3xcqdT8/d4BdxrRIUPm0e/e2FcQjpO6/tbxaeC2pXjzm0+7SX33Ybze
	 iiLVaBDN/EuAmabiNWbkU4GCV7NRXACQsp2v7YibvZ7Q/zxUViPEqNSk49Trqum1GdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUy99QNEmwahuAplu5nKA1NelvdwmGVHATzB0OWHTbQ=;
	b=MV+nFCcK7wZ3Vttb/UqS+sTzFn9q7t/rtBI6PDmSVuh/hV0t0jP4MSWQoUYUUT/hAV9P
	 s0487ppJ1s0cFCO/37jg/6Y5J0ZNyqXItgPm65fSdU5wnBLMSghx1NUCy/UVc4XWSVRx+
	 yRq+CK+dDpUpembM7mr2vrJPizsFrJT3tDqNpVRtVOj6x51upFOb2DoRXuxZqlvrunuX/
	 CI8rKykzIAwPzdM/O1yGP3mcvxci0hgtuwD1qBEgkfVY+1DwINLeLpZjZ88qBhk8f4DZR
	 zoZU32xWp4y80Vvt6aRDjkt70eYWLDD4GZct+eo46i76fJaNqIBnqzsIwIP/Sl73D/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9yZNo85;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13EC606A31A;
	Thu, 10 Dec 2026 14:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x9yZNo85
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B7C71F0092B;
	Thu, 10 Dec 2026 14:18:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912284;
	bh=rUy99QNEmwahuAplu5nKA1NelvdwmGVHATzB0OWHTbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x9yZNo85WD5wH6lvqMY2brdRZzbSY3a1elWOyWfLSSByLjTBWHNvNzP3UP+AaiMXJ
	 d+MVzRA1Nnq1aABVUFEzBizsJpx3ylzXweYzxe0JMX/MkMQGk/IVUJC+Izj4IRPcth
	 bBZTpfXqM92a2JuTFUBHv/wWcGSnM8jBxhyw/2c8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 259/588] iomap: disable I/O polling when direct I/O must wait
Date: Thu, 10 Dec 2026 14:35:31 +0100
Message-ID: <20261210134038.754018896@linuxfoundation.org>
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
index 4301145674259..1e59346d4585b 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -650,6 +650,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
 
+	if (wait_for_completion)
+		iocb->ki_flags &= ~IOCB_HIPRI;
+
 	if (iocb->ki_flags & IOCB_NOWAIT)
 		iomi.flags |= IOMAP_NOWAIT;
 
-- 
2.53.0



