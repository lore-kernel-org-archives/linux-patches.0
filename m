Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911672;
	b=UdHt6h0iCD1ZmNrNZ6g9DvCDysrHUKJJdxfRnf7fn58FiqQ1eBWNrgFpvEvIc0IaWzeK
	 4Ffn9GgBs4asB1l9HyH/7FtMClsCg3cTwpwt/eidSZyG+7rykvJRk+m8M8bc5GPWKrJ7B
	 dIE+4vxyvnkv/SiubYY0eXtp0rhoREu9LPW9h6OKVtOTEE8hAMpBCjvVcOH1rq5yqyBDG
	 gIbTeQblyOUluZBf3lNEnNH+2H8xvGEPT+U4EGUelJX/C0ydagS/g6XTiH1ejtIVvhjZz
	 FDIN3/BajEkRhWm4UVq2JO/n9LmUMqOZd06b6DsrSx+UqLnhMCRwQ4eoK73FkvU3bnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DD682r1Um+c9YzKpA0INcfYHWCLRSIZr2wq4cdCKYUM=;
	b=Xl3lUtYimLQxXk5efrZjMt6FDYs1g0/E+KNM1V3+BrhQ867ScUKTXTFUWFBQp+vEKY8E
	 TZaZZiTOFlSzbPZen7Y+ZakxLuLB2qMk25jBLoXmidXxClvxzU4vKtzWWfFBwmNet4Ld6
	 yhW+4PLKhtMR4Jhi0tt5GdEx6rimq05q6fJ1vwdo0KXFQ5VbfIpMYnNUo3VnZh6KUJ5H/
	 kmxliL5EyUnkHOnF1tAZw/4lGdoZKUPq8j044WvgjiPMRBQtD/MPb8CTIlVtyJIcMG2Te
	 MpiRCcewNuqBrbSYiBDQDm2GuDWaeikoLgnyGOq675sPbxX0gaPT9FNwJQwlUWTIusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H45WGhWY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2224F606A327;
	Thu, 10 Dec 2026 14:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H45WGhWY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F1F1F0092B;
	Thu, 10 Dec 2026 14:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911672;
	bh=DD682r1Um+c9YzKpA0INcfYHWCLRSIZr2wq4cdCKYUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H45WGhWYA/sxlRqGLX+HkLcSq3TlRboBOKTrWwVjG+oB9jpz8AfVI8fKF57VnS5rm
	 gsB4NfspYAJaxWJwaq8u3fETajUQvpIyCVEHuTtAQ/rUzkHszt5n8Edu0wtKUL76ej
	 wePpnEB6IQyk3/cqFjvu8WqNb/Z8niUbgGwHcbrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 042/588] io_uring/cancel: always walk links under timeout_lock
Date: Thu, 10 Dec 2026 14:31:54 +0100
Message-ID: <20261210134033.108743954@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/cancel.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index 92bee62c09ad6..b4d31de286fe6 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -432,6 +432,7 @@ static bool io_match_linked(struct io_kiocb *head)
 bool io_match_task_safe(struct io_kiocb *head, struct io_uring_task *tctx,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (tctx && head->tctx != tctx)
@@ -439,16 +440,13 @@ bool io_match_task_safe(struct io_kiocb *head, struct io_uring_task *tctx,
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
 
-- 
2.53.0



