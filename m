Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911655;
	b=bu8143ZnfcRXknVE+V6gHEwc7BhnC/SkXVWqwYwlkN1veKSKyiP8am4F1mxMWtBkbx5H
	 fjgD/3PVMauAnOQ0NPn+PA7iVz7OZ2G9aEyBPnQADCsCfmNIwaOaWZoLVtDRdc53XDikq
	 wY9yqgvtX0OMeUYjsxZMJ1VRN55dGZrsZ6B2fp2sUcnXn6aReK+BoM1qrhOM/tbA3/9GQ
	 tzyoq+H3BteJLML207zcPnIIdtZKgD/yvBFBwsO0OFvAeec1BSWtvG/IWTlyA+8dKaDqy
	 cWJf7FF6/Ptce+snvuVEZB2IWWKdlXHPcWlPy3ouJeOGeKbjs7evA3Pkhw1tI28Na2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KZvjX0zhWnZ4u+39UCgWiPEu8h8YT9iLzyR0ehb8DN0=;
	b=eRM9CyWxh7eVm7PiOV2ZjhSLQ9juBCZP/M0yhjSs9kGT0ehndbQaKGGUgfUDnbfiQvJR
	 QHh/hqvoZrKPWn+b6Gt0w3p9DTcNgyYeRva2H8SonecVT89gTpBo5I/QaWL2Is8JYQi1X
	 JFB6fqahsbUxGQb5grYIWnzdnQFwwTjh9Bx5zesErXvbE2VpuNuzs+4irK99evn/e5kur
	 RvRAYpes4JFR8rrzRSO+kjxIhahP6SnqHa45tZ4GlRHIyLy7YoDGyXHkIx+N+GbeQlnXN
	 2f2EBLSPXdiyfxtEIU5WeGFNUrfWtt4xIamx8z++ODhbJAECGBaCbJzGuxBlRhicf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvBblQts;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9661B606A325;
	Thu, 10 Dec 2026 14:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cvBblQts
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D0381F00936;
	Thu, 10 Dec 2026 14:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911655;
	bh=KZvjX0zhWnZ4u+39UCgWiPEu8h8YT9iLzyR0ehb8DN0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cvBblQtsF9F/smA68p7gNf8FY9dWY+gGN6BjPEpIp84z9F6x4hrScDlSO/fdkYOFx
	 K+JYqQUqe0/qDBURkF6Md2jYaXAR7GrksZaRaAEUxBKxys6eurlNXQ/g+aCLOucmN0
	 z5QAZOzaSPxHBHs1yfhduODGaboShNLF+HNqFDEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 036/588] io_uring/net: dont copy msg_name on a recvmsg retry
Date: Thu, 10 Dec 2026 14:31:48 +0100
Message-ID: <20261210134032.943087393@linuxfoundation.org>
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
index f9ec1e709ef82..fa70b07b73f8d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1114,6 +1114,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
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



