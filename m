Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910232;
	b=C8HuMPUlLlciJBT0PM/l5ezjg5xGvka0WFbWDPTVcdtq0A9ANT/4sj0aTN+iPMhAgN3o
	 J9JVdbgkm2Nc3R20TByu5BYfKN/eh9ssURQXZZkVtZRHiciejMD603NkBPN0WXwV6ASwL
	 DlyGjUIj+Z8CQJuSnkJ4h+Zq59qKAp+SSvlxnN2XOp6/xuuqBPaGhtwz0mmlVidaqgBRs
	 ++ElUEW3/T5dG//Q/J37aHgbkhk6Uijr1YD7pXxSlyu8kfFAI9h/3l9qXYUj9AhHecymR
	 cFtFC7wQPtdczHFiX8dZZT7prQKI0Gfi9fhh5EM1mlKq1WsTZ/RPgUd+Wq62v9Drn3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5VFhjisWXvsulqIwelRdkb1ERGoqWfh7GJ1ZCwOBOc=;
	b=ffaIRZgQx9PbHuMoURSnYmFph5Yy+5rAelz056jxn5x4SYd/XiCvgnS907NP2jiuXFp3
	 GTPXSO9p3v6FHriONC+N/R4n7+TjnKI2p+VsSz5tC3xxIRFl8NwgdsLS8mfl+pB0IkaWg
	 FAdNteBOXzHy0f/cuxIInhX7Kz5c410TvYG7OA2FNV23ZcqYDVikaenaP6//OHUs7dso+
	 iym9WfJ5HKcpoE/1BVmjlCDnf7oJBNrYDSPucjFUX/Pw09JTMmrtW98BylEDOyP+VW4Kc
	 EpmwiK22nRgpIrSFLWoWEX1qyevBRLlzTSJZ+2F+hC1yc+VspBTObKaKHB1OSUNg7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=drJQTZvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07314606A31A;
	Thu, 10 Dec 2026 13:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=drJQTZvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 584291F00A04;
	Thu, 10 Dec 2026 13:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910231;
	bh=/5VFhjisWXvsulqIwelRdkb1ERGoqWfh7GJ1ZCwOBOc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=drJQTZvHqSphR397TVYTLar0n9LzFuxUZI/Jb2H+YV1Kvrp/RvQ/K8Rv4oJNIoK0S
	 XxEKcmQCCMjOFNtZ4J3BKgO0G33kSfrZwl4HGFgOCLzpf1+HpsHgHy0jdmPxRr9zaS
	 PV0ljZ+zdvC4dCMRGwg7tKyENh1WNC2Ssseu6kQM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 032/509] io_uring/net: restore the cmsg buffer on recvmsg retry
Date: Thu, 10 Dec 2026 14:32:59 +0100
Message-ID: <20261210134024.123993729@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/net.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1047,6 +1047,8 @@ int io_recvmsg(struct io_kiocb *req, uns
 	int ret, min_ret = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished = true;
+	void __user *control;
+	size_t controllen;
 	int consumed = 0;
 	size_t len;
 
@@ -1084,6 +1086,8 @@ retry_multishot:
 
 	kmsg->msg.msg_get_inq = 1;
 	kmsg->msg.msg_inq = -1;
+	control = kmsg->msg.msg_control_user;
+	controllen = kmsg->msg.msg_controllen;
 	if (req->flags & REQ_F_APOLL_MULTISHOT) {
 		ret = io_recvmsg_multishot(sock, sr, kmsg, flags,
 					   &mshot_finished);
@@ -1108,6 +1112,12 @@ retry_multishot:
 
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


