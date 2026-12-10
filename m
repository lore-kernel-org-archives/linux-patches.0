Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915539;
	b=eDK7QPW3XSORhhptqFhrazDr8Dhe5RKTLxyqS4Cmqeak+bl49C/3i7PWRmrroK391jos
	 62ePDjChgZdMZTLMT8SUpOW8TsyMeoQq5N056W9ERmZVcYDJjpyDBBd36EgeVWTOE7nzS
	 yVZjrdBCbE7+Yy5aNTr+cVkwN233qCb1SMYENGYMtZu2uqH0ZI2wtIIVxMhQzpoa87KI+
	 RRBtU96Mahl6vvH9BLsqUcjT16h1rUtxypb+y9PXgcNSClH8QSv+WUR9KE0f8zcMGaudR
	 s+d+wyA1usn4362CLCr1Meu4xsYtr5ZzS738doXeUP946uKijECLQWE/eBGtNjlEszA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915539;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mqwojs+LlLeqRzM4EECi5fBeH0j+akltlmlozbC2i34=;
	b=V7qnM1d8eF9jhTeivV+uJXdAFNBp9tNVgeCVy22mj+EwFAhQgACeKwbPW6OkIsVWEqOm
	 qOWY17PaUvDxKoYU7b59EBtYv1nj55F1Xlp4OtDhXdCgayjATgXhjLxbJf4jYenDpDm9w
	 BxfY+re+0bB2c3K7EHtoKrm3WQ8UWYo9EQbngB/XoFAMbYLXk/xif0NiVNmjL/c9wrSFY
	 MIz3SEELulmuNiv7b/qszwqLCTWBqzUKUjGDSsXiOUz65lIeIlBFt+M09LbKdZXDAmxEk
	 7NxgHe4qKB22ISQbuzrITHrkkmtrIhAACfZ2MberSlQu9eEs/z3Aue8Z2IgRstzmr1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lo4croFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D60606A31A;
	Thu, 10 Dec 2026 15:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lo4croFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E0F1F0092B;
	Thu, 10 Dec 2026 15:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915539;
	bh=mqwojs+LlLeqRzM4EECi5fBeH0j+akltlmlozbC2i34=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lo4croFR09eJIOspiNPTxxNoJjKhRhRO4Ue8hSer4GZ9+N1TZ3tbPOQyTzdmEF9Lu
	 B5PQYfNK3Q7MH48wGP79wLy1AWDmEhTqacdZ1A+AaqQps/j9cVc4b0iSRKo+ycKUKd
	 AAs1RTNwwNAz9VOSKIvUAUZj8aQw9AjqsAoBL7jg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 070/502] io_uring/net: dont copy msg_name on a recvmsg retry
Date: Thu, 10 Dec 2026 14:33:38 +0100
Message-ID: <20261210134025.031743940@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 67a9cf004e134..3705b50673eb6 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -899,6 +899,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		}
 		if (ret > 0 && io_net_retry(sock, flags)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			io_net_kbuf_recyle(req);
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.53.0



