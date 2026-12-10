Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910198;
	b=WcLwQ2qr4LP4TSURCuMYuSHrygqYEratILeEjOdMaVkEdGGAD6mvbfz5Oo7Y8VYJp7/+
	 /HfgvcngDNngUTQB8C+yxdPKEAHrcLYi2x5GEqjUwHWAdHyuKZApT0x4s1diAQSqFVnND
	 ZMg49Om7KlsEq9PaXuAPwq1+ulgg4k8LZ3YbNsgOAUxOdH3RwunLQQhjqBeCEscy8jOCl
	 B1nfpctj99VFJNU4cEbRZeNOwWWabq+p0JAZ70qdBXoBoRvJd35c/0JVu6CeByxpJPwZB
	 rtrV4kr8FsLz13qTW6aYeLdbRsMNAFLaJ+CYFrerjdg5D5T5NyzWS42bNv7H0HughSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910198;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lR27nbuAooDqy1hbwhvCmgBFCingb/2zn0PNqyvs5VE=;
	b=S98B0doGxtHTDQbheuC3aU9vp0tuhHl089OCGlt/h1hQ76fPUowoyrq6mpvA8Cd4UNnf
	 hsQiU5XM7HVemrpbKd3PE3sQQ+j+YP0hR7CvG5Iekqq6a8LuhEJiCbtiddYFEeOa1IuCz
	 2bU0JBMd8R9ufCOD+oIIrqtRtMzCJYZiDEhlHydOL2Bz0zRxK2s9NFK+yFoWR1D5ddKUr
	 W8yUUf8rnNP7NlboQ2tNYhOKAdnQTeCCJZg69UN2tPfwuiHxTWjiqrksjyMKUh9K/v6Gi
	 nP3FhdN4VGNYqqtUEQu3aKcEIu7PBKs0hilH1KvT4YUl7lyGmePYDdD57dWq1afjaKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0GOOlLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73436606A31D;
	Thu, 10 Dec 2026 13:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0GOOlLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B81AD1F00936;
	Thu, 10 Dec 2026 13:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910198;
	bh=lR27nbuAooDqy1hbwhvCmgBFCingb/2zn0PNqyvs5VE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0GOOlLMArIHxylMFm25WPnDugwDcJNR2HYtYE3zAAV9lZt9WY8YAd8sLq1KEAR6X
	 0vuDZDc93iMCEXn8zbQkaJKcMpbKYgfgylLdOLxYMvh7XtVkUpHPtqEbkHvO15fGp1
	 zfCLQBdW0Rg3puWfBFIvnUL2xsQd7NpRdCfNm5nI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 7.3 027/509] io_uring: free the ring after a grace period
Date: Thu, 10 Dec 2026 14:32:54 +0100
Message-ID: <20261210134023.994386959@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/io_uring_types.h |    2 ++
 io_uring/io_uring.c            |    2 +-
 io_uring/tctx.c                |    3 +++
 3 files changed, 6 insertions(+), 1 deletion(-)

--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -516,6 +516,8 @@ struct io_ring_ctx {
 
 	/* ctx exit and cancelation */
 	struct work_struct		exit_work;
+	/* the ctx is freed after a grace period, see io_uring_del_tctx_node() */
+	struct rcu_head			rcu;
 	struct completion		ref_comp;
 
 	/* io-wq management, e.g. thread count */
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2323,7 +2323,7 @@ static __cold void io_ring_ctx_free(stru
 	xa_destroy(&ctx->io_bl_xa);
 	xa_destroy(&ctx->hpage_acct);
 	xa_destroy(&ctx->personalities);
-	kfree(ctx);
+	kfree_rcu(ctx, rcu);
 }
 
 static __cold void io_activate_pollwq_cb(struct callback_head *cb)
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -231,7 +231,10 @@ __cold void io_uring_del_tctx_node(unsig
 
 	mutex_lock(&node->ctx->tctx_lock);
 	list_del(&node->ctx_node);
+	/* keeps the ctx until the unlock is done, see io_ring_ctx_free() */
+	rcu_read_lock();
 	mutex_unlock(&node->ctx->tctx_lock);
+	rcu_read_unlock();
 
 	if (tctx->last == node->ctx)
 		tctx->last = NULL;


