Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911658;
	b=3Gn2IlCO4pjGc1BulpFJorpBScfGtZBUo+SzPMRevD7E5kYBeg0l/5a5PrznttgIbu0S
	 qrPNQqXHopLs5KdqO1kir91lYkeqTNvueRrkBzylzSLrk2l3GntyEq/TPLhCO65tyeW8I
	 Ku/ge8dYVcUtcRgOcOqqmXVxrEQrZhN/YXfE7isZ1H8VgdzCIDzSGkSsV03v9bvx/vune
	 Fj11jX2gMk5w+BjQfWcyJDmHgmLm2hWIB6KhMMH1IqHD0LfzvUmnJxy2q1O5L/3A39oWD
	 XsWa0inJlVeBRVfJgZfusXReGWWwZOG5qWr9b1O98gT0FVY8CCjEpOlDXlN9u00HvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67K6zl3WBAGgzN0UvZ6nmyRdjqcPiJsn1PrR1/gxsb8=;
	b=NWwxzGi874270MprdnLl22cmvsYlQQAFm5q8jgycVj4K1IEhUZRS6d2t8q/kDEfPr7g2
	 zFb6Nm+GvDFur3G2j1yvuKiDKW/J+htqF99rcW+y01bPH6Qeb5VrnzADL5mlQbRdWhe3q
	 5tjpxRS3+8boCad0BMaXlNu7ROzOcE7kNY2bELoCS/JhDWxGMZZVzLD16x5/NFIRM666K
	 podyZRjyBv6huFS0KMnelYAN5WL7rFHcaxiqaTe5FV3YjuVISYOWe1T21t+KHllcuetGP
	 3LNeBg882zePGDtcz1QBJUjrWO+50VGNxfVEjhW/y3haOKbXd5fT6bVOpPGSlhuf7dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wr+xp2t8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1CB606A32D;
	Thu, 10 Dec 2026 14:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wr+xp2t8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73F9F1F0092B;
	Thu, 10 Dec 2026 14:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911658;
	bh=67K6zl3WBAGgzN0UvZ6nmyRdjqcPiJsn1PrR1/gxsb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wr+xp2t82Gka77uR7nRkjkRSUEY2OP79E+9/DlIeoWbNm/c+fB9eBUDKzMAiBhCGl
	 LVb0Es0VqgcakvtynFm2oAoWw4GlYCgbtMevPoT/DA1+mIkU4gknqMVVvRtBkaQ+Vj
	 O8gCjfsFm72G+oqWnyaJTNl/IquhvUXjrBYeJQq8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 037/588] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Thu, 10 Dec 2026 14:31:49 +0100
Message-ID: <20261210134032.968828797@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

Commit 2f70f2cf62e87b908f301fd78b2d01308cbf2ea4 upstream.

A bundle receive with MSG_WAITALL can hit a NULL pointer dereference in
io_net_kbuf_can_retry(), or share ring provided buffers with another
request of the buffer group, if another reader of the socket takes the
data that the receive is about to append.

The buffer list is only known within the issue that selected from it, so
io_recv() has to commit or recycle ring provided buffers before it
returns IOU_RETRY. On -EAGAIN it calls io_kbuf_recycle(), which does
nothing if REQ_F_BL_NO_RECYCLE is set. A partial transfer sets that flag
for the buffer that holds the data, and nothing ever clears it. That was
fine while only a multishot receive selected more than once, as
multishot excludes MSG_WAITALL. But since commit 7c71a0af81ba
("io_uring/net: improve recv bundles") any bundle receive can put its
buffers and select new ones, and the stale flag covers these too:

    io_recv()                    partial transfer
      io_net_kbuf_recyle()       sets the flag, commits the buffer
      return IOU_RETRY
    io_recv()                    fills the buffer, msg_inq > 1
      io_recv_finish()
        io_put_kbufs()           leaves the flag set
      io_buffers_peek()          sets REQ_F_BUFFERS_COMMIT
      sock_recvmsg()             -EAGAIN, the data is gone
      io_kbuf_recycle()          does nothing
      return IOU_RETRY           buffers mapped, but not committed
    io_recv()                    sel.buf_list is NULL, no selection
      sock_recvmsg()             partial transfer
      io_net_kbuf_can_retry()    reads bl->flags

The fix used here is to clear the flag when the request puts the buffers
that the flag was set for.

Fixes: 7c71a0af81ba ("io_uring/net: improve recv bundles")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/kbuf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 6659f56e91fc6..1f95b64731dd5 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -413,6 +413,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.53.0



