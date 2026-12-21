Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869109;
	b=QaVf+dLE/JLItnP5v2soiTqib1ZzCF4jIcIg07MCSQwvJz8uYaF5Zcsxl8CliRke+v+A
	 hfLkZ0PngEwHtznwt6NWxI8dNxghJdd6WZWGOPxtwej6DfwkeT3t2nHy1Aidaopn9UsvY
	 /I4cuK/Yk6Ve5bi6ptcoMXYlkrAFcfuk5JUNX6MBzX2j2JNth6qp9I/EbDZoet1YIGD6l
	 j/3vOnQKMVqf8OFB4sumUJdbcM3UVp/Q4uTd1KjlQV0GPUN/NDfW3HICRiVNaInm/Xhfr
	 n6TrogBmK5Z+/Vf1sXeLcVcSLhn+w4pPXy9IQH+ttlILomLgL7LdfVUsNpb+YOeDbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f+C9SwAs7V5Vd6JTzDY1P0yMRSEqP9NG7aZr8oJfnDk=;
	b=Z+sz1evqaetXHpvLha0fsAxS1dgAzfbUFVOQ7aW5DxTisHGoQhSn9IrBeqEwNHGYN50x
	 +vEVCsQKdY6r/L/zacgoyKVbI0V1RqXe3iwH0vTdnqLNGAgnBCSA0TzBDl0dcl1cF4pwT
	 gPUp+WXr2LZWZmIT3fm4ALj20nRejCxjI0twsruqlocqnckkBRgYPZbaeJlhwxV5kDWyi
	 KIqVp2yeac+nWu7WL5e8xio3KOW3WHe+uyAk/yl6wBGhtx2cxHs/C5o/Q2nSI0EYe/b9o
	 28z+9cloUrH5RyQ1NTiUmaZZetbnCMAhywEItoiyi6RhPae4uRgi9POXp8/xNaSOkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T+iDgK10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1414F606A684;
	Mon, 21 Dec 2026 16:05:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T+iDgK10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D591F000DE;
	Mon, 21 Dec 2026 16:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869108;
	bh=f+C9SwAs7V5Vd6JTzDY1P0yMRSEqP9NG7aZr8oJfnDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+iDgK10tpmVVYPoemrwon0gUMprHBREKq8sRbObfQe5TFdmeFrImCF+GS/wDit9T
	 dmR99JQj4GXOxVIAWKvCk1iEMvpu8BSJGptI+h6X9dcwa3ztkfROxSZJ+nPrEHilhM
	 OIR94HRCBFGAxfVOD71EZgpUQWBFrSsv0gtgqngA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuho Choi <oss.patchbox@gmail.com>,
	Eric Farman <farman@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 263/359] vfio/ccw: Flush notoper_work before returning from reset
Date: Mon, 21 Dec 2026 16:52:43 +0100
Message-ID: <20261221155112.157239080@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 5ce91285c7d52..8e0a2edbd34ab 100644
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



