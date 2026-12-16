Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433113;
	b=omcY6Rl7eaUAR+lGu3IyhB01i9K2R+gyja5NMl6VovIf6EtGFSZr41nyB/s0VAxv6ral
	 s8QNoLgzWE6XUge5qgZ1+mBKf1mLj0Ya8qLeZo/QN7UhHW2Ukuw5/EGCz0WmMsB/KMvRh
	 8RhjTh4AFIgpDdSWv7ljaWIkFnl2vLYSL3qmhhklogrTmtK9qykNophwJA0PBpnxWq49T
	 fZ3eyikrFCYdO+kyw+TlMAFUhopyrLpprqcxZt+y3dd7sGt1zDOm4zA4kNm9L0tsJtY7E
	 EvM9GVR7fuNLB48PRNWXiAiZqUnauw9X9xPJfUwQcIVi2L0KEjRpKXjdHvSrhqZ6gAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bVlep/ftTV0kGIhDE18DXxNn+rsTqPrBtYjMelMwLmE=;
	b=Z3SZTtlw4P8z31z9Pym4U46QB9KSZQ2bnitF10f2r2Zn3K9e+RDfFxHEULKA8T5s+IA0
	 rJEYRfTfZZ13+h6gbtbXiSMrHOmS953NUCQ2AgTQFCsLETjWEWYkQQ6J8jVrs4fdcO9y8
	 LMweiJNDB6FvKZl9GpUZhmRr7O0hhLLux0SDOAuC9INyo9Mgv9U02kvv+x+yIuKvXU6da
	 PgL+1CgURJrzRnoxtnb88wlKZPbmU+JoE/fvV/zGMynfbRH234IH8/hD4BrrPS5USUq/t
	 TpCaTFX/apGFnT4yfItVeBeSiHz6wDppQEpQyEvlHj2+8AJsfk84gg2J2KnOi+tj8EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HAdyp8JP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F67606A31D;
	Wed, 16 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HAdyp8JP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEFE21F01562;
	Wed, 16 Dec 2026 14:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433113;
	bh=bVlep/ftTV0kGIhDE18DXxNn+rsTqPrBtYjMelMwLmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HAdyp8JPj1oTjhaE8MVVdwSti74+5WXYNOuOJDDb9rhUqGEjzux+vYRNdlcGDiS8B
	 WWHCUo7nMtp/qOz1EWHmPi6NUOd+qAEZadS7VHxMrnhyVcNMKhxeIZW8bwhh43HUGx
	 YE18EgKzvtN1om9oqas04GxXUiul5kvb+z+CwWpk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chuyi Zhou <zhouchuyi@bytedance.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0090/1124] sched/fair: Use the tasks cfs_rq for PELT on delayed wakeup
Date: Wed, 16 Dec 2026 15:37:11 +0100
Message-ID: <20261216145344.892049377@linuxfoundation.org>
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

From: Chuyi Zhou <zhouchuyi@bytedance.com>

[ Upstream commit 0cc4c16b6375e4194f70d15f2395b2a12f466537 ]

A task's PELT averages are tracked on its group's cfs_rq. With CFS
bandwidth control, that runqueue's PELT clock excludes time spent
throttled.

When a task marked for delayed dequeue wakes up, requeue_delayed_entity()
uses the root cfs_rq for EEVDF placement and also passes it to
update_load_avg(). If the group was previously throttled, the root clock
can advance the task's last_update_time past the group clock. The next
update on the group clock can then see a negative delta and reset the
timestamp without accumulating load.

Pass the task's cfs_rq to update_load_avg() on delayed wakeup.

[peterz: rename requeue_delayed_entity()]
Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Kayra Cizmeci <kayracizmeci@gmail.com>
Link: https://patch.msgid.link/20261204122046.2745532-1-zhouchuyi@bytedance.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/fair.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3146e2d00b004..5d6c11240c421 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8124,7 +8124,7 @@ static int choose_idle_cpu(int cpu, struct task_struct *p)
 }
 
 static void
-requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
+requeue_delayed_task(struct cfs_rq *cfs_rq, struct sched_entity *se)
 {
 	/*
 	 * se->sched_delayed should imply: se->on_rq == 1.
@@ -8144,7 +8144,7 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
 		cfs_rq->h_nr_queued++;
 	}
 
-	update_load_avg(cfs_rq, se, 0);
+	update_load_avg(cfs_rq_of(se), se, 0);
 	clear_delayed(se);
 }
 
@@ -8156,7 +8156,7 @@ static unsigned long enqueue_hierarchy(struct task_struct *p, int flags)
 	int h_nr_runnable = 1;
 
 	/*
-	 * Accounted via requeue_delayed_entity() calling
+	 * Accounted via requeue_delayed_task() calling
 	 * clear_delayed() when delayed task wakes up.
 	 */
 	if (se->sched_delayed)
@@ -8229,7 +8229,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	update_curr_eevdf(cfs_rq);
 
 	if (flags & ENQUEUE_DELAYED) {
-		requeue_delayed_entity(cfs_rq, se);
+		requeue_delayed_task(cfs_rq, se);
 		return;
 	}
 
-- 
2.53.0



