Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915558;
	b=jxY1n4iv4MPhOYJKTs97Qg5ssIPK75sV6/h8DBcnXS87eImpnpadHOYPysVglSBBICVZ
	 5Kir1x0Ba+5b+rbSs1LcdTg6shfll/HVa1DZM88j2OEzxQJelOKr0s4298SEM7pWYksj/
	 etaeqjCA/N/91vUgwk18PiSmFOu68a+EjZXlt39o1ezJWzeGz2he52LOJz2a5p3UCXOkP
	 YNKuhOePn+hnCyAyhJDO/WFw10NsSMrF3DQaK54OCepKNIL/i2hLI+ZYEyqzOR8BY8fd0
	 O6I493T8uynFe3X54b/kmfdJS63Y4LVVMzlTL1uDNW9DtdXxPoLdJr+FmibQKsMzGrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/YvzmJ4hI1GujrygKYLGP+PEDPKH0OV5KH2bHqJ/Ec=;
	b=RX1Inz0hYLZtXG52sIxGS/w8RyNrAucn6e1FVfFsjyPlexrsN4H2Cys5AxI+xY7VNtBp
	 S1tPCF9iM/zHzm+yk+Lwq91QPLKQVUVcSHJPKHPr8prgZqK199Lbuu0Cr2yq4ZlnprSmL
	 qjfWC8OzEpnKgzleeDCSCtTcEBT1x3He5dL0Ysyn4xYnBKUA1Ox+Hkv3bxor8MRiftkUa
	 ORnLks79MG6BnlEreMwrPhbKJEUmuC6egTpnqVmvVuYKquVlz78IuLkEMWLE9NQU+QFTB
	 VrEW8h+vLKV2BegAi1vanFBmJ6l9t2LXxGt4WvlZQBrBe4ryhDlkkPV3uvEUBaglDOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="I7eHil9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64A7606A31D;
	Thu, 10 Dec 2026 15:12:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7eHil9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B9E1F00936;
	Thu, 10 Dec 2026 15:12:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915558;
	bh=r/YvzmJ4hI1GujrygKYLGP+PEDPKH0OV5KH2bHqJ/Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7eHil9/LYMuu6FiALOrV0sW+yFFrJqf4oJ6xIS0QAI2iFHxAWS/5F1Qk0f8uiOJd
	 XwU96bEtaUocMSPWqHTzsYrQ6/YRngsr8ZEcgL3xWLrZPnQFptyz/EoXeG1uGsp271
	 KQCLaFlhV7bIemhm1odOm+n9mtsXvneU18Z2+tJg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 077/502] io_uring/cancel: always walk links under timeout_lock
Date: Thu, 10 Dec 2026 14:33:45 +0100
Message-ID: <20261210134025.227523710@linuxfoundation.org>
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
[axboe: 6.6 has io_match_task_safe() in io_uring.c]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 io_uring/io_uring.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 1dd7bfcfc80a8..7a05875d2b7da 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -210,6 +210,7 @@ static bool io_match_linked(struct io_kiocb *head)
 bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (task && head->task != task)
@@ -217,16 +218,13 @@ bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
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



