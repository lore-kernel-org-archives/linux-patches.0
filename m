Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445163;
	b=zlMe1bYlKlwe7QkCoX5Qlv9k1WHtLZR3Cc+7DXcla1nvZG95HtI6+WYTNwzRxTW1wIcF
	 gah+GNm4Yl9lZrhDV/LV69I329WRkRRgGDcYK3bFzbo7PfXPWW0zs4fc0ic+KamRtGd93
	 xoJjSsOjwq+BI2aqXaG4YvuBnGVEJk2qGg9BfY6ZiYDanBq3Z3kPlsTSOaqe1hdgMFfG5
	 8qvwHcUMPNypdZLBVV5nSMBitkTCBiyuB6lREBur9RZ5p09iONuMnj5JIAgIxZWPU7T8j
	 XLdc1WMj68Z2pXfeo06vm6uGBo0hQalEXlhWOVQj+Eol7yNg30ecMvZXrLKfp5V/O5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lG5D+8W+yE7RY5jmAPuaxfmp0D38yl7a9I2PkcgjGes=;
	b=4KR50/cDiV1mpM906A2wrS7HQwY3H/kveX5FhW4qZXZEqS+RRcUdJ6kwD/+UoEFPz6V8
	 QyHuhUTOxCXXH0do5vfN01LsSXHhFe/juai+Sx7G1DoTbmhm40JuyPadmcXoXOWoDdjwS
	 pWAwp/IKFAF9w2ZHz+/dT6q9a0bOyBmUqD6BEgjljCOR2tJWKcdwduzaL0hzKhmOrt6Qw
	 JzBtg+TrGQKOUNHk/QZde4o5P+QHPpbxs7N0UPdcayhD10vWHmNl9gJtOOx6jkA7ZsDH8
	 LUnI2LP/n6vMvNYFGlPqffNHQ0EZnhkppDsnrO3wXTxbQMpUsELfPb+g3+ibDvOY+pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n42xnP5b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4744606A322;
	Wed, 16 Dec 2026 18:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n42xnP5b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320901F00936;
	Wed, 16 Dec 2026 18:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445163;
	bh=lG5D+8W+yE7RY5jmAPuaxfmp0D38yl7a9I2PkcgjGes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n42xnP5bcgxn66KojnvhMbO1euFX4jHff69gbGbtBCUkexoY/LNNGKNoaEe6dpRND
	 /A7H5pLLNP+vKV4R6CDBx3gL3SQjIvZPyp7x9OcQAOHuuywsSPb/ymmL5FYpmGm4Uz
	 D3U7rx+BR578MyPhxej7qEMdxcv/W7/0jC+c2004=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fengnan Chang <changfengnan@bytedance.com>,
	Christoph Hellwig <hch@lst.de>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 364/540] iomap: disable I/O polling when direct I/O must wait
Date: Wed, 16 Dec 2026 15:50:21 +0100
Message-ID: <20261216145256.371683970@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Placed the unchanged wait_for_completion check immediately after the existing dio->submit.poll_bio initialization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/iomap/direct-io.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 69347b08116fd..3af470bac673c 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -516,6 +516,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->submit.waiter = current;
 	dio->submit.poll_bio = NULL;
 
+	if (wait_for_completion)
+		iocb->ki_flags &= ~IOCB_HIPRI;
+
 	if (iov_iter_rw(iter) == READ) {
 		if (iomi.pos >= dio->i_size)
 			goto out_free_dio;
-- 
2.53.0



