Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911677;
	b=YoOe1GyUXCcQDRF4o/xMoCN5XB1+2RkcrMYdmjJNc3w0jGM06854HXGW4tl2O/dsqUPg
	 ahy6EZg8rae6M4A374Jv7f/LKAt7BvdOIM2Cx9pvjMGTVdvBVMinG1p/PHd39kXV6YjXN
	 ZH07LCOHMXpKkDth4eHQwkrfRXFjFVpsQa2aLJANLJSH1w1bFay77LX3FInVNs4L2KFVY
	 Rm03yoGZlE0ITdIHHD1vo69HtSFHTsgZ2Ju0O10nA4Urjwbnfkyf1LcgD2iaLbEu7n7nR
	 14/R9o8GGThU1OjIYBAanrKdy/EF70UVzDRayzqtTOBBT5C+krnK6AaDZM0liqCuX7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fiOXcJbhXG+JWnhBSi00ArnC+rG+X2p5k8UxBlKU7w=;
	b=sZoCuFd4sjislNmjsqk1j2WisTSW9EIndiuH1CfWpD1GaIIfPwP/4Qqv3fVxOcZ+TY12
	 Dd2CPzrRDP8aCpuZcl/232OrndiYX0UrptVefPVJFeZyJCse1CppvR2xZiIY3g50BCyMF
	 ICjttJqxuNFaDvFmPU24NgcSCkDWyfRe/j28+AGIQHkO9FLwXGlsg+vFDJSazg37nAbMI
	 H4HpEuc4O4tNvLuDsILG+k4+JV7B9gWdkQqYkXrArnNG2QQ86j7HlWGesO+xrJ7dxLd4x
	 MdZbaqxKRwJDnFRn5CQFV6wQVezpAnsxT7YkzpiLKv6O6wyeyppDVlrOn2LE0XgAYpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SIZDMaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEA2E606A327;
	Thu, 10 Dec 2026 14:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2SIZDMaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FF491F00936;
	Thu, 10 Dec 2026 14:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911677;
	bh=6fiOXcJbhXG+JWnhBSi00ArnC+rG+X2p5k8UxBlKU7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2SIZDMaLMQlCRDYiXCg6lWT3ddq0RkKS0WKN0T5H+PxfSsLKOC+HpKdSP9rjC341X
	 5ZFyzqVIuhx/T7egPhYWWIDgGgBJpp6lOmzpxroyIbhYwf3/t9Yqvnv9bhRaZ//xgL
	 FEfcqm0vY+GrbNFDjUsgFeq+ciLJuEkuxNll+wT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 044/588] io_uring/net: restore the cmsg buffer on recvmsg retry
Date: Thu, 10 Dec 2026 14:31:56 +0100
Message-ID: <20261210134033.161063695@linuxfoundation.org>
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

Commit 437e79d6a2a7aba81d56c11198576a72574e6d52 upstream.

A single-shot IORING_OP_RECVMSG that is retried after -EAGAIN can report
the control messages of the failed attempt, and hide those that came
with the data. On an AF_UNIX stream socket with SO_PASSCRED, the caller
gets SCM_CREDENTIALS with pid, uid and gid 0, and never sees the
descriptors that an SCM_RIGHTS message installed.

io_recvmsg() passes the msghdr that was set up at prep to each attempt,
so a failed ->recvmsg() has to leave msg_control and msg_controllen as
they were. recvmsg(2) doesn't depend on that, since it copies the user's
msghdr for each call. unix_stream_read_generic() calls scm_recv_unix()
whatever its result is, with a zeroed scm_cookie if the queue was empty,
and put_cmsg() advances the control buffer. ____sys_recvmsg() then
counts the reported length from where its call started, but the caller
reads from the head of its buffer:

    msg_control = C, msg_controllen = 64

    first attempt, the queue is empty
      put_cmsg(SCM_CREDENTIALS {0, 0, 0}) at C
      msg_control = C + 32, msg_controllen = 32
      return -EAGAIN

    second attempt
      cmsg_ptr = C + 32
      put_cmsg(SCM_CREDENTIALS of the sender) at C + 32
      msg_control = C + 64, msg_controllen = 0
      put_user(msg_control - cmsg_ptr = 32, &umsg->msg_controllen)

The fix used here is to save the control buffer before each attempt, and
to restore it if the attempt fails with -EAGAIN and will be retried.

The tradeoff: with MSG_WAITALL, a retry whose control buffer the failed
attempts had used up went on after a short receive until the data buffer
was full. It now completes short, as every recvmsg with a control buffer
does since commit 78d0d2063bab ("io_uring/net: disable partial retries
for recvmsg with cmsg").

Fixes: e54937963fa2 ("net: remove cmsg restriction from io_uring based send/recvmsg calls")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/net.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 09ef15e0700ed..476ae9b38b63d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1045,6 +1045,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished = true;
+	void __user *control;
+	size_t controllen;
 	int consumed = 0;
 	size_t len;
 
@@ -1082,6 +1084,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_get_inq = 1;
 	kmsg->msg.msg_inq = -1;
+	control = kmsg->msg.msg_control_user;
+	controllen = kmsg->msg.msg_controllen;
 	if (req->flags & REQ_F_APOLL_MULTISHOT) {
 		ret = io_recvmsg_multishot(sock, sr, kmsg, flags,
 					   &mshot_finished);
@@ -1106,6 +1110,12 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && force_nonblock) {
+			/*
+			 * Don't depend on the control buffer being untouched, a
+			 * protocol may post a cmsg before it finds no data.
+			 */
+			kmsg->msg.msg_control_user = control;
+			kmsg->msg.msg_controllen = controllen;
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-- 
2.53.0



