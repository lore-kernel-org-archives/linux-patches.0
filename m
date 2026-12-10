Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916951;
	b=g39N9jBN5T6WiN3eEvC+zMpRjR1p0aaT9wqEKdwNHFtdLs9ZTe1T/Z6hT4OhajQFAoUK
	 cscVlhClAfiYhPUT1RkcACZPTLTQY84G2DMuw9HOSWOsPRC1sesY9ftKZ74IRH3poTBOE
	 K7lLwp4ZCNUviqpM5K14R71OuxyLHaQyEWqSTSnhLjVl5yoo0IitG8NZ2R6Xau/UlFttX
	 sRbkcsFmlK/RjxQqmq14/Ofi/oKEvgkVCCjDWQUZF6bVNA9wlz30DBNmslwS7OTNP/WPV
	 IeqQISZNL5BuuJsSqJLioUrFS8tcr/PAoss7YpYTEYkbQjoqT6RxM+HHzSdWxpI7eDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Va+1NIa+9jim3mg3KIT7VMRymJGi8KwojqsUXHM7q8=;
	b=kROODjnNgpDkg4aaBj/aktpJHgkQqwqt1O/lEiY3FcBsKw0BbeUqks2RngTZTMK7ZJNW
	 ADhioB092iUPuXVvBNgeLvMkIWCeke8Q7UVAQF7xcy+mV3xAhUoYGkWdXRcQx8fFNUmO7
	 iMfNBZc6qJHRRJCVFRpZNkBAVDpD9G1qZWvUsQNArTdEqsZcd/FXeV5Dtcl7Mcn2Axu9x
	 kTdC61fGimcsv43Rj1cCfI90RuVY1veUqUTPiAnnbtw9pFO69cpoDyiRRMgkLSjACpOUC
	 YirwDuL/+IiAtGndrN+4gpJlAtQY/1MN6GTWKmHXrYkZB5X4HuzQoPfcvQFhV5YtZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4RIvppt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE3DB606A32D;
	Thu, 10 Dec 2026 15:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y4RIvppt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 204DF1F00A04;
	Thu, 10 Dec 2026 15:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916951;
	bh=9Va+1NIa+9jim3mg3KIT7VMRymJGi8KwojqsUXHM7q8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y4RIvppt9z6bPa4sA8wUr1Y01D11OW4VZqZYvO6WmmiQznfLCqgg1OTA+FxT6xTtc
	 bsF6BDUHc9rvRGjHhAYXnQIsAPRiuKnEzSSRI64BbWf7r2xgFTEZ+NwJjGKxxPBj5a
	 YhQEnh09O05bIkB0nHkVvBnBl4ZhaqCkw6GpuuS0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 056/443] io_uring: free the task context after a grace period
Date: Thu, 10 Dec 2026 14:34:19 +0100
Message-ID: <20261210134021.384602820@linuxfoundation.org>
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

Commit 9f5315d3f4368590c9fe06d4313b7247470bcf15 upstream.

A task other than the owner can free a request, io_ring_exit_work()
running the local task_work of a DEFER_TASKRUN ring for example, or
io_do_iopoll() reaping completions. io_put_task() then takes the else
branch:

    percpu_counter_sub(&tctx->inflight, 1);
    if (unlikely(atomic_read(&tctx->in_cancel)))
            wake_up(&tctx->wait);
    put_task_struct(tctx->task);

The first line is what lets the owner leave io_uring_cancel_generic(),
and on exec it frees the tctx right after. Nothing holds that off for
the remaining three lines, the task reference only covers a tctx freed
along with the task_struct. It used to work out because
io_uring_del_tctx_node() took the uring_lock that the freeing side holds
across io_put_task(), until that moved to tctx_lock.

Free the tctx with kfree_rcu(), and enter an RCU read section in
io_put_task() before the count is dropped.

Fixes: 5623eb1ed035 ("io_uring/tctx: add separate lock for list of tctx's in ctx")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 drops the count in __io_put_task() and has no guard(), use
rcu_read_lock() and rcu_read_unlock() there]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/io_uring.c            | 2 ++
 io_uring/tctx.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 13def71c956fe..93d9e8130b5aa 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -62,6 +62,9 @@ struct io_uring_task {
 	atomic_t			inflight_tracked;
 	struct percpu_counter		inflight;
 
+	/* the tctx is freed after a grace period, see io_put_task() */
+	struct rcu_head			rcu;
+
 	struct { /* task_work */
 		struct llist_head	task_list;
 		struct callback_head	task_work;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 1434e3a3d658e..75e92f581f61c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -692,10 +692,12 @@ void __io_put_task(struct task_struct *task, int nr)
 {
 	struct io_uring_task *tctx = task->io_uring;
 
+	rcu_read_lock();
 	percpu_counter_sub(&tctx->inflight, nr);
 	if (unlikely(atomic_read(&tctx->in_idle)))
 		wake_up(&tctx->wait);
 	put_task_struct_many(task, nr);
+	rcu_read_unlock();
 }
 
 void io_task_refs_refill(struct io_uring_task *tctx)
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index eb4f4ec2f7a34..daba0a2c4ec25 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -65,7 +65,7 @@ void __io_uring_free(struct task_struct *tsk)
 	WARN_ON_ONCE(tctx->cached_refs);
 
 	percpu_counter_destroy(&tctx->inflight);
-	kfree(tctx);
+	kfree_rcu(tctx, rcu);
 	tsk->io_uring = NULL;
 }
 
-- 
2.53.0



