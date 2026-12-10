Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916172;
	b=uSC5eYYGaXGJEApKcQsrMQuWkseSbsQWZEs5FR9FOIiyw47oXnotgwwGQ7pHmK46SoJo
	 ignfcNWQZ73F9qI1orTuSdUNDP/OjVoKSJXhjIJfIUQzI7BzDJD54OeQ40+RnotNISHLH
	 zWMeD90xrgKyeRSLZC9bXoWi0dDnGS/7FOwzpghKEqkRGxyGfq97mnAM5E6nwiRUw6CFX
	 wTf+gEFrSmkKuiQJSc5Eb5NwWRN1LANn6mav9DPX7hMAs/Gkasf7fe+uXBmiBOnvDil+N
	 U/nrH8X9FaFkNqwd/4Gm771+bGY12GstG8C/PNHQdh/Ih4deEyiYRUAghI3gKTm4PSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QY2PyxJ2q/t33/DB0qhWL4N1L1HK3T2obsYNxwpqAj8=;
	b=Fxkhx+du6jB9za4nng6tdvQPmbDTvKMHd9VbwSQ0hiPorxE+giYjjZtTPNf3i0dNkO3x
	 3gsBBlmJdjfyARmrwmJOe2eyxRgdoYEH5KMHYGV/moovO96KQ9yRNraiqS8G7D8KWwVd1
	 fYP4KQOJx2saoLEEx2ILzKdb7yppnNgr+N5yih+zKomuJZN4casuiS9IVngOEcALv9mxh
	 eGg3JLtE7QI35jXsn6JUcKOFMb8dU9YmKONNiGHvy1CfxicZu3/ktC8RasOMF4n7AIIWy
	 U8xMdWQg4WlcFYdXaslI4CUE7lj9OpyIOdyGnHC02WxdsqXcrQbt79z4+EOflVJ7A9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKHdNE1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76AE3606A33C;
	Thu, 10 Dec 2026 15:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKHdNE1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA77D1F00A07;
	Thu, 10 Dec 2026 15:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916172;
	bh=QY2PyxJ2q/t33/DB0qhWL4N1L1HK3T2obsYNxwpqAj8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKHdNE1WKO74Z4dL97dS77CbSnBlpF7jysY+Cp/XJ/PWVZ8rI5/mPrZ8dUk92EVAM
	 vmmm0kpEIRg2+JVazHZq5fVxOxX5yuC6JDUmYspcBOSF78b1HZ8gv8knGVQ+UV3kg4
	 9dcWrJFMH4Cuua1c3fs6C64SOyNU4DoI7oyT6bfk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianan Huang <jnhuang95@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 268/502] blk-mq: reset queue state on scheduler teardown
Date: Thu, 10 Dec 2026 14:36:56 +0100
Message-ID: <20261210134030.301792984@linuxfoundation.org>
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

From: Jianan Huang <jnhuang95@gmail.com>

[ Upstream commit 3a9892bca4dd0182db61702e131cad569b1d71e6 ]

We observed I/O timeouts with requests stalled in per-CPU software
queues.

The affected queue had no elevator, but QUEUE_FLAG_SQ_SCHED remained
set. A failed elevator switch can leave this state when falling back to
none without clearing the flag. With empty hctx dispatch lists, a
queue-wide restart on CPU4 would skip requests pending in ctx5/ctx7:

CPU4: blk_mq_run_hw_queues(q)
  sq_hctx = hctx4
  hctx4: no pending requests   -> selected
  hctx5: 9 reads in ctx5       -> skipped
  hctx7: 3 writes in ctx7      -> skipped

The pending requests may remain undispatched until another event runs
their hardware queues.

Clear the flag and restore nr_requests and async_depth to the driver
queue depth in the common scheduler teardown path, covering both
scheduler exit and failed initialization.

Fixes: 4d337cebcb1c ("blk-mq: avoid to touch q->elevator without any protection")
Assisted-by: LLM
Signed-off-by: Jianan Huang <jnhuang95@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Link: https://patch.msgid.link/20261023092611.116795-1-jnhuang95@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Added an explicit reset to the nominal driver depth on shared scheduler tag allocation failure because initialization changes nr_requests before allocation. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-mq-sched.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index 67c95f31b15bb..98bfae980b309 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -402,7 +402,7 @@ static void blk_mq_exit_sched_shared_tags(struct request_queue *queue)
 	queue->sched_shared_tags = NULL;
 }
 
-/* called in queue's release handler, tagset has gone away */
+/* Clear scheduler tags and reset queue state. */
 static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int flags)
 {
 	struct blk_mq_hw_ctx *hctx;
@@ -418,6 +418,9 @@ static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int fla
 
 	if (blk_mq_is_shared_tags(flags))
 		blk_mq_exit_sched_shared_tags(q);
+
+	blk_queue_flag_clear(QUEUE_FLAG_SQ_SCHED, q);
+	q->nr_requests = q->tag_set->queue_depth;
 }
 
 static int blk_mq_init_sched_shared_tags(struct request_queue *queue)
@@ -458,8 +461,10 @@ int blk_mq_init_sched(struct request_queue *q, struct elevator_type *e)
 
 	if (blk_mq_is_shared_tags(flags)) {
 		ret = blk_mq_init_sched_shared_tags(q);
-		if (ret)
+		if (ret) {
+			q->nr_requests = q->tag_set->queue_depth;
 			return ret;
+		}
 	}
 
 	queue_for_each_hw_ctx(q, hctx, i) {
-- 
2.53.0



