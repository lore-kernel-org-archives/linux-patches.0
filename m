Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910195;
	b=bPCAnny5Akq5NAL78ZYSZiuM8YJNW5FFIPzVKXeA6kbaxExZ1/aSf9zvncL4FIkrMS4m
	 uR/aZxeoMRsekxfQL/N1OgXvFFuVc+y6vxGDb0cD+D9ztTTwrfEj00WU46ElLED++97L6
	 KVVqb0extc6R/dz1j+9ljUGvAfmnHjRwUL0SCovRmActc2d7la4fjUQ8gIX+LKpP3rNcH
	 P10czarvgyehoAR10xlaVRHR3Vc7pVGNXX3f0qK9lDdZwZxvutGHZ1Agqgqha87nOgI5n
	 hRVr9tuB6TrtsyRdzsAeSmwGiaIqBdWUfpeCHGYEjJCFzrtd8VsNhmqaGwgnI4jYo7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iZwOejsblTArKOKXgW03So9M1IFbHQE7np6kRgZaqfE=;
	b=XdKbVqQDOf4SXSgxvDGXoRWAW1Mn4KTBgffz5VGvTkfZEMunGM1F+SWcCLfKDpRK+QcT
	 KPvuB31hfCBnQQKfnNIM7ONEixRqRg8thSvaQDKJ7ncVJ0iKgKdjvmPGYzAPiJjQzmlLT
	 mr6ur1HGHsrfGbEAVE2SVT23RD5Wybkti7kDWxf0FNr/AqGH/ZUJcDHrpORU3W96FVqVe
	 0wuJFWyn6+HA8UuIySDb+lnCLNhlseOelqCLBJnma3c9uL14IxjEckxrW6/ZfXqpgKsmp
	 rEtAkx8E6IKS9hzM7gP3Hmw+P3eS6YP8uueBSi6LJVNt0WISOydZdrK8byGDWF4HdjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ey4mme0T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2C4606A688;
	Thu, 10 Dec 2026 13:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ey4mme0T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10E9C1F00A10;
	Thu, 10 Dec 2026 13:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910194;
	bh=iZwOejsblTArKOKXgW03So9M1IFbHQE7np6kRgZaqfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ey4mme0TrneG7We0SjpvwTkPQM8smdREsN1UCOMrUTMdEeYpMm2f9ZtyeEZ38qdRu
	 pbIKr+40/myjABZkhQ5vR65dzKD3EbDOzhJzK2tNi82A74J/VkFRSPcHQBYnkmNt1/
	 DvqvyLogUYg9K3MIzcEAyGi4miNCm9jK9zqnTXJk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 026/509] io_uring/kbuf: clear REQ_F_BL_NO_RECYCLE on buffer put
Date: Thu, 10 Dec 2026 14:32:53 +0100
Message-ID: <20261210134023.968627901@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/kbuf.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -428,6 +428,9 @@ unsigned int __io_put_kbufs(struct io_ki
 
 	ret = IORING_CQE_F_BUFFER | (req->buf_index << IORING_CQE_BUFFER_SHIFT);
 
+	/* only covers the buffer(s) being put, not a later selection */
+	req->flags &= ~REQ_F_BL_NO_RECYCLE;
+
 	if (unlikely(!(req->flags & REQ_F_BUFFER_RING))) {
 		io_kbuf_drop_legacy(req);
 		return ret;


