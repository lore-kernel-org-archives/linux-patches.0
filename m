Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915544;
	b=zmyjDJtYXP2x9icmt6rOp07i5BSpQ0gPUCzaNvxTr/lOhGQhEZerdUHRQAdCX4Pk9kFE
	 HucUGj2pCYWhBzTNtDmlzS2NvvPnAxUEvZEHy52lSTCSstrhcuR3hLJGIdytsVMb6XzDZ
	 8vS18neIpNQZp/60kl9Zg679ZYNgiTo8mlFS43+rRv/zTYc3qq8X33zVypS6Iz3zjFEzU
	 vSeHOJrXUzDWkOt1vlskflAYQdwKwCEJOXU8Isx+MaSZzI1KzH8R6C8grTTgbLG/FXODT
	 rlzP1hZKW7+zIQw8H67qDTIT6GMNgbVhWS8woYffmqZvrPsukgfm1FJMinwvNJgl/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0IN9boQ2DeHknKDrkTY+r0Fn8RoPb4fMffBuBtRAPNU=;
	b=GScNxK0oDWTMhtyOZGzoGw7llHmh1J38O9FeMkctlOxf2BF0EiX5CRQh8/rOnK4goJR3
	 270ShlRx5cusiXMg4ceEUoM3kjPLt02f8PpHVfP0ItQFm4mh9MZAgC220ZNPrStNQicdq
	 tm+G34V7u+WMXeF6PQ/2dHHpvrFKG2B5+F7xBf0pcK8CH9CgU9YL9rwNs3gSNJwMEIrry
	 ybnDDqLcNT9s8cLoox/Hdh8lA/pcC62jwISHV+2pMOUZXpUU3ql1Ofgzgw05FtBRKOPIp
	 F08eGkWem79E9sBQGKOVmeBarQPGznzZF6Sedzi/Do2aCVkM1E8PUJWuOmd2FL1B2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNTq5qgU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E996606A31A;
	Thu, 10 Dec 2026 15:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hNTq5qgU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01D91F0092B;
	Thu, 10 Dec 2026 15:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915544;
	bh=0IN9boQ2DeHknKDrkTY+r0Fn8RoPb4fMffBuBtRAPNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hNTq5qgUoAj1md9XFZBRBmbGMKh/6yO8XN2A61Lxph8+PX65Bx/zydkK/8nqe3A0I
	 baM4GZOVxNept0eM4imIdKtGYYwy7p6+Jrb19N9gzMFqIRf0JiIKUqj80NSv4Nci+v
	 02ZTODe9dJoZwVBF6ibEx1dwhAgwfI3RTpWvFqx4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 072/502] io_uring: free the task context after a grace period
Date: Thu, 10 Dec 2026 14:33:40 +0100
Message-ID: <20261210134025.082599940@linuxfoundation.org>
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
[axboe: 6.6 drops the count in io_put_task_remote(), enter the RCU read
section there]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/io_uring.c            | 2 ++
 io_uring/tctx.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 8528eff2ae50b..302552d8def15 100644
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
index 3fdd48bf62ce0..056c8a27df147 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -764,6 +764,8 @@ static void io_put_task_remote(struct task_struct *task)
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



