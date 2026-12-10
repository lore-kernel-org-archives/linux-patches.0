Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914705;
	b=gfl04YnfU3dVdpL/YNYm/NY8TLPF/XtjRCfmq1MdS+pIHiRslxzMNti9tLh7AJJ+gFxc
	 dupw1ViCdo3BHomdsbRYF8lgmUFcgcOyrLjHEZtyHn0iaCwckb8WNO6j8v/CfnaH7M73p
	 KdmtRerqUl5IShb+ExbYH6PDQpDW/i/U7+xNs7YZCjQtLGlhieRuinh8YvQkZZ07VmRYt
	 j9YoUiTCtziCLHH+ZTsVAO4+xQDz2x9pKlOa/UiMdT7mycWGFAAxEaObPir/BVG/Zdl9d
	 yvYcIPKKJgxOjUrbaDJuzMTutA3QNqz6Yl843B6htYRwwFlHSIVgoBAYlII4QJzK6iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tExKtWeCUt7xo7u9167nU3azMBW/tmnYrK2cvcRDQtQ=;
	b=BivbIPw4qW7KNHoveZTKtV9o2H0L3/8YwgPqw16vWSCgUnqUFeFVWLXL3QsNc89xbUMV
	 F8DjYCTHZt9YbXojvB7aFwQrzM3rAYqvZiQshN0oz/ATpBruigptTEs3tfbu5Q5bWxvf6
	 H+dP/lZvwS957EqkYG6aQEskvku4wEP5G/XPsLjyiK/6FubO6l0zZhVo583YHuCY9xu5g
	 kU7vU62SU978x1vZz90EOFLjORAiKAFhWt7abJTQJSbGgShdDDXmK2k+OkehL0oJ/Pk/5
	 PyJko0ggV5zBtDFQvnyTApD+MXsYWUKRNUjcoYYQam2fvv1eESLojfyc2G77vb5S0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2JikTxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A1B60A2606;
	Thu, 10 Dec 2026 14:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2JikTxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99D11F00936;
	Thu, 10 Dec 2026 14:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914705;
	bh=tExKtWeCUt7xo7u9167nU3azMBW/tmnYrK2cvcRDQtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w2JikTxW1heRHeNmvgogrN7LWSQPsWuqiFv2+0eehoEeEzSseRwmTo1CcL2fJa8Sj
	 m7vuWa1tpn+oIZGYyGMeBWa6ZJeEcF7D+rN3eFkBQIT0aPapErg47HtiUvO3iNo8U6
	 yB3OwgiayVfZ3xEFzP/Vbzb29vbLlVxzssYTBcsY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 364/592] sched/deadline: Fix this_bw on class change of a dying task
Date: Thu, 10 Dec 2026 14:37:15 +0100
Message-ID: <20261210134041.587130762@linuxfoundation.org>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

[ Upstream commit 0c93e25ef11a9dee43f6076bd1f09771dc2b167e ]

Moving a SCHED_DEADLINE task out of the class with sched_setscheduler(2)
after it stored TASK_DEAD in do_task_dead(), but before __schedule()
dequeued it, subtracts its bandwidth from the runqueue's this_bw twice.
this_bw then stays short until reboot: __sub_rq_bw() warns about the
underflow or about running_bw > this_bw, and GRUB reclaim for
SCHED_FLAG_RECLAIM tasks on that CPU is miscomputed.

The class change dequeues the still queued task with DEQUEUE_SAVE, which
removes its bandwidth from running_bw and this_bw. switched_from_dl()
then calls task_non_contending(), which, if the 0-lag time has passed,
removes it from this_bw again because the task is TASK_DEAD. That
removal is meant for the dying task's own DEQUEUE_SLEEP dequeue, which
has removed nothing before it.

Do the TASK_DEAD removal only on that dequeue path.

Reproduced under QEMU on x86_64 and riscv64 by moving exiting deadline
tasks to SCHED_OTHER in a loop; with this patch there is no warning.

Fixes: 8fd27231c330 ("sched/deadline: Track the "total rq utilization" too")
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Acked-by: Juri Lelli <juri.lelli@redhat.com>
Tested-by: Juri Lelli <juri.lelli@redhat.com>
Link: https://patch.msgid.link/20261025124657.836229-1-nickolai@csail.mit.edu
[ sashal: Replaced the upstream Boolean parameter check in task_non_contending() with dl_task(p). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/deadline.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 2da68de709135..4061d23104912 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -453,7 +453,7 @@ static void task_non_contending(struct sched_dl_entity *dl_se)
 			if (!dl_task(p) || READ_ONCE(p->__state) == TASK_DEAD) {
 				struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
 
-				if (READ_ONCE(p->__state) == TASK_DEAD)
+				if (dl_task(p) && READ_ONCE(p->__state) == TASK_DEAD)
 					sub_rq_bw(dl_se, &rq->dl);
 				raw_spin_lock(&dl_b->lock);
 				__dl_sub(dl_b, dl_se->dl_bw, dl_bw_cpus(task_cpu(p)));
-- 
2.53.0



