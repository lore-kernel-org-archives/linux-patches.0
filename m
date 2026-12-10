Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913901;
	b=cdj1BFIl/ZgQsX/r3kQu7YbGghY1n/gZYIlhuG0QzUMRbXQU31b6n8MiLoGy0Jbl2ztF
	 KscAwkNVXf3WHTz8bXZd6ajXXqZKU+pobuTL7rjrBFYPX4Y2E6sdJhygkQuYuZZuzZWl5
	 FtljWwuKIHkrtGwYZvv1f76en/4pqgP9est+7k687Hyw5dPi7uQdxU5YS9NdC7nm8XndQ
	 wcNPLsxfVXyl4PQPXwOpP/trUzcdIMMqTtfMcor528borbnJrYUn8il3D416wc/Gymi1c
	 wcLDqWqPab/7RlReqs8ZknafPPhbe4ppWCfixCZ6NJX/KsBOmPj3E6KmsZ1NbSmGB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913901;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBBNo6i1afGRh0xRZ3GwaKeu33kZEI3RsngqT7S8VJ8=;
	b=UzVAcJkrURSk4x1vVz0OuVmEzMUbsLoqLzl1kAEvp4ZfN2hmondqyMjBJ0Z2WKfFWR8Y
	 XgwXKS29T6/GdCfZBj2cZ2QHCDZQSBJCY6lHLngbrkkAS67TtpcSfbfvYfd+dNlwY/aKl
	 HiMt0YTfunCUWji2u/mRxH3dRNHh3WpLTX/pupdrLyA37I9nKe1FvzFPpOw/QNcxDZtmY
	 dxp8UG7tdxgtznzyFo73oNBBAHI2PUj3ImSHfcUWYuPD+ztvwqv7tjNnk2PNHZUqqWXT3
	 c3MwDCMrbj5HBuSfjKUGyEn3q0EwdcAHeQEG5CThO7KXfNKU8Iv+3cvR3o4ZZ2EtFHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjMgvfP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03F9606A32D;
	Thu, 10 Dec 2026 14:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bjMgvfP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D54D1F0092B;
	Thu, 10 Dec 2026 14:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913901;
	bh=fBBNo6i1afGRh0xRZ3GwaKeu33kZEI3RsngqT7S8VJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjMgvfP5/lW7BMUdr4gVYenDvbgDa+Z9WPFXNTD25hJ1S3w3mFiDag0nX2b4mFDZX
	 xToXZ4sVPWaY3f42usdLWIhsBjz2EHNO2a9Xepz5U/lEmNn2mFS0PM1eDTui/1JpWf
	 XdfK7jzuL4uH8zQHmkMIaQDyvwVDXXwF8sp2BjoU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 076/592] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Thu, 10 Dec 2026 14:32:27 +0100
Message-ID: <20261210134034.329560440@linuxfoundation.org>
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
index 9d6b7c433eeaf..22c0da122827b 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -403,6 +403,9 @@ unsigned int __io_put_kbufs(struct io_kiocb *req, struct io_buffer_list *bl,
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;
-- 
2.53.0



