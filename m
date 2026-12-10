Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914644;
	b=GvCK7U9/aDaF6xtxi/w6e+xCUkzpSB48ZDjx7KIgtweEIU7aAoLp3E1c6Irfd1GUto9+
	 1slpm3S0N3f8EyKwlQiu5iL6jAH2F49nlbK4YK/15thTe6BvjmyDyzDIAy/wkDtUCnZpz
	 NVPGEGmHVNBrKmXy31LB6FbVUWJyLwZjCAr5s79zoz10U6TDKDqAWU4oscdBAh5M7esX2
	 nlbN7T0g7tqWUTPBe8rQikIhtHkOEpFIri81He870xmIlWJWBze3zkI4GUr4p66m2xSXU
	 6f3HvGsLbie5H6kkRZH3384UJhzolem2tWH+pGH50r2o4a+1nijQ3OE7rkYQXl+a17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WDyOvScXeKynjIRDIPNUtFp9Sr2i8e7c5/JUIUIeM4Q=;
	b=TeG4i9GRqvdetmj8R+68ickkB4JSW4aGyNFGW8oggcC+lqkILZpfZtkH7KgcrfxhEP2N
	 UwoNYg6Zw8LbI1RKngUpHdGfRnbxdjG2Af7Vik0TCCFSl92t8dX4BaSnlPHFq8h15EJVP
	 UwYvjQDxITCJXIhDaMx0mYgmVxGpIojyMI6hOX5MOSuwUSID04Ub1ccL4Gf1uRYEjze4/
	 c/v3XPOb+ZV7l45bllqbZl17MtX40fgJLlCgrzldRsdsFTCOiLjm1oNfzja1h1dsDd1BB
	 ya8kTMvfZTb/lqyJalpufLlNoz4z9Zz3XN3VWoejLxRsfYwpJ+nn7dNdK5kXrpfq2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qseMKLI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09546606A31A;
	Thu, 10 Dec 2026 14:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2qseMKLI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559FB1F0092B;
	Thu, 10 Dec 2026 14:57:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914643;
	bh=WDyOvScXeKynjIRDIPNUtFp9Sr2i8e7c5/JUIUIeM4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2qseMKLIplCfTVa8H1hNbXaFz5JzkuTfamDdQL1yiIw8+3PZO9cWuyoKwo5ItMotC
	 cUKfFG3LuaRdsYr14CpGoYXnW4WIox+a9dX8YpO79bMAYALbvlZJ5UJvi5et/qpAO/
	 BF7R6JRNO9hT9tiR1sK0wEsVP732ovy9B42xAaH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianan Huang <jnhuang95@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 340/592] blk-mq: reset queue state on scheduler teardown
Date: Thu, 10 Dec 2026 14:36:51 +0100
Message-ID: <20261210134041.018102246@linuxfoundation.org>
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
[ sashal: Dropped the q->async_depth reset because that field doesn't exist here, and adjusted the context to the existing blk_mq_exit_sched_shared_tags() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-mq-sched.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index 451a2c1f1f321..900fae5376f28 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -400,7 +400,7 @@ static void blk_mq_exit_sched_shared_tags(struct request_queue *queue)
 	queue->sched_shared_tags = NULL;
 }
 
-/* called in queue's release handler, tagset has gone away */
+/* Clear scheduler tags and reset queue state. */
 static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int flags)
 {
 	struct blk_mq_hw_ctx *hctx;
@@ -416,6 +416,9 @@ static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int fla
 
 	if (blk_mq_is_shared_tags(flags))
 		blk_mq_exit_sched_shared_tags(q);
+
+	blk_queue_flag_clear(QUEUE_FLAG_SQ_SCHED, q);
+	q->nr_requests = q->tag_set->queue_depth;
 }
 
 static int blk_mq_init_sched_shared_tags(struct request_queue *queue)
-- 
2.53.0



