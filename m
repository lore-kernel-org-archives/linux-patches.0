Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910207;
	b=lmOKV8JQd8pBgVny9laXiZlDIwr6HBs2BrTqZsVBr8VnVQkdbRyMQVjWneeYm6JgPlJK
	 Mk+0pjRCWjeduPPn7uL6npwd38r3AhFxv+lE9p6+KTeaw2R3Q6PnBgEvPSe3Nr9fEmzFC
	 +GysZOyzYXLCQ1uv5keI9akT5Idpke9/E5gBTOM7yRLYrqe3OTHQtQwb7zvjWt2BHOY/g
	 FOM6yYQKHWQvdSUTs7a6f8f+dq2NsYr7L0eJnLdmohIFqFfo6nlFMteU0jgoU389805V3
	 NhUcpHWSwCBFqAUlRqxoHwUdHWfc4IHCsj7QrG9ng3e0L7dCV2J2QCq0e4PiEBHnxYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=01qFsJBaADh0kje1SYQUvU4rIhSI6a3QJ0fNkkrEPV4=;
	b=uKawuzk8b5DkYivA8I/68TbuUYg2S43lEXdv2muE59mVl30/jDAZxTwCTmHigm4LBaTA
	 mvJxELJqvtiqFc3ZP5H9jqdjDUJkb9J+XlozATFJhZbdOczdoPZl4AOQBWi0NWRhm8aUC
	 gf0Hqe/P9LMdOd5ZvNBV3HtI55/9TLyo3T+H2xDvVI030cvxXIeUXRSYNqNzKc0SnTi8b
	 uOZeiaTOGA70gs9a6VHiVVaT1XJ9fIB+N18U1HgFGLAfoV6DCZwaNowgYtzcUORx14eHH
	 UidiEXaGBiL+s0eFJQHDKtQkCq/YG7gZmmsuRZiYoZvxMWxhccgfBGLB5mwP5pXaJ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aM1j8eN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098B0606A33A;
	Thu, 10 Dec 2026 13:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aM1j8eN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FBCC1F00A07;
	Thu, 10 Dec 2026 13:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910206;
	bh=01qFsJBaADh0kje1SYQUvU4rIhSI6a3QJ0fNkkrEPV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aM1j8eN0ntzujapjOAVqZqFRBGQQKl+NQzwfkD+vts3vHM6Nvy/JFTbfenF12NU2o
	 7LyvxgYHhJ3gjjleKsVumKUdZuW9yW+kFY5fCsGzuZDwHmW1rXhNHAc0E3r5kx4LYU
	 1mjRSDUa4ydwFYT+NwoCO0j2Uyp8sX2q11Mav4nc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 030/509] io_uring/cancel: always walk links under timeout_lock
Date: Thu, 10 Dec 2026 14:32:57 +0100
Message-ID: <20261210134024.071869566@linuxfoundation.org>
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

Commit a6b53de207d3472f209e71fd4990be3dd3133d1f upstream.

The exit of a single thread that races with the close of its
IORING_SETUP_DEFER_TASKRUN ring can cause a use-after-free of a linked
timeout, if io-wq is the first to issue the request that the timeout is
linked to.

When io-wq calls io_match_task_safe(), ->timeout_lock alone protects the
walk of the link chain against the removal of a linked timeout. The
function takes the lock only if the head has REQ_F_LINK_TIMEOUT. But the
first issue sets that flag. If that happens in an io-wq worker,
cancellation can find the request as the current work of the worker
before the flag is set:

    io_match_task_safe()          io-wq worker, timer, task_work
    ====================          ==============================
    REQ_F_LINK_TIMEOUT is clear
    io_match_linked()
      req = head->link
                                  __io_issue_sqe()
                                    __io_prep_linked_timeout()
                                    io_queue_linked_timeout()
                                  io_link_timeout_fn()
                                  io_req_task_link_timeout()
                                  __io_req_caches_free()
      req = req->link

The fix used here is to take ->timeout_lock for every walk, whatever the
flags of the head say.

Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 io_uring/cancel.c |   18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -438,6 +438,7 @@ static bool io_match_linked(struct io_ki
 bool io_match_task_safe(struct io_kiocb *head, struct io_uring_task *tctx,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (tctx && head->tctx != tctx)
@@ -445,16 +446,13 @@ bool io_match_task_safe(struct io_kiocb
 	if (cancel_all)
 		return true;
 
-	if (head->flags & REQ_F_LINK_TIMEOUT) {
-		struct io_ring_ctx *ctx = head->ctx;
-
-		/* protect against races with linked timeouts */
-		raw_spin_lock_irq(&ctx->timeout_lock);
-		matched = io_match_linked(head);
-		raw_spin_unlock_irq(&ctx->timeout_lock);
-	} else {
-		matched = io_match_linked(head);
-	}
+	/*
+	 * Protect against races with linked timeouts. REQ_F_LINK_TIMEOUT can't
+	 * tell if there is one: an io-wq worker may set it during the walk.
+	 */
+	raw_spin_lock_irq(&ctx->timeout_lock);
+	matched = io_match_linked(head);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 	return matched;
 }
 


