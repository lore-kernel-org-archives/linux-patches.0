Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432963;
	b=uw/voZVtottqMSRZkmugUmAJTudR5jOl7msGP9vVUAbYeLQdtvvxLKhxqRaKdM/3cvEf
	 G5c/upEpQ067NqEJor9YvQxHvfp0GrAnQnpnwcw9sqCj+0LnMb2x3K56xAZ0My1BW61DK
	 Xic3G45/I3ISeEoFVs0GQi7HXs68OtwBRHBrSRPvhvwvebknMouHNdLTm0nWrcg1l1SNz
	 PIRwSAEHgG4A09ncN97an00UptoU+MWxoaCqh0ERmJ+XLny13OFW4+UBh4EwUHbASbph4
	 Qg3X6AB8EqgN9dTYGcNKeOa+CLvEVPfbmBiPZob5ugVo+s6/Eok9YDNMD7FM+3Mejgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=o75dltbKBy+loSzur1hWcGGGbUbYN8Oj5lJYbHPDQV8=;
	b=Tp05m/V0oaklhPZ+IbDmBk9tlOKp+OstMx9njoGD3DwEO/FnRru/ebdjKszcCRriuirc
	 Pnpvm7wW/SOKVkOcuYqxH3KxDCe0esnacoB5eAhnYSdb9ygnRBSgEZ/YV2AnDlc8v6x2W
	 heGz5sPCNfrjXdrlCdC6YVVzyG9RGwcFttdMZLJ+0OIsp5wxRUl3JyYSjOizQob1rq6I3
	 zNc4NGxJmOPoqDpzdVlXPZYcUmeDpyZXyp+9xdFUf7c/HEBlteDFTy62M7xMB+kB0phk6
	 CiALlj/kbtmGtix4QQAAjL33kJt2a45hMepgrpjjD9bnlwDUHusUPcfB+dbjGrrvhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BF7na6+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EC4606A31D;
	Wed, 16 Dec 2026 14:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BF7na6+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A371F01562;
	Wed, 16 Dec 2026 14:56:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432963;
	bh=o75dltbKBy+loSzur1hWcGGGbUbYN8Oj5lJYbHPDQV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BF7na6+kemR5ShvaxDr1mWZkV4LMiWAwcgf8jzYHUjxTkkEUEq8taFILWr9Wbw4w/
	 VoCOHNxr8S50NffXZGanuZLJFAyfWSeRRPV2l1lI/RjEoqhIPVZfFIewNwbN22gr9/
	 WdbLiKzA694EKNDZHyGFN8VNoA1a0mN+HGxwPWpY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Tom=C3=A1s=20Senart?= <ts@perfloop.ai>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 0011/1124] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Wed, 16 Dec 2026 15:35:52 +0100
Message-ID: <20261216145342.998570182@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -94,6 +94,18 @@ bool io_kbuf_commit(struct io_kiocb *req
 struct io_mapped_region *io_pbuf_get_region(struct io_ring_ctx *ctx,
 					    unsigned int bgid);
 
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
@@ -903,7 +903,7 @@ static inline bool io_recv_finish(struct
 		if (sr->mshot_len && sel->val >= sr->mshot_len)
 			sr->flags |= IORING_RECV_MSHOT_CAP;
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and


