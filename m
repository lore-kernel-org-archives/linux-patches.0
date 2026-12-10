Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911675;
	b=49CDZcJndNQA3urxQgH0ACceVsn9H8Ja7dc0pDKS209Hg6264C+Y5vRLfpiU1TsmP9Ig
	 mHxhqc93hcK+b/u+1tKF5Vz7BTWFgh7rp/pRoS8g+eoCI871qUEMONrBIPmm/0x6uSMo+
	 3XyuyL/NiXENFahEeZ4DrjRbgHPdWpZC9Cv1+JtlnurmaGvTiNX48oERuX0lq0E1/26iM
	 l1jtCBVANZUQIEhdumOIff9wVl/pZoB/CoKxyfi1owwHRIG9bjapw8NrEgeWDz8zXL7cD
	 iWN2tTkn+NQN3Z7hyBe11FY+WZOkLWNH75uSttuNsLnvJukmjImOyWcspM6Vlv97fSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R2MmeGBi+rsP6cUPlPY81ED6kFKbBuz1nvFWJfX4Ivg=;
	b=Acxu6eoxvpRgSEiWppp9ownFPyoruJVOM9XHrwQTFlTyRX33YUv4APDG4GESwiO4w6tM
	 biFT0cRJbU33m5vgc5jhEWOFwj5BaDO+/VTxG4CbFcHWRYR+/gwHTSBJsDvbLV5Vj0N9N
	 nirb61ca1fJj2LVrqo9hgN5TcigAEF4bLaLkeAnRPPhMSYSetyE/mQOm5YymiGINKaq1G
	 7kNlAXU9qt6yNNut7rI3XIu7ICvBneSYiGzZx6oJwFu8c7h0FdFmO3asffLY6n6/l5Zpe
	 ptnoXSZK1sSwGE1AeODE3HQffm4dRcFNOtL6C5AAi6RIpDw2SA3KmQ9WDPmNKpdOdiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SvswlPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A6E606A31A;
	Thu, 10 Dec 2026 14:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SvswlPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42BCB1F00A04;
	Thu, 10 Dec 2026 14:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911674;
	bh=R2MmeGBi+rsP6cUPlPY81ED6kFKbBuz1nvFWJfX4Ivg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2SvswlPFy9WM98mGhwCB+lvdiW9785DLmNK3Hde4H0J1OFRAETwi5bWLzjONZZ4SL
	 eAeFz3AsiCG7DQwEm95PA+IMC4LebMcvi3kh01vm95o+f9uzDTvEJRvWU7BflOZ4n/
	 fsFz9obEN6gsFfF958nQwh/XkQRB3fWrpCGPXTJM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 043/588] io_uring/net: dont count the buffers of a send bundle
Date: Thu, 10 Dec 2026 14:31:55 +0100
Message-ID: <20261210134033.135097939@linuxfoundation.org>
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
index fa70b07b73f8d..09ef15e0700ed 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -533,12 +533,10 @@ static inline bool io_send_finish(struct io_kiocb *req,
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



