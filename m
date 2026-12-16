Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433155;
	b=dV2Z3xTI9P5vmJqebOR+6B+NxL2QwAcM4MDNWyYfXgM1MlnisS0EobK4rFZEUJrNpqI8
	 b3bxEs3C3cPWQzRhWwnhJpLiqHwc3HdpCALsLLShPK+HZGzt9YptHSp6S1cH9fdv5p7GF
	 1CnJ/STbkwTncsX6aOwmQHjgriOFB7Ma4w54Pbueyv+ttZNR6uEQ6BZ/i0yjEgEnFmhKI
	 h19mXffXzqz5vOh7NYNvgAMbkX8YnxDZqsGN4z9FX2947rRnA7CcctrwyqXSzrSZzBF4M
	 ekEmbxuhK+M3pieSBtySDe8ZNIXzoS4Xr807O0y6Ornmw4/i3m+r+eqjwswtevOFD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bgv+TMOZyjnOna6LtJpOZfgOhMC2p/Kp58ohW8/k+ko=;
	b=PBxCoKC2bMqCsJ6l88rVLjvCJSPJAnr03P4pgYJ2vvkeV+3VqeZN57FRAN2NUzZSjJiI
	 n9ZyjZmipl7Xa1N3udR4poLGu53uQfPb9vL6UFCtrFx6gUs0zpIMu48jbLZJaP29hYz/v
	 cswUGd9Pn4m0NQeAVXF437svQeTsXT2oI8xBCuiGZM7elVSTx7czcjq0N/uO7VJOUoXb0
	 isivvn6YeSCpcZAaRAiaGyxtm6Q/5i52Jhj+vIv+YbvblxAc2p6KTkksHWuDkEH34kgkr
	 MPjrIcT1VX/3x2T52y+wv1mC0K09EhQMJ1nv9FqrgEC2S65EhTmTklq5H6RsShIKjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HeBCM6a6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF244606A322;
	Wed, 16 Dec 2026 14:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HeBCM6a6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F16D1F00936;
	Wed, 16 Dec 2026 14:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433155;
	bh=bgv+TMOZyjnOna6LtJpOZfgOhMC2p/Kp58ohW8/k+ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HeBCM6a69prTpBm562vYWBwoIpTP527MV736U5VpgCxHnfIq/lODYmv0SVrv9R763
	 c+UYw0KK0RXhhS79nTS0T3B7mrB2R0fVRysOtUhRZI+D/xPG7Yv0fTQbbXtsQ8+BFm
	 eSsLN0eKYyeMZzxC3enBa3yOlyWlul44ZD6WPazE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Mihail Mihov <mihovmihailp@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0103/1124] sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick
Date: Wed, 16 Dec 2026 15:37:24 +0100
Message-ID: <20261216145345.205184965@linuxfoundation.org>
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

From: K Prateek Nayak <kprateek.nayak@amd.com>

[ Upstream commit ff8007b7c4a1c44253b9768ad665192e34254a63 ]

Prior to the introduction of flat cgroup pick, each cfs_rq with queued
entity used to track the zero_vruntime at the force idle sequence. This
information at common cgroup ancestor was used to select core-wide pick
amongst the fair tasks.

With flattened pick, all the vruntime tracking is done exclusively at
the root cfs_rq which should be the only entity tracking the
zero_vruntime_fi to drive preemption / core-wide pick.

Rename se_fi_update() to cfs_rq_fi_update() which now updates the
rq->cfs.zero_vruntime_fi. Rest of the core-wide pick already uses
rq->cfs for all the decisions.

During the conversion to flattened pick, the zero_vruntime_fi update in
cfs_prio_less() was lost. Re-introduce it since cfs_prio_less() can be
called during from task enqueue path when a new task is queued onto the
rbtree via:

  rb_sched_core_less()
    __sched_core_less()
      prio_less()
        __prio_less()
          cfs_prio_less()

The first enqueue to an idle CPU must ensure the zero_vruntime_fi is
reflected correctly in case the wakeup / migration doesn't preempt the
core-wide pick readily.

Following are tail latency results from cyclictest with these changes:

o i7-1185G7 (4C/8T) (PREEMPT_LAZY, HZ=300) credits to Mihail:

  kernel              no cookie  cookie
  v7.4-rc3            53         3290
  v7.4-rc3 + patch    53         54

o 4th Generation AMD EPYC (PREEMPT_LAZY, HZ=250, HRTICK):

  kernel              no cookie cookie
  v7.4-rc6            63        3160
  v7.4-rc6 + patch    63        64

Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Closes: https://lore.kernel.org/lkml/avt_mdiPQ5gwAisa@lima-fedora/
Debugged-by: Mihail Mihov <mihovmihailp@gmail.com>
Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Tested-by: Mihail Mihov <mihovmihailp@gmail.com>
Link: https://patch.msgid.link/62eceff0-a653-4511-b87a-6df547c78ef5@amd.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/fair.c | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 178aeeaae6dc6..71877f750fa87 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -15288,32 +15288,23 @@ static inline void task_tick_core(struct rq *rq, struct task_struct *curr)
  */
 
 /*
- * se_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
+ * cfs_rq_fi_update - Update the cfs_rq->zero_vruntime_fi in a CFS hierarchy if needed.
  */
-static void se_fi_update(const struct sched_entity *se, unsigned int fi_seq,
-			 bool forceidle)
+static void cfs_rq_fi_update(struct cfs_rq *cfs_rq, unsigned int fi_seq, bool forceidle)
 {
-	for_each_sched_entity(se) {
-		struct cfs_rq *cfs_rq = cfs_rq_of(se);
-
-		if (forceidle) {
-			if (cfs_rq->forceidle_seq == fi_seq)
-				break;
-			cfs_rq->forceidle_seq = fi_seq;
-		}
+	if (forceidle && cfs_rq->forceidle_seq == fi_seq)
+		return;
 
-		cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
-	}
+	cfs_rq->forceidle_seq = fi_seq;
+	cfs_rq->zero_vruntime_fi = cfs_rq->zero_vruntime;
 }
 
 void task_vruntime_update(struct rq *rq, struct task_struct *p, bool in_fi)
 {
-	struct sched_entity *se = &p->se;
-
 	if (p->sched_class != &fair_sched_class)
 		return;
 
-	se_fi_update(se, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(&rq->cfs, rq->core->core_forceidle_seq, in_fi);
 }
 
 bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
@@ -15331,10 +15322,13 @@ bool cfs_prio_less(const struct task_struct *a, const struct task_struct *b,
 	cfs_rqa = &task_rq(a)->cfs;
 	cfs_rqb = &task_rq(b)->cfs;
 
+	cfs_rq_fi_update(cfs_rqa, rq->core->core_forceidle_seq, in_fi);
+	cfs_rq_fi_update(cfs_rqb, rq->core->core_forceidle_seq, in_fi);
+
 	/*
 	 * Find delta after normalizing se's vruntime with its cfs_rq's
 	 * zero_vruntime_fi, which would have been updated in prior calls
-	 * to se_fi_update().
+	 * to cfs_rq_fi_update().
 	 */
 	delta = vruntime_op(sea->vruntime, "-", seb->vruntime) +
 		vruntime_op(cfs_rqb->zero_vruntime_fi, "-", cfs_rqa->zero_vruntime_fi);
-- 
2.53.0



