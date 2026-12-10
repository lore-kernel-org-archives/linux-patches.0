Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911666;
	b=jOkgQ+7qq0ROsBVxq6w1TJF07hwlGm9kWKPVBfacqDWfzdsciMnwBCQlCjKqkvkMqWHX
	 hEni5iLvdbfvocaYsMbH6pLy0xyJXTdAN7wjCxbzVz8jA7QmutlI/KKn7ZzNI+XBmI/Rl
	 BlgBb4BXoVfh6+ocdhdLwysMR+HxwAqJK7EcslOr+avGrj7prizbMLaF5jt7sYxm3r5yg
	 lUCvpNc/wWEi8Pq284M/yo8kTtkDkOL+F7KLDEQpAjmNpbyqHZEYyxcqsqVH1NOAvTYF8
	 k6IZooPJ/VuwUFHvVM3ltVHjzoUTfK0qD3PFefqCnL20h6/OL7V4gRhLccDdMjWv0ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsxbyM0dCNC2uKsTJ8TGELNz9u2wbkDeGblwR+qyFi0=;
	b=leSwY4tLjlpuSTCG8aj7/FGrc8iKSoT+jfePHaX11IoayNb9kjrHTcYIaHRXes4QnQ36
	 9QE4sOBlsmNzx9wBjQmmU70opgpE8KPdh0xLISwNS8bTqS+Sa+dc2hA/5k49vKuYtRdT5
	 MUeclk4Kgt2Uiy4i6oXdA1TDkDC7C4f/ATkMfTh/XTfaQPcrCl8aAL9ASBBi1309ANY8a
	 j/uEWrQQQN71zLPK/CvtGOdbq3unbRnigkJsrmOjKPOe4elvtBZTY/f+OgWKLeoK4WG+G
	 UErN3mUDcaG3zlCBAoaByhxzqBSJGi/Eqh2Rr0CHi3FXXpEYgxUtacG6VzlZSCaTSOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y67d81P0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8032B606A31A;
	Thu, 10 Dec 2026 14:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y67d81P0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D48731F0092B;
	Thu, 10 Dec 2026 14:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911666;
	bh=VsxbyM0dCNC2uKsTJ8TGELNz9u2wbkDeGblwR+qyFi0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y67d81P0EIl9/dt9Y2AsKg9R5SOIo9AQsXK6lzFY9sVfXwA9+ZddsNebH2ZUq9ML2
	 SlcN+pasrfzuX+h881SEKsid/3NlDCXD4Z6+qwysx7pQxDafp1UMcHInGfacJPFagd
	 WrHaKFGPG4cASCC3SrereVKnmF1JMj7roc1hAysU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 040/588] io_uring: free the ring after a grace period
Date: Thu, 10 Dec 2026 14:31:52 +0100
Message-ID: <20261210134033.047801546@linuxfoundation.org>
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

Commit 0e433c705aff3846356f402e8b054d6e4ebbdbe0 upstream.

On !PREEMPT_RT, a task that removes its tctx node on exit or exec can
race with the exit work of a closed ring and cause a use-after-free of
the io_ring_ctx.

A mutex has to stay allocated until mutex_unlock() has returned. But
io_uring_del_tctx_node() holds no reference on the ring, only its node
on ->tctx_list keeps it, and io_ring_exit_work() frees the ring once it
has tctx_lock and finds the list empty. If the exit work has queued as
a waiter, it can get there while the unlock still needs the mutex:

    io_uring_del_tctx_node()        io_ring_exit_work()
    ========================        ===================
    mutex_lock(tctx_lock)
    list_del()
                                    mutex_lock(tctx_lock)
                                      lock wait_lock
                                      set MUTEX_FLAG_WAITERS
    mutex_unlock(tctx_lock)
      clear the owner
                                      __mutex_trylock() succeeds
                                      unlock wait_lock
                                    list_empty() is true
                                    mutex_unlock(tctx_lock)
                                    io_ring_ctx_free()
                                      kfree(ctx)
      lock wait_lock
      waiter = lock->first_waiter

Each node used to hold a file reference that was dropped after the
unlock. Commit eebd2e37e662 ("io_uring: don't take task ring-file
notes") removed it, and relies on the exit work to wait for the nodes.

The fix used here is to do the unlock inside an RCU read section, and to
free the io_ring_ctx only after a grace period.

Fixes: eebd2e37e662 ("io_uring: don't take task ring-file notes")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/io_uring_types.h | 2 ++
 io_uring/io_uring.c            | 2 +-
 io_uring/tctx.c                | 3 +++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index bdb0dc928c6eb..a866cbb926206 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -447,6 +447,8 @@ struct io_ring_ctx {
 	struct llist_head		fallback_llist;
 	struct delayed_work		fallback_work;
 	struct work_struct		exit_work;
+	/* the ctx is freed after a grace period, see io_uring_del_tctx_node() */
+	struct rcu_head			rcu;
 	struct completion		ref_comp;
 
 	/* io-wq management, e.g. thread count */
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index fb4528bc3aac5..d300026c74bf6 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3068,7 +3068,7 @@ static __cold void io_ring_ctx_free(struct io_ring_ctx *ctx)
 	kvfree(ctx->cancel_table.hbs);
 	xa_destroy(&ctx->io_bl_xa);
 	xa_destroy(&ctx->personalities);
-	kfree(ctx);
+	kfree_rcu(ctx, rcu);
 }
 
 static __cold void io_activate_pollwq_cb(struct callback_head *cb)
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index c7b08c9a1657f..602b5af32053c 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -186,7 +186,10 @@ __cold void io_uring_del_tctx_node(unsigned long index)
 
 	mutex_lock(&node->ctx->tctx_lock);
 	list_del(&node->ctx_node);
+	/* keeps the ctx until the unlock is done, see io_ring_ctx_free() */
+	rcu_read_lock();
 	mutex_unlock(&node->ctx->tctx_lock);
+	rcu_read_unlock();
 
 	if (tctx->last == node->ctx)
 		tctx->last = NULL;
-- 
2.53.0



