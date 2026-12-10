Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913923;
	b=JwXoWEiAG2yLNChAPatl5P096QyFcqbmqj7RWDxxp4F9ILDKqMkjPYjpI7so2bNWHtcg
	 JMGBcFaEwRWlbZaavR89yutKWknsyZtol//QMMs3elfsb86bhjcL3jBak/OOG5H0AcuNq
	 j+liXWdDBMwQDmmk9NbMqcDVBOuDNHCaSu8RJCJplD7tKzo/CaHiI6dCfI3ur8kBF5W3W
	 K0DysIIo9cBazFyr8cetdq4EybZHewENudipl2IRgQmoAZK0wFxiX8onPFB4n6WiWh2Xw
	 MmZz14Hxbgt2MWdK3epTbaULLNLMufNBpNIo/ZbxEUaMJccZJN5b/MCjicdaD3Mn8Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P2jX6YVpRj27XBtl66MAjcoXMb4cdUYfGzBaRScUDiI=;
	b=15UJ0RfjaPVYAy0up1AMRCD2U1hjRD1DwBKbmBV1bHaFPZJ/VJJJWd2u5gpLrHVuU7om
	 4pftw+530l/+cjExjknZ/z8oR7UZUk9/T+2BUcvspySO8Swo0DldNqI4qCn5KpPTqXxk3
	 LqjUmUs5WuYius3kne3dj7uNvfqb0nxnZe7CWS8ssacG8HJT1kT2uwt3yszVlswN7cPkE
	 /GL3e/xPwTIyu/5Bg2xZB5L+hwmEsrpX9U76dWzWb9z/c5rLrokf7TbZYJKaa3wlKFOpg
	 WIMkPRmvAQ2wlqH1lDcqmTn/Pj7cCNh6O/pywNMTSfBOCK/89FNIlJJDajxhUnLf3Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZSCtKdl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3129606A329;
	Thu, 10 Dec 2026 14:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iZSCtKdl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 141281F00936;
	Thu, 10 Dec 2026 14:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913923;
	bh=P2jX6YVpRj27XBtl66MAjcoXMb4cdUYfGzBaRScUDiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iZSCtKdl3XzmTDYilvBl9vfBx+lCB7Ab93z2KRWGhnz887BDmVyyMDQBR1V51dIbW
	 20+QuGJYzDZc0m6KlonUfiJerf8ZKhvR5O+OyUxEf1La+TXwK03+OryTfrIatSsek3
	 nwpzNCLFlAJbx+u1F80x39ljZ7DEPlKbRN48h2VM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 084/592] io_uring/net: dont count the buffers of a send bundle
Date: Thu, 10 Dec 2026 14:32:35 +0100
Message-ID: <20261210134034.532684285@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/net.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index cc92e892fb53f..01a3ad67474b4 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -535,12 +535,10 @@ static inline bool io_send_finish(struct io_kiocb *req,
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
-- 
2.53.0



