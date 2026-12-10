Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910347;
	b=ZNtd4vu9OhGP0OouQxOthPi6B2GeuDuyZuCicUVsYjg9oKPvbbVpweppP78YbmGt21Ts
	 GbRyKdwQVnxJeyazbOzJND6l/jAsBWfo1UeRiCFBbfkmsKvtBDqyAjrE8uvXerWhn8ZzS
	 CmCij+e5/TxDMZLlfEdpZ1pzI+3dr4UojWZXhWCm2ZRZdNrYLZPntLmSfAWpBNfHXM4uA
	 Kg2l8cvxqOhN7jNrmQIVZ21Z+/rekQgWQwBPL3i9lpgKM30B4qB8IkxM6jkG3gX2R629+
	 2iNDIF2cJqFLgbmILA9/1OGL92euJEA/4DI8g84XNyemteMERLgazo8WioIlzIQsBNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dq05AoW25efVOD9UbAg9jBcj0eehMPsrSlGQ7qKBIMc=;
	b=mF2Ctc3+waW7uW/0vxnPzuHQGFkF9L2mkbtjDPoa6xpyW29G1Km+TXNjt7ZtXd7U3ZtL
	 jKoiYaNPPtP5K9dYCOmSfz6CD6xAWgRxOXbP8w1E5XXC6yQr3kw6A7OKI608EX3jsfBM6
	 3rzftPSLhSMkcvev+SLQjb101ZXm0k2VMfqy3Fmw32DRy76vFpfrk2HfWfp4pZG+I8T4P
	 5lDZd5bo0/+Q9g1LJQpeXWsE2W8llrYsbeApXiv4WSPccpMWbHzkZMmjXgdAY9NZUl6VM
	 iLejiK6p+MSrogUb6iD/CIAiPpfUVchtr1fpvxfcafpKEFuI8dtUPzQljkoAl9R5iZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AMie4pd3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3039606A327;
	Thu, 10 Dec 2026 13:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AMie4pd3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FAD1F00936;
	Thu, 10 Dec 2026 13:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910346;
	bh=dq05AoW25efVOD9UbAg9jBcj0eehMPsrSlGQ7qKBIMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AMie4pd31i2NjtGjCKjo2/X2KY6NzFQJCzBaojJaKISmvEiw7GsoHxEizxtv7U3D5
	 p/CP/ZpZRews7ShPDfwkjN0wvkFs76gF7ehq1fGZlXohVS+l+J8bw4O82UCwak0yJs
	 HhH7TK0lrhLsXDMk4+r3WN+TbqAnNcfP1Q+pxGNs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 031/509] io_uring/net: dont count the buffers of a send bundle
Date: Thu, 10 Dec 2026 14:32:58 +0100
Message-ID: <20261210134024.097329551@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

Commit 449c7dc8502404b3a95ffa75cf5b54be5350fc49 upstream.

A bundle send on a packet socket with a TX ring can cause a
slab-out-of-bounds read, if the frames in the ring hold more bytes than
the iovecs of the send.

io_send_finish() hands the result of the send to io_bundle_nbufs(),
which walks the iovec array and subtracts each iov_len from the result.
The walk only stops at zero, so the iovecs have to cover the result. But
io_send() only tests if the result is below the count of the iter, and
tpacket_snd() ignores msg_iter and returns the length of the frames that
it took from the TX ring:

    iovecs                 = 2, of 1 byte each
    frames in the TX ring  = 1, of 64 bytes
    sock_sendmsg()         = 64
    64 - iov[0].iov_len    = 63
    63 - iov[1].iov_len    = 62
    62 - iov[2].iov_len      is out of bounds

The send side doesn't use the number of buffers: io_buffers_select()
commits them at selection, so at completion io_kbuf_commit() returns
before it reads the number.

The fix used here is to put the buffers of a send bundle without
counting them, so that nothing walks the iovecs with the result of the
send.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/net.c |    8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -515,12 +515,10 @@ static inline bool io_send_finish(struct
 	bool bundle_finished = sel->val <= 0;
 	unsigned int cflags;
 
-	if (!(sr->flags & IORING_RECVSEND_BUNDLE)) {
-		cflags = io_put_kbuf(req, sel->val, sel->buf_list);
+	/* Committed at selection time, so a bundle needs no buffer count */
+	cflags = io_put_kbuf(req, sel->val, sel->buf_list);
+	if (!(sr->flags & IORING_RECVSEND_BUNDLE))
 		goto finish;
-	}
-
-	cflags = io_put_kbufs(req, sel->val, sel->buf_list, io_bundle_nbufs(kmsg, sel->val));
 
 	/*
 	 * Don't start new bundles if the buffer list is empty, or if the


