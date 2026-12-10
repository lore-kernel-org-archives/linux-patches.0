Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913899;
	b=zbQwQ7Uc6enJ5iXYum1ffjS3SjZLQMJzLiXDywk9Dr66VIDfIPXpi0q6uk1yPEi0zUTB
	 rgHqp9bWw1E76uuPSDrYoZkZIHuAII1F8zbppJHuZNwF9NxtFq25VG95+AZEtP3jS2o7T
	 otRXCM/yyvUhBEE7XBqmbmF05ApVgKSfeifc0t/CeX+RNIpZr8WfbRH0w17dgf/34jXqy
	 QHKTOQvq97JRCLKcl3gR69yw8QHFnch51IvNL4aFplFDfmdpONVH1BUiMtAAlgHOgcPI2
	 Hy7wH3RQhOya7ug55yntwUW/wiS2mXM7f31bqgMp+758mlfCbVskaXwd9CRH1qro30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQ5a585dY20kLAcMNQn74rKDZL71QMkFD5YkATr4/T0=;
	b=FsXbT9HOVGW2x8uAFttqLmiFbrBney2oDFoVvEpDRVwwu+8+1/l04pVxBUoIdpXxPspi
	 wXv32wsND6U86bIh6vHV1V0BmHYccWOnudxPEiNQs33tgKj2+5UUlFsTdNd6UyMJJIdkG
	 j3mAPLlyqu8w2JOcw4n7PT9DqKO17tsjX6oRMYkVPafoMOkKFVsnLJ+F9bJ5kwoYbs3Sr
	 HiKNptSwwzYyrLJ1zbnN6UC0N3ynQ34zOFI80OyY7zeivqyQGuGc7MlhBs8zNqvC+od9e
	 K5YOkaeqmUBiMV85dO1k5dP5lL4fgxE2Oz4zkyLQhIYDyhKyBc+unzFg9OTGFp9pjvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvwKEybm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05AA606A31A;
	Thu, 10 Dec 2026 14:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FvwKEybm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4388C1F0092B;
	Thu, 10 Dec 2026 14:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913898;
	bh=fQ5a585dY20kLAcMNQn74rKDZL71QMkFD5YkATr4/T0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FvwKEybmVf9hZ2FnCsqOiYLdizKErCKhVpc0AxUcU+CQHarykyozZb1gFlDfsrl2v
	 Rdi1c1XTcYUStq8xYoew8RKzE5LSfM0GdkBvXrFx6E34h4wWBprbGOzj8XqKg++MBm
	 hdatW2/A/XZ9bPbXP39JRrqJlg1ZXHi02TKUQdEY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 075/592] io_uring/net: dont copy msg_name on a recvmsg retry
Date: Thu, 10 Dec 2026 14:32:26 +0100
Message-ID: <20261210134034.303904728@linuxfoundation.org>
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

Commit bbdf19889585f036692a0c77a1402a37cf07c417 upstream.

IORING_OP_RECVMSG with MSG_WAITALL can write past the end of the user's
msg_name buffer, if a partial receive is retried and the source address
is longer than the buffer.

msg_namelen is an in/out field: move_addr_to_user() reads the size of
the buffer from it, and then stores the untruncated length of the
address there. So the size is valid for one call to ____sys_recvmsg()
only. But io_recvmsg() passes the same umsg and uaddr again when it
retries a partial receive, and nothing restores msg_namelen in between:

    msg_namelen = 16, AF_UNIX source address of 110 bytes

                 size read    bytes copied    msg_namelen stored
    receive 1    16           16              110
    receive 2    110          110             110

If the copy in the retry faults, the result of the request lacks the
data that the retry took off the socket. A retry that hits EOF has no
address, so it stores a msg_namelen of 0 while the buffer holds the
address. And an address that is longer than the one before it is
truncated to the length of the one before.

The fix used here is to copy the address out with the first part of the
data only, and to leave msg_name and msg_namelen alone in the retries.

The address is now that of the first part of the data and no longer that
of the last part. The two differ only if the source address changes
within one request: on an unconnected SOCK_SEQPACKET socket that
receives from several peers, or if an AF_UNIX peer binds between two
parts. A program that passes a msg_namelen smaller than its buffer got
the whole address from the second receive on, and now gets the truncated
address, as from recvmsg(2).

The retries also no longer reach audit_sockaddr(), so with an audit rule
for IORING_OP_RECVMSG the event of the retry that completes the request
can lack its SOCKADDR record. The event that keeps the record is that of
the first partial receive, which audit logs as failed with -EAGAIN.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 53773b0d52760..cc92e892fb53f 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1108,6 +1108,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret > 0 && io_net_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.53.0



