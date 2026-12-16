Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440452;
	b=2kRBUhw7nTyGABWrPwFRBkUmE+kHyZ9URYefj6p2n7ppkdJfD7tIKGdfwQGQHr1ERoXw
	 jJXNQCMVGR901DOojwlXPrg5vcMOdW2snOvLfA5erSEULxDM4xVR4R4SI+NT+Jv7dOg9r
	 TTgZRxItYZCXdJcDGuQGtPiGsNL0j5KDrQIEOGSEgiwhkbwBHpqdvnlb9VrZhXVYF5tiB
	 SpXqQSAigfuU/H5R4EsmWYbyhYc7P/5vS26+d3u/6aj/6yv1vbApGZV0j/7X6meGkeati
	 vgGnY2rIDHjc+dV+IrZ/Hq2lh6UohBs170orM81MdLZnlUbuNg3Kg8o4u4NckuQ5K2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nxvYGFDDWqzorhy2lidxoxMxUBTv0xIHHANjw8Hp4JQ=;
	b=mLAyh2YO969MXWxhxh6u/GgvCVpIJS49KLlchVjUDmObOi1Zl/4ZlWcqRRUDJRFs+nuF
	 9/HWJz68Vjyllnp7QZRQU0p2PzS6gMac9OO+EIr8IBglktMbx/U7XZVsK/9qipsBJyo+Z
	 mIdYRQpphRsrRy6xRoVeFV+xjwyugp/MvU0AEtwrByjKgmWNOAvV6lVp9k0vDEHQlto7m
	 xzkTqu31m6sFN/O0hTnj6x3qTXPTfj8a+1aU2MtnhDcIpGuyKICr2I7cL6/mXYSg2f/b4
	 +xF+IvwA6uZv9Yv1Hc3eiByy4LCMeSDNGs4fm5dXvzymBqB9I5qos37Z1SoG//XtwVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNvlb71O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8FA606A31D;
	Wed, 16 Dec 2026 17:00:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNvlb71O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3361D1F00936;
	Wed, 16 Dec 2026 17:00:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440451;
	bh=nxvYGFDDWqzorhy2lidxoxMxUBTv0xIHHANjw8Hp4JQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wNvlb71OesnRu6Nxtg/Opf3bB/B+2giAC2FKI7BdDpOg5/N99YlbGtLHQ2b9wfHGr
	 DpsNMUnI+Zzx9/pv/JV9qxPWdZMdD/VgBl6AQG6BTmDWqnOap96lth0tJhIAViRlSJ
	 D/ZBNzENcR3M+Mgs8O55/egx6002nzmIwq2QJFNg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 056/747] blk-mq: set up a queue under tag_list_lock
Date: Wed, 16 Dec 2026 15:42:06 +0100
Message-ID: <20261216145307.088935503@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 4fcc499ea9bc31b02393904a1903e794d146f5f7 upstream.

blk_mq_init_allocated_queue() only takes tag_list_lock at the end, when
it adds the queue to the set. Before that it sizes the queue by
set->nr_hw_queues, hands out set->tags[], maps by set->map[], and
blk_mq_map_swqueue() frees tags of the set. An update clearing the maps
at that time makes the new queue free tags that all the other queues
share. An NVMe controller reset during a namespace scan does exactly
that.

Take the lock before the first look at the set. An update can be part of
error handling, so the allocations under the lock must not wait for IO:
memalloc_noio_save(), as in add_disk_fwnode().

Fixes: 868f2f0b7206 ("blk-mq: dynamic h/w context count")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261028164415.1262013-39-axboe@kernel.dk
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 block/blk-mq.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index e4c14b08ceb7e..72ca10c1bb65e 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4286,7 +4286,7 @@ static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 {
 	unsigned int i;
 
-	mutex_lock(&set->tag_list_lock);
+	lockdep_assert_held(&set->tag_list_lock);
 
 	/*
 	 * Check to see if we're transitioning to shared (from 1 to 2 queues).
@@ -4311,8 +4311,6 @@ static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 			blk_mq_quiesce_queue_nowait(q);
 	}
 	spin_unlock(&set->quiesce_lock);
-
-	mutex_unlock(&set->tag_list_lock);
 }
 
 /* All allocations will be freed in release handler of q->mq_kobj */
@@ -4556,6 +4554,8 @@ static void blk_mq_realloc_hw_ctxs(struct blk_mq_tag_set *set,
 int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 		struct request_queue *q)
 {
+	unsigned int memflags;
+
 	/* mark the queue as mq asap */
 	q->mq_ops = set->ops;
 
@@ -4576,6 +4576,16 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 
 	xa_init(&q->hctx_table);
 
+	/*
+	 * Keep blk_mq_update_nr_hw_queues() away until the queue is on
+	 * set->tag_list: it changes the number of hardware queues, the tags and
+	 * the maps, and blk_mq_map_swqueue() allocates and frees tags of the set.
+	 * An update can be part of the error handling of a driver, so it must
+	 * not have to wait for somebody who waits for I/O.
+	 */
+	memflags = memalloc_noio_save();
+	mutex_lock(&set->tag_list_lock);
+
 	blk_mq_realloc_hw_ctxs(set, q);
 	if (!q->nr_hw_queues)
 		goto err_hctxs;
@@ -4595,9 +4605,14 @@ int blk_mq_init_allocated_queue(struct blk_mq_tag_set *set,
 	blk_mq_init_cpu_queues(q, set->nr_hw_queues);
 	blk_mq_map_swqueue(q);
 	blk_mq_add_queue_tag_set(set, q);
+
+	mutex_unlock(&set->tag_list_lock);
+	memalloc_noio_restore(memflags);
 	return 0;
 
 err_hctxs:
+	mutex_unlock(&set->tag_list_lock);
+	memalloc_noio_restore(memflags);
 	blk_mq_release(q);
 err_exit:
 	q->mq_ops = NULL;
-- 
2.53.0



