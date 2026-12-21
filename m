Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870002;
	b=cAlTen6aPWjSlmg18rtZld6+ALB0Dc0PjMgcz9muA9iUVbhAylCkX1Bw3chCGRbtGsXq
	 Oalk0WoMeXCwO1xmCaV6wVUBh4xpnOxczO3QeaXKvrolYDVxebHcUnbgZcXVBgYSGq6cI
	 i5VhBgdVWn5x/gJgkfET/oG3NvUzp6W40/dd3nv0jsz+r+Kr6SwLlxhYIV7fm1pNondmz
	 yCq/gPu1432G2Nsuivv1uR4Xn4u3+phHmu3MMHqcgnyc6OvQ1CIOjg6rm0wmFrcR+0F/1
	 suAO+ROwGR6siKfsdxRtascOTcaLrJXEoxSSLVmp1tLVNwgHxEP3z0T1t/kGInFvG/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bfAfvnpv9/8x+HDh5L9RlriDIXygOlNr5yh4A+OFHds=;
	b=YxmadMFK9d9dsI39TBGSG10AFT2RAyBt074CfLH1IOVV4E2J1JgaSXjy+lDDdNw49Tw9
	 xn549LPnE0ZVapCzXSeC8UOqgCZqHuyst0/aXDDW6oXqwVxi4vDlWhmiW+SRPLQ3YtTkp
	 SoB69tGL1wgCjJIM/CE3WAoh2R5vfO3nsOdjJRP476c7O5FBIEA9+z7epVTd9bjfY84XD
	 J4w67Cor6KQhBd2UmZ7Nw38E5iiX+NJhXx/a986IS64eQOMI57qUTsZlS5rltfsGnIuo+
	 wHxUQLCwRcaZD/MVvTwIAIQoMM3uirToXLzWHEMI3+PZq7zbdH58tsCJVF11mRUZGHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6W1GLOi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E94606A31A;
	Mon, 21 Dec 2026 16:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z6W1GLOi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18A8C1F000D9;
	Mon, 21 Dec 2026 16:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870002;
	bh=bfAfvnpv9/8x+HDh5L9RlriDIXygOlNr5yh4A+OFHds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z6W1GLOibuOVrv9nmoTqF+0w2UiiW4LeeIzbWoVFAC9mKLzGFlTkp1CXB/OiV/Drn
	 zT7bDE/295M1U5sDiESyoRQ/CnSEGpzc5uKYg5hmc7lAM08C4el3MCLch8nrM+ihDJ
	 7bgGcEhRJ28MlKt8nnwL6WvZHvQsTtBGl5Dt+GcI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Eric Farman <farman@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 225/336] vfio/ccw: Flush notoper_work before returning from reset
Date: Mon, 21 Dec 2026 16:52:46 +0100
Message-ID: <20261221155108.605355028@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Yuho Choi <oss.patchbox@gmail.com>

[ Upstream commit 4f4cc34b3d23f1c1c92ac062de6a0a6ee919d63c ]

vfio_ccw_dma_unmap() is the DMA invalidation callback, which must unpin
the pages covering the range before it returns.  It calls
vfio_ccw_mdev_reset(), which raises a CLOSE event.

On the normal path fsm_close() calls cp_free() itself, so the pages are
unpinned synchronously.  But if the subchannel cannot be disabled or
quiesced, fsm_close() falls through to a NOT_OPER event.  Since commit
0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational"),
fsm_notoper() only queues notoper_work, which is where cp_free() then
runs.  That commit flushes the work in vfio_ccw_mdev_close_device() and
vfio_ccw_mdev_release_dev(), but nothing waits for it on the reset
path, so the callback returns with the pages still pinned.

Because notoper_work runs asynchronously, vfio_dma_do_unmap() can exhaust
its 10 retries before cp_free() completes, hitting BUG_ON(++retries > 10)
and taking the host down.  A further CLOSE cannot help either, as both
CLOSE and OPEN are fsm_nop in the NOT_OPER state.

Flush notoper_work after the CLOSE event, as vfio_ccw_mdev_close_device()
already does.  The flush returns immediately when the work was never
queued, so the normal path is unaffected.

Fixes: 0c11f61a876e ("s390/vfio_ccw: Move cp cleanup out of not operational")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Reviewed-by: Eric Farman <farman@linux.ibm.com>
Signed-off-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/s390/cio/vfio_ccw_ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/s390/cio/vfio_ccw_ops.c b/drivers/s390/cio/vfio_ccw_ops.c
index b7acc25320968..2e80363dd7a89 100644
--- a/drivers/s390/cio/vfio_ccw_ops.c
+++ b/drivers/s390/cio/vfio_ccw_ops.c
@@ -25,6 +25,14 @@ static int vfio_ccw_mdev_reset(struct vfio_ccw_private *private)
 	 * and re-opening the mdev, return an error.
 	 */
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_CLOSE);
+
+	/*
+	 * A failed CLOSE leaves the FSM Not Operational and defers cp_free()
+	 * to notoper_work. Wait for it, so the channel program pages are
+	 * unpinned before this returns.
+	 */
+	flush_work(&private->notoper_work);
+
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_OPEN);
 	if (private->state == VFIO_CCW_STATE_NOT_OPER)
 		return -EINVAL;
-- 
2.53.0



