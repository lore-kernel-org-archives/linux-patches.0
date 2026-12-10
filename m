Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917472;
	b=X/3wXdmcjDAFefVWPvpN0KFZCd28MmBZpfZLQ2bbFDbiPvFM3GmR+LlPiVnOKBH2qjoT
	 vDVPKfU2p3MBvnSmaxIApcSaVbLutiI34qTaXCunTrVCCg0d4Q2aNQSQursNU9wAq505+
	 HQDjXY2pBQPi0JyrZrZByaBbY56gmf5sOMzZTmjkOIFl5vOVTJWWPBu8PYNZ+Hl/XA4Zj
	 QBwm+jKqlKS/MctDVC43TZ21EsBfenj037vNlyMoVxzeRTqroFTngnmzSSsykeY/xtnix
	 jYrEipoB0aWKr7zHA/l1wLjmAb0Mfv3SiM1DBHz+lFUcKb6ezG2bBOeHNv8SAF768lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kzrl/YkfNPn2f1ZsRXBUJ/HrMllpSZyz4Ck9gGVrGhI=;
	b=YL2g7ogyZPMt71P3++omWiegxR2dFWsny4WH1r+x+diyoTtATSbxD16VfVtAu8Awnez7
	 Pn51Niu6nmDYraD3vSgV+LiDzTypp7DBn06R+GC/pXjStGggYEqMaW0zqu2FV/5+zHOdx
	 6e7fc6cCSDeIav6vtyUS17Ekcm390gn+dfG7sSCjOqSxDBLNAxbKtDq9Lvowq4xmIPf2R
	 OZ4DqpFBq2tevXEfmBbau4g2PGP+9kqxxZl54FRAXWblb23cIlTG/+Dla3WD7b/DVidMv
	 ca7S9jgrMs2svffR/QV4NLJp6gwjmQm5GlaN1VSQkvEZOMWan9v0kSEMa8KkVM4ByFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VloqBB5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1066606A31A;
	Thu, 10 Dec 2026 15:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VloqBB5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0163C1F0092B;
	Thu, 10 Dec 2026 15:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917472;
	bh=kzrl/YkfNPn2f1ZsRXBUJ/HrMllpSZyz4Ck9gGVrGhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VloqBB5w9Tj+wlcKhQ6fj9ycuT3Fsvn6Xt9ZGYgfoVk6tr21WPkBLoGPzdRZ0dGBi
	 GwxnFKDw5rMKeMc56Y5BJJxOde5u9ni9Rxu+tzDex3uoneLoYgoJpNy3iY0lt+FjIk
	 M2Td8E5aiDMh7Mx5jL5yKGkNT6MOmeyK3hwA9aaw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 243/443] sched/deadline: Fix this_bw on class change of a dying task
Date: Thu, 10 Dec 2026 14:37:26 +0100
Message-ID: <20261210134026.585799145@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the one-line TASK_DEAD fix to this tree's task_non_contending(p), which has no dl_task parameter, by using dl_task(p) && in the guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/deadline.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 972a5e728c10e..558ffaeab36de 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -429,7 +429,7 @@ static void task_non_contending(struct task_struct *p)
 		if (!dl_task(p) || READ_ONCE(p->__state) == TASK_DEAD) {
 			struct dl_bw *dl_b = dl_bw_of(task_cpu(p));
 
-			if (READ_ONCE(p->__state) == TASK_DEAD)
+			if (dl_task(p) && READ_ONCE(p->__state) == TASK_DEAD)
 				sub_rq_bw(&p->dl, &rq->dl);
 			raw_spin_lock(&dl_b->lock);
 			__dl_sub(dl_b, p->dl.dl_bw, dl_bw_cpus(task_cpu(p)));
-- 
2.53.0



