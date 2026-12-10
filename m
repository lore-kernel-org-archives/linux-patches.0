Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911663;
	b=ysE3jOHktiqvQYcIwU4MSTg6r9dF1Z/E9oP53oppeCfZpA0eTp4v1uXkQADrdWH3rKGJ
	 A+ht6y2ekeR1R0d4llMn80GtoNwFzDRRnK+umVqhPvsKqoNdAdlQIVIlrwG+S6Cd7Ydpy
	 /tF5D+Dy0zZFf5rG3gaPTvedj4FhRNvE8kqcSzkkskAycrIpESJ8bRlTMEgVs+LabTyne
	 /ObzolQWX6ILuxLlezfbdqHLnrbNqdjKtZvkj0FxPaB8asMFxTNvfFcwOjd3IMiGlt7vc
	 cnVc9dXx6D8B9xMISvMPsVQft0ZQHeCJHZdKTFVD2x5EyLe2xTrWjZI3vfgqziGJJPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yi0zjHtaksNFDwVnHfxb7iaLnv+4jfDlSt+9NPM+qtc=;
	b=UPYKjmqSbXnnD+H/3fqBvePORYzr13OVZqnHs3waN9YUYkVzRRLwLeR3EjnEz8hiPgEr
	 J0//MXF0XmW4qpLPoI3NwnVw0GoZGutbfRYbue1h3qARcpJB7EGFqOegfWfrASIm28OAY
	 6YiArfAI9GiDOi2Ygi5wR8Mhnp/QEEXxYCC+AnHLGb6zwjMBMIZdEc0GgCCBcja37rKo5
	 e4s14zRg1VUAf9W5c0jlFQFPmrtPj6TIIV6ex1mNlV73UeuYZ72sGuqTFHYhmYX+46vfY
	 1OGbf1M+KxVqzzj6JHlYyjYaUKHq5TEhRgdsPPCqZADRatFQT8Vmoc3q5CapZUW7Cgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xz1ILes1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC285606A31D;
	Thu, 10 Dec 2026 14:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xz1ILes1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5E01F00A04;
	Thu, 10 Dec 2026 14:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911663;
	bh=yi0zjHtaksNFDwVnHfxb7iaLnv+4jfDlSt+9NPM+qtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xz1ILes1jlP0xRMoMrLgqJG7P0Qne4hRwf+T/strPsQHlM5p6ulJ+S7sDioPsZY/R
	 pt3A+6+f+ghXwJQh/3S2cTd8AI/0wb+eKPnO0rLsCI3fzXTFfDRihSFYnfMbYi4k7Y
	 oCCaQhKuFyd43X+2oW3pT+quIJe2Eg0y+wcek9mY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 039/588] io_uring: free the task context after a grace period
Date: Thu, 10 Dec 2026 14:31:51 +0100
Message-ID: <20261210134033.022137136@linuxfoundation.org>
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
[axboe: 6.18 has no io_uring_free_tctx(), the tctx is freed in
__io_uring_free()]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/io_uring.c            | 2 ++
 io_uring/tctx.c                | 2 +-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 97f8366544256..bdb0dc928c6eb 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -130,6 +130,9 @@ struct io_uring_task {
 	atomic_t			inflight_tracked;
 	struct percpu_counter		inflight;
 
+	/* the tctx is freed after a grace period, see io_put_task() */
+	struct rcu_head			rcu;
+
 	struct { /* task_work */
 		struct llist_head	task_list;
 		struct callback_head	task_work;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 75dc5659a8daf..fb4528bc3aac5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -724,6 +724,8 @@ static inline void io_put_task(struct io_kiocb *req)
 	if (likely(tctx->task == current)) {
 		tctx->cached_refs++;
 	} else {
+		guard(rcu)();
+
 		percpu_counter_sub(&tctx->inflight, 1);
 		if (unlikely(atomic_read(&tctx->in_cancel)))
 			wake_up(&tctx->wait);
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index b4a44675093e5..c7b08c9a1657f 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -62,7 +62,7 @@ void __io_uring_free(struct task_struct *tsk)
 	WARN_ON_ONCE(tctx->cached_refs);
 
 	percpu_counter_destroy(&tctx->inflight);
-	kfree(tctx);
+	kfree_rcu(tctx, rcu);
 	tsk->io_uring = NULL;
 }
 
-- 
2.53.0



