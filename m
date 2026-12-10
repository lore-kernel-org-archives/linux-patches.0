Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913921;
	b=lykRqLiNtDlIMssmCfwSEwIyNal4LGObHMPbFYiu3wJCZkcXQMKEnZ4KYApULn608JU2
	 q7NF43bBChl7FBi/wt4bv7+HCyA9i7i6En+gRMbuR1anc052Q9JENBGTGk3EtItB22Rpl
	 0f3MAVWmm3t4DbAdzEE+uzRvRr0zqM88lVkQFUKJOM9CGfr52e1LmlwrpjuaXtmYiBPrO
	 1yUrwUii7lmcq5jNA93hTCBgy8mTWnX+RBDoLoBhfBUJXICMDMizrxYfF8bO3QXuzU/jL
	 ZdReXKiY5CgUZBe3Uxezc4u1M8+aj1xBer82PTWuDqBQXl74fZLOS9ls/U79VAVrtuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hbLm9b32Mhks3uEVBwsy5Tn6cjNVIwDZUGezRyYxx8s=;
	b=j49DD/0xQj0HLJp8Mq4VKM7uJ3Qo3i2OU42R6f4g+1I3hBZenYAh9wLN9b95QOpeVjtQ
	 PzNIgojgMcmv3OdPWi+FaQsVBeeQ3cEZM3bzIg+FxIUDaliMa4YqyDbydfdkEXKlp34f9
	 rgmj7TTctT0DU78SlwvKdGX3RSI5Lt8LQ0nrNyPZYLGFOiuNnbjZoCptNh+FDzw2anW/f
	 YZgzoIVfid2FEVGMFXDza7JUhMPea8eW4MRo22f3EC59NGru0uRMalB8d6qtvx/QB7lth
	 Kv5ZzQ0tTtjEia2pH7VOVgrc1/Z+mRZBHXEbNu/dni81b/XxvbSl6RGDGGjd3YIVrvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jk6TaAh/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16E3606A31D;
	Thu, 10 Dec 2026 14:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jk6TaAh/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51ED71F0092B;
	Thu, 10 Dec 2026 14:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913920;
	bh=hbLm9b32Mhks3uEVBwsy5Tn6cjNVIwDZUGezRyYxx8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jk6TaAh/BQpVaM4m9TAWuu63RYjSvcrHyHSGCrGpIH2F3+wp+eEVmeZvMY+Egp3Xa
	 lpfwUQCtXTUth/F3iMNW5OO6TbI818CRgYpOjm8ecQ51KjUgqOol8lMchGwPUIUbeJ
	 REtbLq/4uZNI0ki570/Bshdi0Uuwy9oCBApgBCdQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 083/592] io_uring/cancel: always walk links under timeout_lock
Date: Thu, 10 Dec 2026 14:32:34 +0100
Message-ID: <20261210134034.509805602@linuxfoundation.org>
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
[axboe: 6.12 has io_match_task_safe() in io_uring.c]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 20cb8162e13a5..98cba56724759 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -204,6 +204,7 @@ static bool io_match_linked(struct io_kiocb *head)
 bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (task && head->task != task)
@@ -211,16 +212,13 @@ bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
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



