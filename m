Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916946;
	b=2INiTKWorT60o3LLd9Ec+vd3CUpKyZVOlV4YXJGTzMDwqIHYKDZqr7wx7FUFg6Ade8rn
	 h7kWVlR9YqAqu3ltmRYSfd+ElYAbOn1VrBq26P0A18o7MYSc2deyILeR2t3+O1D5uNh2P
	 tAmOWOHSy8iMwbIn23NU67n6vy8yTuUVmZOCmI7Vfnr3gLksof+VRN72dtgBYCU+RLqvu
	 tvzjyORrxjRtTxlVQcrTzpnItDSXZ/tF7Lfc+4mHPaeafIy6XfWiD1XmCqwcQ4Csx2Yow
	 7am66/UJYSdI0OSruPxYrCpcaYtj2FbAup6ZGTMpQHXugBlRLGziCpGWtEuzY0RbFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=69wHRXnQ/ksjoagkDmjZwQe2RbYMf5RmhpbRBpIfh1M=;
	b=T4Fm+/uk2i3fNSpbFQdIaWSePw7QJyHtRBY0KWQGi/rpOXv90KzFXCwa9KEGkZ01dSp4
	 6UhSUjHm7WJacgMxzl+lGJRFMipm1HSRMQ8E7F3jJYkBOL7IzvB+RCEcSecx3PW+Rgm8C
	 HBCr9cfV3ICOJm/iz39kIy7P21BTv6KSmzC6HzniC2/yMKsBXrImy+o2nF4xJOhgb7Xh9
	 8SAkCLF8P/0pFb6yagi056xpXW4Armjsg9sjXS/3JsP2VUNGDBb2u3UTR6pu5Tzj4s6Gu
	 LF/tfkm/qZBAQtT3loNxdi+b9a1ni0A8C/UnE8KbEbevMQloq8b6FS5dHpTFfHyp10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCjqeppW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22ED0606A31A;
	Thu, 10 Dec 2026 15:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCjqeppW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774911F0092B;
	Thu, 10 Dec 2026 15:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916946;
	bh=69wHRXnQ/ksjoagkDmjZwQe2RbYMf5RmhpbRBpIfh1M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yCjqeppWVffodgBGQrniDJHTl9otvF03do3i7hZ9M0J51WO09F2Uyi8ZPo4cSCRy/
	 XWr2YszXaMeJLLuMHvVVgGQq4vxaTdN7MFahtrgN4R/5knckg5xVVVSgyZp9BhdC09
	 ulRBDyoGm1GW7V4MvvLE+HPlvmMoX4as6VYY2r3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 054/443] io_uring/net: dont copy msg_name on a recvmsg retry
Date: Thu, 10 Dec 2026 14:34:17 +0100
Message-ID: <20261210134021.329026669@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 669cd54cccf01..78ae996840c2e 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -849,6 +849,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		}
 		if (ret > 0 && io_net_retry(sock, flags)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			req->flags |= REQ_F_PARTIAL_IO;
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.53.0



