Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913907;
	b=QPqqTHyfKWhLxFMw5XUKOMbR5GJYVjMkL1mzuwVDiQ8PQF2Ku0tgZALi7jeoOGY9EtQq
	 jbGRhmH9Es6M3+Zcw/22Fbbm0E/QAZ22iuOyoBarBvE0ZcI1JbkYUpmrXe52AK0yQ33eQ
	 UEY4sfFgUtc7NMCWgZKGI8o+nCXQwJsDqHuD5nNaZYyKOcm4GM5tPHeBiZiEUMtZwZ4yF
	 wNyblFTD0P4VQiaf/0zdnG23+zLkHfSC5IasC3UieFu4Q3Gun908WSRR/FZKdpZTMyRd2
	 q7Uv/MrFQY70i/Ni5ZAAoc5ZhCkbev6cYClba0bnccCelnUR2/P8GMoNy/yIWARS4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GiXdcHN4906z+wNBTtX1NTEIbku6qggmuAXydKcBX/U=;
	b=dLO4KotqwJV4K1AldO6vjY2jMR15YZ2tDrpzrPxS9B8Q6Txf7WgHr+Aycy/XM82xXOoo
	 eJ8toPi6J0RJG+33KsceCN21oxKKinut6r34tR/x/blZGn+0JiyMXF1js3miI0dKhDZtm
	 PBnoaixOUqW6yPVsqAISqUcoxn3j9o5UWWmEI95ndlM00cyU+0FaT1ZtUOkq/fXm3HU44
	 2L4w7GBFBck3zh2//UG8B6LeqQ5BvhNapZuLPmCM2fpEE2yqdPXhnwor23FijEc+FOiWZ
	 udV3ZoRGXx1mHSijFIWySYB9F2I+evu6fyhPgWBEu7aF+VACifmI0prZrkWakPJAkpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XvzqwB8h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F909606A329;
	Thu, 10 Dec 2026 14:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XvzqwB8h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876AD1F0092B;
	Thu, 10 Dec 2026 14:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913907;
	bh=GiXdcHN4906z+wNBTtX1NTEIbku6qggmuAXydKcBX/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XvzqwB8hzluuGcSkrmfxXatdhZdZXVKTwyDiSS0kxrUkVmgd0rwj9Eos2LfoABbKc
	 QbBU/G9JhYuVZTxP2y21AA52T/uRG3yNgxy410C9eK6ZgR5FXfNUcIiJFSN2yc3Cwt
	 gyyqrS/SYGUnALaFsAEqvNysderi9XM90G3BXpFE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 078/592] io_uring: free the task context after a grace period
Date: Thu, 10 Dec 2026 14:32:29 +0100
Message-ID: <20261210134034.379324277@linuxfoundation.org>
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
[axboe: 6.12 drops the count in io_put_task_remote(), enter the RCU read
section there]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/io_uring.c            | 2 ++
 io_uring/tctx.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index ecf6b8e15fe74..3fa179dd10b45 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -103,6 +103,9 @@ struct io_uring_task {
 	atomic_t			inflight_tracked;
 	struct percpu_counter		inflight;
 
+	/* the tctx is freed after a grace period, see io_put_task() */
+	struct rcu_head			rcu;
+
 	struct { /* task_work */
 		struct llist_head	task_list;
 		struct callback_head	task_work;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index de46d9e21140b..3e5201e19bb48 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -685,6 +685,8 @@ static void io_put_task_remote(struct task_struct *task)
 {
 	struct io_uring_task *tctx = task->io_uring;
 
+	guard(rcu)();
+
 	percpu_counter_sub(&tctx->inflight, 1);
 	if (unlikely(atomic_read(&tctx->in_cancel)))
 		wake_up(&tctx->wait);
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 1ff01d73e9ddf..63c97eec3038d 100644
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



