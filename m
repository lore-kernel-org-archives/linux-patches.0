Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917010;
	b=1IeelydJxzOVFjW17KMJudS2wHDvag1vvflDwdFUkSZPnNwy4ZW+4mVzjL53q6SveYAW
	 6p43SO6wpcE5KIg52XqTYvBcWLCEKV8NQErE2dM+cdYOv9LxzEEFfeCJAD1s9o9ZU6OqB
	 geWEEC0fGIXSjHYsaUiDAKvx+j6p42B54U8k3rC9Bsu9pYSnf6hNRMfFmpk+lxkhoW1qA
	 3976huPp7G2KuoZO+7mt4Y3Y2i8Ad6veajGr6USbu62o3ucNyBlaixzE0P6gE0Y8KG1Sp
	 GINNw+NaNdzn7DdapcnufpH2sfSIpsVejK8Q+cu+UjjeKhuulPGPSwtxhdhdpsqJ4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wc1RxSsqOs1s6QoF3rX9mMChE8ZIc92sT1r84W6JiUM=;
	b=ot4aC4S+yLRwHyqKixnqjhcUJr6nEQvBzyht9iJvL4Vj6/vBIFGz7tOn3xyvZ55fivXY
	 kriZHOBeY6BeuBTCtMThXeN+Ulti+/vX2Vn1ol4s8QbEynstNW7LJO1EEVWjE1wchGPBw
	 vOAYCtinaURQJtvPNZpTnqxlbHytjjzZOEtafK8kgEN6OhkaoZlxuecxT4yo4rDTrpwPD
	 Q+xL0GVggNL/hWU9N9lP3bC5EO9oKTFoCGbiqO8aiOHNTTqJmxF6B9BtjjxSQqFqVS94+
	 djBPt/ItiBXpH77V99kX5283PS18Hxr/pxq3mLVs+j6IJ44FMW83oVtTZGly9bt3dvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I8ogISli;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79EF4606A31A;
	Thu, 10 Dec 2026 15:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I8ogISli
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF90A1F0092B;
	Thu, 10 Dec 2026 15:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917010;
	bh=wc1RxSsqOs1s6QoF3rX9mMChE8ZIc92sT1r84W6JiUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I8ogISlilA9Hl5sSu1MAD1tUSDaG4WgAh7ZmU2qLcNmg4BF4QqbvYNVUO5t6EQFHJ
	 L9a0iuMzw05NNHXynpTEeKOzETO5mIaviQvzxblg9kXH6CYQBXPZX+PSsSDlCnETMd
	 wIsZTidVFGx86RV+uu33OV2WrSG2/q+JXsFzLSfc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 061/443] io_uring/cancel: always walk links under timeout_lock
Date: Thu, 10 Dec 2026 14:34:24 +0100
Message-ID: <20261210134021.525090122@linuxfoundation.org>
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
[axboe: 6.1 has io_match_task_safe() in io_uring.c]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3ccc108cf8355..3464997b90a81 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -187,6 +187,7 @@ static bool io_match_linked(struct io_kiocb *head)
 bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (task && head->task != task)
@@ -194,16 +195,13 @@ bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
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



