Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910338;
	b=NlXmaAczV58K0puzjVq9gie3Wcq1B3LLidMVAc+l1WwpT+2BYCdEWp4tSYhenY40p8UN
	 2EWjV2oVPPTH9Lh/LCJyvYS5dx3SteK6Re3y1jp7t6Xju9QpWNARlR+gXdi9RQ4WOPmiT
	 DUJhfNGjm5+uRmqsBXdK/tmfairJuUT/p0wyfNxiZkIQ7vafL2ek4C7HKNxPn7BKibpag
	 lAgg+S7GrrLKsrXuEy05ARPFDXrcmmEJi6rEKfkjnIQoHoBpKC1rBYVxafrhKSMdjR14I
	 pRl2fJGocj54bXT7gWbhoCaaB3cuWQyXcQAWMObAfkN4vZynrH1sYpUjwc2TFrNcf1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vy6Pktm4jGGdR2vNCRGw8KofPp1WwTM01c+GgaG7oek=;
	b=k6t/IoEBfCysZ+di0PlzVw7KWHkt7sxjBtvR1fRu/c4sYJHrtKhUVLD9C5XtdemUOQ4a
	 JsjFwUA0kLp9ULGAUnrYphcbgBY7zof8qNfNZjmj6yQGjdXLz3Qeea7KXGfM4almnKyC7
	 PXecOwaaaLL3FNSSfIWNfIBl5cYiXp+Q+0ppivmKu9HrjggzWQ9DW7TwDsrXY419vWWX6
	 tm6rmxI7DhLmiPruaTJQj+t41LpsAkkQ2AWuZ2FKZjbxczb9j/9+OXzGdTpE4VL4PyE43
	 86DPE2pQ3Xtg7b3/x63ip60BbEWC+bskl0axfRhdJl5YaH+TSpf6uDrzvMwlgRjjCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zPckNKlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F3B606A325;
	Thu, 10 Dec 2026 13:45:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zPckNKlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01D001F0092B;
	Thu, 10 Dec 2026 13:45:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910338;
	bh=Vy6Pktm4jGGdR2vNCRGw8KofPp1WwTM01c+GgaG7oek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zPckNKlgYunIwYC1iiMROd01BAqdqrhgeC1dSsUG2Tl1xHpYroRwyJeLnV/bXItYz
	 vEwj9+cbEfsNMsSOEK5xb/L9nax4itviFWOekDs1WBwrs34KWpkV0a2GlD8q11obIY
	 zNpU3luqUVL0N/aeutkHuw6jCHLEvFP+oDYuHgUk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shawn Shao <shawnq1@163.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 038/509] io_uring: enforce task restrictions on blind MSG_RING
Date: Thu, 10 Dec 2026 14:33:05 +0100
Message-ID: <20261210134024.285357591@linuxfoundation.org>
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

From: Shawn Shao <shawnq1@163.com>

Commit fc66b07da5f49aed1740b2007bf69e8774e17a1b upstream.

IORING_REGISTER_SEND_MSG_RING executes an embedded MSG_RING SQE
without going through normal submission. This bypasses per-task SQE
opcode restrictions and BPF filters.

Apply the same checks to the embedded request before sending the message.

Fixes: ed82f35b926b ("io_uring: allow registration of per-task restrictions")
Link: https://gist.github.com/shaos26/5175f691637a55377f1ce5c1e4b57dba
Signed-off-by: Shawn Shao <shawnq1@163.com>
Link: https://patch.msgid.link/20261205040843.2911303-1-shawnq1@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/io_uring.c |   28 ++--------------------------
 io_uring/io_uring.h |   21 +++++++++++++++++++++
 io_uring/register.c |   21 +++++++++++++++++++++
 3 files changed, 44 insertions(+), 26 deletions(-)

--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1777,31 +1777,6 @@ static void io_queue_sqe_fallback(struct
 	}
 }
 
-/*
- * Check SQE restrictions (opcode and flags).
- *
- * Returns 'true' if SQE is allowed, 'false' otherwise.
- */
-static inline bool io_check_restriction(struct io_ring_ctx *ctx,
-					struct io_kiocb *req,
-					unsigned int sqe_flags)
-{
-	if (!(ctx->int_flags & IO_RING_F_OP_RESTRICTED))
-		return true;
-	if (!test_bit(req->opcode, ctx->restrictions.sqe_op))
-		return false;
-
-	if ((sqe_flags & ctx->restrictions.sqe_flags_required) !=
-	    ctx->restrictions.sqe_flags_required)
-		return false;
-
-	if (sqe_flags & ~(ctx->restrictions.sqe_flags_allowed |
-			  ctx->restrictions.sqe_flags_required))
-		return false;
-
-	return true;
-}
-
 static void io_init_drain(struct io_ring_ctx *ctx)
 {
 	struct io_kiocb *head = ctx->submit_state.link.head;
@@ -1899,7 +1874,8 @@ static int io_init_req(struct io_ring_ct
 		}
 	}
 	if (unlikely(ctx->int_flags & (IO_RING_F_OP_RESTRICTED | IO_RING_F_DRAIN_ACTIVE | IO_RING_F_DRAIN_NEXT))) {
-		if (!io_check_restriction(ctx, req, sqe_flags))
+		if (!io_check_restriction(&ctx->restrictions, req->opcode,
+					  sqe_flags))
 			return io_init_fail_req(req, -EACCES);
 		/* knock it to the slow queue path, will be drained there */
 		if (ctx->int_flags & IO_RING_F_DRAIN_ACTIVE)
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -216,6 +216,27 @@ bool __io_alloc_req_refill(struct io_rin
 
 void io_activate_pollwq(struct io_ring_ctx *ctx);
 void io_restriction_clone(struct io_restriction *dst, struct io_restriction *src);
+
+/* Check SQE restrictions (opcode and flags). */
+static inline bool io_check_restriction(const struct io_restriction *restrictions,
+					u8 opcode, unsigned int sqe_flags)
+{
+	if (!restrictions->op_registered)
+		return true;
+	if (!test_bit(opcode, restrictions->sqe_op))
+		return false;
+
+	if ((sqe_flags & restrictions->sqe_flags_required) !=
+	    restrictions->sqe_flags_required)
+		return false;
+
+	if (sqe_flags & ~(restrictions->sqe_flags_allowed |
+			  restrictions->sqe_flags_required))
+		return false;
+
+	return true;
+}
+
 void io_poison_req(struct io_kiocb *req);
 
 static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -1036,7 +1036,10 @@ static int __io_uring_register(struct io
 
 static int io_uring_register_send_msg_ring(void __user *arg, unsigned int nr_args)
 {
+	struct io_restriction *restrictions = current->io_uring_restrict;
 	struct io_uring_sqe sqe;
+	struct io_kiocb req = {};
+	int ret;
 
 	if (!arg || nr_args != 1)
 		return -EINVAL;
@@ -1048,6 +1051,24 @@ static int io_uring_register_send_msg_ri
 	if (sqe.opcode != IORING_OP_MSG_RING)
 		return -EINVAL;
 
+	if (restrictions) {
+		/* Apply per-task SQE policy to the embedded operation. */
+		if (!io_check_restriction(restrictions, sqe.opcode, sqe.flags))
+			return -EACCES;
+
+		req.opcode = sqe.opcode;
+		req.flags = (__force io_req_flags_t)sqe.flags;
+		req.cqe.user_data = sqe.user_data;
+		if (restrictions->bpf_filters) {
+			struct io_bpf_filter __rcu **filters =
+				restrictions->bpf_filters->filters;
+
+			ret = io_uring_run_bpf_filters(filters, &req);
+			if (ret)
+				return ret;
+		}
+	}
+
 	return io_uring_sync_msg_ring(&sqe);
 }
 


