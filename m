Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917433;
	b=Y9DNHtLt79MjFI7RpKYtqKN0v4ZtvhBiaEpSNi9nfQav1RMZbiy38SG+YuUcv3Bu30co
	 17YJ7VFEcHsjXx56y4DATGr9XnCG4XC9E9hmCIpHBGervZR4yMLZ8gWjCiflyRoA+PltD
	 BFUxByha+6D8NP+j0aLgGZy2P4R1y2BFWcz3T3zT67Tkzqk8DQppkArx6jrgToHiVbfrw
	 TLw+pa0ynn2c1fsHlS43aFeyn4McSTrS9QlC8xruwF0Myk+3xefM+CepaFH7iFvRinO7t
	 iUgivX11TbuIvoSFOUPCiTBBlFWjvjuAEAtWcchjrFOj6lvgB6dFpycPQuMjDDGYw/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GqAa5XMbvWqXaWC2uF1suuI2ioHMrUq8Qw2jAZFVClA=;
	b=PsYVCDhdHuEuf8MAA/hGodmoI5nDJKONj+fNwjFByQurnd4yuSknvrJJ/7rrytZhRxJI
	 G9XbZPHXUe8EnbChX2byPdLMKfLm/c/y3Z1OzAedMsYYe9z+Bvug7z8q4M7X4+ddwFS2o
	 qMvho+jvoeM6P1sxBSqRSEM331KbYSnKFymxZXwlJOw3LPO1LEQpKYjUsnaQey+SzJ3Pl
	 q6U8Euq/RCNPvvl4wPmedhtXKQscSw2anyl9CkmhUAXFMOhUcGHpD5EF1fErQu07gjM74
	 HodSWLflHQaikqmHSU7gHJz8ICxt6bbP9DuuT+gpBuv/JDBHAhg1oewA6vwfMxhk1Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sj7oFQUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65583606A32E;
	Thu, 10 Dec 2026 15:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sj7oFQUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7AF91F00936;
	Thu, 10 Dec 2026 15:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917433;
	bh=GqAa5XMbvWqXaWC2uF1suuI2ioHMrUq8Qw2jAZFVClA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sj7oFQUHD9JSzv3TIpvgTr1/0cD+Ja2rnr8yJM9UIlvIhe6aYJ7lvXLQJ1/4cIjB2
	 MC+ThiDPTfLQ6UKW3DPUbiMbMrlTRDqIJ3NVBaJVT+UEENdiLdKRSVMzzswDXJw2fs
	 JKi734V8aFAEOA+fASWQU1xOIxfUNk+zG9hBQniA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianan Huang <jnhuang95@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 226/443] blk-mq: reset queue state on scheduler teardown
Date: Thu, 10 Dec 2026 14:37:09 +0100
Message-ID: <20261210134026.148910673@linuxfoundation.org>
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
[ sashal: Dropped the q->async_depth reset because 6.1 has no such field, and added a reset of nr_requests on the shared-tags allocation failure path in blk_mq_init_sched(), which upstream doesn't have. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-mq-sched.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index 91fb5d1465cac..c6a601add0098 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -517,7 +517,7 @@ static void blk_mq_exit_sched_shared_tags(struct request_queue *queue)
 	queue->sched_shared_tags = NULL;
 }
 
-/* called in queue's release handler, tagset has gone away */
+/* Clear scheduler tags and reset queue state. */
 static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int flags)
 {
 	struct blk_mq_hw_ctx *hctx;
@@ -533,6 +533,9 @@ static void blk_mq_sched_tags_teardown(struct request_queue *q, unsigned int fla
 
 	if (blk_mq_is_shared_tags(flags))
 		blk_mq_exit_sched_shared_tags(q);
+
+	blk_queue_flag_clear(QUEUE_FLAG_SQ_SCHED, q);
+	q->nr_requests = q->tag_set->queue_depth;
 }
 
 static int blk_mq_init_sched_shared_tags(struct request_queue *queue)
@@ -579,8 +582,10 @@ int blk_mq_init_sched(struct request_queue *q, struct elevator_type *e)
 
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



