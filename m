Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433932;
	b=duX6bRH5TT/2cJprouu1NILwBiNF57qDqE9ojxSP5v9KMy8coo9agEgqd+B1XGa1XBX5
	 j/IMpSVs6k/vcu+hIJGQGUbROujVn+sC30HPlo5u9UeLMwGy3dQu0ChDzSoxiNFF3EkqO
	 L3MQ4GK8y1a4Ym8QPKJfID+eC1THaAz6SA10aGyetx6rvD1zdNl4ocB2F0YGXWoueV2vs
	 z3yGn1xj6x11foOUY+W0cGGPH7SxFOdb6++8SaQVrhiI+Weujk8NlsxjrJ0k4sjmTG1Lh
	 alT6dtcFa12E8amQYOzYX+a6IYxJWs+Sgn7z6E9SaSU5DJ8j1GsWRsSEM4tq7gLT8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2I6QbDWfIkz62NNyCLM9458azGZGJgetSTFvJzx57E=;
	b=4Gcx4xOPewH0XAGa5cy0tbcGDotPPAMMfJJqLbQQFYvK2VzquZ8hlSY/8kqbo/lvoS1P
	 BKNO6BwCMSzT0N6RrychbfDHx5qyno+AI8kMgOpKb+KGFBdIHGHNX5uJDHKd2bjsZ+Wrx
	 74iJIovLmWQ4MpfTO6SMLnd0yVbwNsbFQ2gn0iqkjA5yfi4/CU+b3qSw8otxSelSAK2uk
	 BsBjwVAc1RHPdXM23jZmhaOn+jSKGppCO0qxEJ/Y9zEeaoFSM19C2cBIOfC3848uOLDhT
	 FPUe1SCBzc588ByRuH6aEhsAKEpIXJBJdYGIAZkjdMQd8gIhU/1XwSsW3WXXpoue9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FufE3y8q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F86F606A31D;
	Wed, 16 Dec 2026 15:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FufE3y8q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B0CE1F00936;
	Wed, 16 Dec 2026 15:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433931;
	bh=k2I6QbDWfIkz62NNyCLM9458azGZGJgetSTFvJzx57E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FufE3y8q3BKob8AOJHwRYyOqhmKmG9go9g3khDjMcJq9mWHad//d6ZSuWcv1JD9OG
	 ygGRyTQhj4iou8RVuEAQCyegiG8VfJur4S0ybLHOVd5+S+MLfjLyVHq/sXCOTAr4zd
	 jWp+iLIHWpN62YvXXkjt0w36/BwbL/EzzGXt2b2s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0381/1124] sched_ext: Attach fair_server before tasks fall back to fair on disable
Date: Wed, 16 Dec 2026 15:42:02 +0100
Message-ID: <20261216145351.952658139@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

commit 97e1c7d467d07734f8f5c8c64730e1f7c415bd46 upstream.

In full mode, the enable path detaches fair_server, since no task runs
in the fair class. scx_root_disable() attaches it again only at the end,
in the dl_server_swap_bw() loop. But tasks fall back to fair well before
that. New forks and sched_setscheduler() calls do so once
scx_switching_all is cleared, and the switch loop moves all other tasks.
Until the swap, fair_server can't start, so an RT task that keeps a CPU
starves the fair tasks there.

Meanwhile, the disable path waits for RCU grace periods in
percpu_down_write() of scx_fork_rwsem and scx_cgroup_ops_rwsem. A grace
period can wait for a starved task, so the disable doesn't finish until
the RT task stops. The starved task can be a reader preempted under
PREEMPT_RCU, or the grace-period kthread itself. While the disable waits
in the scx_cgroup_lock() after the switch loop, scx_fork_rwsem and
cgroup_mutex are held, so forks wait too.

To reproduce, load scx_simple, pin SCHED_NORMAL tasks (/proc walkers,
stress-ng --fork) and a SCHED_FIFO spinner to CPU 1, and unload the
scheduler 50 ms after the spinner starts. The disable can then get
stuck in:

  synchronize_rcu_normal+0x1da/0x1f0
  rcu_sync_enter+0x56/0x140
  scx_root_disable+0x230/0x420
  kthread_worker_fn+0xf0/0x270

until the spinner stops.

Attach fair_server before tasks start to fall back, the same way the
enable path attaches ext_server before tasks switch to it. If the root
domain can't fit both servers, the swap attaches fair_server as before.

Fixes: e7b63427fdb4 ("sched_ext: Auto-register/unregister dl_server reservations")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |   19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -6902,6 +6902,21 @@ static void scx_root_disable(struct scx_
 
 	was_switched_all = scx_switched_all();
 
+	/*
+	 * Tasks fall back to fair from here on. Attach fair_server now, or an
+	 * RT task can starve them while we wait for RCU grace periods below.
+	 * If its bandwidth doesn't fit, the swap at the end attaches it.
+	 */
+	if (was_switched_all) {
+		for_each_possible_cpu(cpu) {
+			struct rq *rq = cpu_rq(cpu);
+
+			guard(rq_lock_irqsave)(rq);
+			update_rq_clock(rq);
+			dl_server_attach_bw(&rq->fair_server);
+		}
+	}
+
 	static_branch_disable(&__scx_switched_all);
 	WRITE_ONCE(scx_switching_all, false);
 
@@ -6951,8 +6966,8 @@ static void scx_root_disable(struct scx_
 
 	/*
 	 * Re-balance the dl_server bandwidth reservations: detach ext_server
-	 * (no more sched_ext tasks) and reinstate fair_server if it was
-	 * previously detached because we were running in full mode.
+	 * (no more sched_ext tasks) and attach fair_server if the attach
+	 * above failed.
 	 *
 	 * Unlike the enable path, this runs on a recovery path that cannot
 	 * fail, so we use dl_server_swap_bw() to atomically free ext_server's


