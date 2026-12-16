Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438430;
	b=0fOcdPkNO0d1/hKZBMGqMGO2R/SkX93Dz89xbnfPQ3IJlvmuWIiARvRG7ycVyn1bq6cR
	 IAxxs07J74OCNKcSw8RlhaKXoM9q2IK2KpOAZkMDjDkhpmGl2P8hcb+l9R2KAReJdMGdX
	 qbvUDOudfTkh8i6XgH77jbdxndBvIfYzTVUdpDjcFq/hpQidsgJGa+7e/hlSowhANRzJm
	 /Eq0j2shMB3fkOv5FwAPS5eevSF+KuznSEqCFokgg4eSX8URUez0uwHigfAyYJNs2ZSUb
	 rGRuFhyymp9iDKywfixdAMP695wIzRqCy8DXIX/MlKYOs+4CJNk/+1Gey11IpWER+Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HpV+pWqFNnfgNwe/tofYmVx0TxEpCkyTm+aCpb1O1Gk=;
	b=g76VRTutLadMm7qrunXzv0Q98+75zV9ix3bGNPy/Y9C7YsHpcaZlFhIN8vhE5DMSPl68
	 x9z4bOEIcdrwW9nm27alEzhTxtKmlO2pp5Emx1+lAynIfZlO8GPEDbsJYJngQvpTAEmeZ
	 aKwSgnklFfJxRjWBK402HiDbmgJGcBQCmfjzm6TGc5PvYZXYvJ5rVLD8IQhFZdQOyVJgu
	 PZdn6bJoH4hZaQh+7Zh13EElTGe9BtwWuIkD69CvBqlrcrI/nE6LWnhRuE7rVsPrZKs5j
	 GHKJRbvOItLfwmXSUPBjWMN9Bfbzp59QIrgsCsnFyxWF289lcrO5XzCDAj35PXCxORg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P723Y4Wa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61519606A320;
	Wed, 16 Dec 2026 16:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P723Y4Wa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4221F00936;
	Wed, 16 Dec 2026 16:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438430;
	bh=HpV+pWqFNnfgNwe/tofYmVx0TxEpCkyTm+aCpb1O1Gk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P723Y4Wa15G3tqtmfQpX3MDAa3ccqxVnZrWZmmUQK8ysxnfSYrkxd4Pjc4upChylV
	 llL8hnV6Yl2va8GVJy4rp6QNnhtynD0PTYmWXvT1aJfyrYGyAzmDbBGrZwWkAEPnRp
	 aq17szTZOyceAE6c0Pr/yUBRXdXz9QIbhaQ6Pej8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Changwoo Min <changwoo@igalia.com>,
	Kuba Piecuch <jpiecuch@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 339/986] sched_ext: Drop unlocked scx_rq_clock_invalidate() from scx_root_disable()
Date: Wed, 16 Dec 2026 15:43:18 +0100
Message-ID: <20261216145337.422190804@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Tejun Heo <tj@kernel.org>

[ Upstream commit d44093323131a42a85184315bb9b6da4813cc39b ]

scx_root_disable() invalidates each rq's clock before taking the rq lock.
scx_rq_clock_invalidate() is a plain read-modify-write of rq->scx.flags and
every other writer of the word runs under the rq lock, so the unlocked
update can race a concurrent flags update and lose one side's bits.

The invalidation doesn't matter in the first place. The cached clock is read
only by scx_bpf_now() from a loaded scheduler's BPF programs, nothing can
re-validate the clock while sched_ext is disabled as scx_rq_clock_update()
is gated on scx_enabled() too, and the usual rq lock cycles under the next
scheduler refresh or invalidate it before it's practically observable. Drop
the invalidation instead of fixing the locking.

v2: Description and comment updated - the invalidation is unnecessary rather
    than subsumed by the rq lock cycle below.

Fixes: 3a9910b5904d ("sched_ext: Implement scx_bpf_now()")
Signed-off-by: Tejun Heo <tj@kernel.org>
Cc: Changwoo Min <changwoo@igalia.com>
[ jpiecuch: Adapted path from kernel/sched/ext/ext.c to kernel/sched/ext.c.
  On 6.18.y the for_each_possible_cpu() loop in scx_root_disable() has no
  dl_server_swap_bw() work and does nothing else, so drop the entire loop
  and the now-unused local cpu variable. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 793a4e0e509a5..ed1a4465b32f1 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -4094,7 +4094,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	struct scx_exit_info *ei = sch->exit_info;
 	struct scx_task_iter sti;
 	struct task_struct *p;
-	int cpu;
 
 	/* guarantee forward progress by bypassing scx_ops */
 	scx_bypass(true);
@@ -4165,15 +4164,6 @@ static void scx_root_disable(struct scx_sched *sch)
 	scx_task_iter_stop(&sti);
 	percpu_up_write(&scx_fork_rwsem);
 
-	/*
-	 * Invalidate all the rq clocks to prevent getting outdated
-	 * rq clocks from a previous scx scheduler.
-	 */
-	for_each_possible_cpu(cpu) {
-		struct rq *rq = cpu_rq(cpu);
-		scx_rq_clock_invalidate(rq);
-	}
-
 	/* no task is on scx, turn off all the switches and flush in-progress calls */
 	static_branch_disable(&__scx_enabled);
 	bitmap_zero(sch->has_op, SCX_OPI_END);
-- 
2.53.0



