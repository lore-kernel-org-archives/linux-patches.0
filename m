Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440490;
	b=kHF9f/VDgGS6vV2lc5MkDgZa25i5BIKlZAluwlkn3DqMgSML2NFpMlg6xS3HDVFGMLkG
	 vhYu+skkmjdwA0aXZr0KZh+iqtwS6WiimjjucOqETh0fdFzqbA/doBSS04mRg3+ouV0l+
	 AkG3hFI/BztmgtVCBc6Iz/N+CCYJCKisljP4YoLXNuJrFfGK3TSCf7tUdcgvqsfs2KubS
	 7l8xasaYXAWFCAH7n2NVoNaCJXw9sOQ8NGdCUstNRJoA3XtBby/2Sl0KT6+VLBhIMQ3RV
	 Bw/szi8I6F3gqFUP9qrxFyPC89ExzkUytbZdeV7acVhwQvhREbz4hqnP12cTjQ9I+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ggx+7OipiAzavi3o2nPi3XBbnVU3lXGiUztpzvaJZDI=;
	b=3XP0ywVu/aWYb+eAhV1P/O7qDu6Ecs5Q27W4bBNH9b88VVkiQa7jT+uWpLIpPmTVq9lP
	 933M1EYgXNPx0Cif2aQ8/ig3ydM2dkMdXB1GFd+xG1095FhnZYcwZ6hzD9Fqm43/ppDr2
	 RJ3xIzZqQhL46WxEYZzpzeC5NYBAotBLMLdh8aW/uJcvq+Es+sllMJDGDGE22IOz+hxzV
	 rod5y3SAtdQEAyeHZTCfF1dPVfrrXz2y5aQIS3rRdObOncdKYZtKVP1RFIH90TyqPm8sm
	 k6zDCSdRxJCAe7utlc9Atm2dC8GVq4w8w2XciNWaRa48kmcUet4kgra68TmCoSlFIJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2lYNw286;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4652606A338;
	Wed, 16 Dec 2026 17:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2lYNw286
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FC091F01568;
	Wed, 16 Dec 2026 17:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440490;
	bh=Ggx+7OipiAzavi3o2nPi3XBbnVU3lXGiUztpzvaJZDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2lYNw286RQvd8LMsK6njNDKW36YWt4MoHmLJr/qNooNjtE9KSub3aSjV9orVIj56r
	 xyNZz6MoazIRlHxFsDaTgC7aNMp7pHIKxx+/AiNaupfM00S9syn/H6SEmI1bkdRIbj
	 9WGgrwUgg9Pk+5pf/kz2EHzwG1PUnnS9wWMketl4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Tom=C3=A1s=20Senart?= <ts@perfloop.ai>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.12 086/747] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Wed, 16 Dec 2026 15:42:36 +0100
Message-ID: <20261216145307.988757147@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tomás Senart <ts@perfloop.ai>

Commit 493c207696962f0914aadeaf14ae6e423f34bfce upstream.

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused
ordinary ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer
consumption and the other receive completion paths unchanged. An empty
hint left by an -EAGAIN attempt also no longer ends the request after
the application adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one 64
KiB incremental buffer, a receive with len 4096 now returns 8192 instead
of stopping at 4096. With len 2048 and a 6144-byte multishot limit, the
first two completions keep MORE and the third is terminal, instead of
requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties
the buffer ring") also made these bounded receives end early, so this is
in part a v7.4-rc1 regression. Real exhaustion and other terminal
conditions still end the request. No CPU or latency improvement is
claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/kbuf.h |   12 ++++++++++++
 io_uring/net.c  |    2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -120,6 +120,18 @@ struct io_buffer_list *io_pbuf_get_bl(st
 				      unsigned long bgid);
 int io_pbuf_mmap(struct file *file, struct vm_area_struct *vma);
 
+/* Validate a selection's empty hint after committing the consumed buffers. */
+static inline bool io_kbuf_is_empty(struct io_kiocb *req,
+				    struct io_buffer_list *bl)
+{
+	if (!(req->flags & REQ_F_BL_EMPTY))
+		return false;
+	if (!bl || !(bl->flags & IOBL_BUF_RING))
+		return true;
+	/* Paired with the producer's release-store of the tail. */
+	return bl->head == smp_load_acquire(&bl->buf_ring->tail);
+}
+
 static inline bool io_kbuf_recycle_ring(struct io_kiocb *req,
 					struct io_buffer_list *bl)
 {
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -889,7 +889,7 @@ static inline bool io_recv_finish(struct
 		if (sr->retry_flags & IO_SR_MSG_RETRY)
 			cflags = req->cqe.flags | (cflags & CQE_F_MASK);
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and


