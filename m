Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869347;
	b=C065oJXU+nHC+A1HJdI0s/8GGLiQQHT7t1tC6yf6o39eVHB4qHbpH8swnIumtqFMYgE2
	 YhjoOuVBE9vv5GKgnIiEHbCMSYRrE3aCajZz5F1FC2F5G6v7UVNJEOnZITWeXBZtRMOoo
	 PWW7lkto2sR2boCCx/Ig69feb5emavqnPdbvvJu1aVSw2BK8R/J8PcBwdAdpxC6wA3rPB
	 158ezwZkfP3KdtPlDWK7GIOhg0CWS4yTgtpcZ4Ua1/WHvhtllJex0oM3sahPI4teWjdHG
	 G9r/pGhTgV4Jsr1ciHXgzkYJPaSmwqCDDsyZlg2Bz4oSQCEDGtRsYxEYbI8ZWqaukYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wmQsWxgN+jtdcBxQviK3of9UnbAQGPso+/KR9xazsU=;
	b=OLZZmwZCoppLONrWwbVbgUqYTmF6rKnskq3Sh2TOQAqJzGeXZsdizAVyR8L+Qt+covVV
	 EecchtYhRmSyav+bFGPbAMhcRwB67Vtq2wU8XNYYta6UUnzvKkdk8pmjd9B6NryuAviR1
	 L9Yi6KjGFrjz64flnWnZtqzZTnnnJKx8BH+M6IrchtKqumsroyKkIGjMBHSQXHUvhlbPr
	 zGnBPT7RSrUF34pKIEsDozYKKKywTufiMpK+Su8oM68UIw6B/lDK03mf6KwKstu9aTnQg
	 TUHPZK7kWOrBg7Vyv7dtb29g5uAbjPV1f8D2Swf+VuqX1pb0xVEbgB3Peieu2H22/uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="O/FdZcdp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F53606A31A;
	Mon, 21 Dec 2026 16:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O/FdZcdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356AE1F000D9;
	Mon, 21 Dec 2026 16:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869347;
	bh=0wmQsWxgN+jtdcBxQviK3of9UnbAQGPso+/KR9xazsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/FdZcdpzSgX2yeLb73zeG5y9p/eYs8pdayUvoR2NLNyQEnh+0nt9NYGe8GE7a5S2
	 UAiRjK08oesb73yi3irr70nnmv5mdgdUfFPIfTxf5UgOSm94xW9DcZUit07AUNpNRs
	 ip0B3gwVJKtEHLCHBpqEH0cIhDvAhApYAFwGEjpI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>
Subject: [PATCH 7.3 358/359] sched/core: Avoid requeueing a singleton balance callback
Date: Mon, 21 Dec 2026 16:54:18 +0100
Message-ID: <20261221155114.338206420@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Andrea Righi <arighi@nvidia.com>

commit 3b1c7c74a6da97f86bdd31c66e8c592aa4372e16 upstream.

With proxy execution, __schedule() can call set_next_task_scx() with
SNT_REPICK and then SNT_PICK for the same donor. Both calls queue the
kick_sync balance callback while kick_sync_pending remains set.

When the callback is the only list entry, its next pointer is NULL, so
the existing duplicate check misses it. Queueing it again links it to
itself and causes the wait to run twice.

Also check whether the callback is already the head of the list to
reject the second insertion.

This covers the kick_sync callback because nothing else is queued
between SNT_REPICK and SNT_PICK. Requeueing the tail of a longer list
remains possible and is outside the scope of this fix.

Fixes: e2859566ffbc ("sched_ext: Queue the kick_sync wait from set_next_task_scx()")
Reported-by: Tejun Heo <tj@kernel.org>
Link: https://lore.kernel.org/r/08cac02c604dd73ef96fc92eb29d692b@kernel.org
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Acked-by: Tejun Heo <tj@kernel.org>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/sched.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2201,7 +2201,8 @@ queue_balance_callback(struct rq *rq,
 	 * balance_push() is active, see the comment with
 	 * balance_push_callback.
 	 */
-	if (unlikely(head->next || rq->balance_callback == &balance_push_callback))
+	if (unlikely(head->next || rq->balance_callback == head ||
+		     rq->balance_callback == &balance_push_callback))
 		return;
 
 	head->func = func;


