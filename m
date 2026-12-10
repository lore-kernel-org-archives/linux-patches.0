Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913910;
	b=IONdJ2EHlkGmJhRMrt33jvzELqtOcXvpiZllnoIDE3bJlI957qta6BJ8dlvFaGdYxtTx
	 yFe8fANlio02E5VYSBq4FIWY0q/glnDVr2iJMBCrq0J1QHKZQ/t67dNPrgbADX+a+sV0O
	 VUmFelMoa/Ff1CNaOLeNTPujYQQb306ojklSHlodNiO8bWds7+O5A/HZFh3vlh0knliv9
	 RwbdJSGWvqwuwONT9sLmfy98oXI7EpDlYeCatgUCFSR1sHemU4Om61DHFn5AycYDvaLVK
	 7h3bkzgZVDxnQC6FFhNzbP4TG4/mQmt7ZVRSiQk1M+AnZAUSuVfrROeXauMUkRpks8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=feYnTSPZK7Rk/MQuAuEXwjcGE0uy8r0iC7qmtkKj7ok=;
	b=XjxeOeOry95cqYZjdMXS93RjyFAArTsW4ePDvWr2o5uujzEIG4CrTz2HGa00gCYkvHKe
	 1K/RWQpk7OAhvCTjRXtUVCVLjonAR/gVyJXfUbEYizslycg0nHT2bfJXqBvH0sdkoa5Lg
	 ZDxsljDXNWbKGzprJ3gtoNw0Q9/q06Rf61TFDlftaQbBaCfv4ZLpbaqmhShxLpfpKgggQ
	 SQ1SRe1l/fJQ/LDy2NKdnKeWBiRtvGbvAVjouZGDMe0p5K1eE3p+KODgCUd/Ryq3dPcG1
	 qVOIKMq9UOS2u4P81jcuPMwrcC2zpIU62hmdenrilgvf19OJI1ME+E0TdsP8Eb350ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q+wg8OId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01B1606A327;
	Thu, 10 Dec 2026 14:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q+wg8OId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411D21F00936;
	Thu, 10 Dec 2026 14:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913909;
	bh=feYnTSPZK7Rk/MQuAuEXwjcGE0uy8r0iC7qmtkKj7ok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+wg8OIdJOxHJ9FQVqwTGW5e7amXJkD1TbIbXv0CqipHbQgc9JKweK3usatvlUgKu
	 F/hpB68dxmdklfkXxD+CRRFOBEPU2IwiHRxABOQdJMjiB8WeC1lTZVKWQ4hd5QDd8B
	 B50jHSvJhbbXeCjeQL/sA+4ZW/M5mPANFj1SLzpI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 079/592] io_uring: free the ring after a grace period
Date: Thu, 10 Dec 2026 14:32:30 +0100
Message-ID: <20261210134034.403838074@linuxfoundation.org>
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
index 3fa179dd10b45..a06b756302222 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -406,6 +406,8 @@ struct io_ring_ctx {
 	struct llist_head		fallback_llist;
 	struct delayed_work		fallback_work;
 	struct work_struct		exit_work;
+	/* the ctx is freed after a grace period, see io_uring_del_tctx_node() */
+	struct rcu_head			rcu;
 	struct completion		ref_comp;
 
 	/* io-wq management, e.g. thread count */
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3e5201e19bb48..e61d1a124a27f 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2865,7 +2865,7 @@ static __cold void io_ring_ctx_free(struct io_ring_ctx *ctx)
 	kfree(ctx->cancel_table_locked.hbs);
 	xa_destroy(&ctx->io_bl_xa);
 	xa_destroy(&ctx->personalities);
-	kfree(ctx);
+	kfree_rcu(ctx, rcu);
 }
 
 static __cold void io_activate_pollwq_cb(struct callback_head *cb)
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 63c97eec3038d..9845bbd7551be 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -180,7 +180,10 @@ __cold void io_uring_del_tctx_node(unsigned long index)
 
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



