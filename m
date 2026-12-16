Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436587;
	b=3puGy/JsnPiUkiuUyiX+H3v72zb0Wnz7yhOwAsPznnhq9EkNccxhEN24B6hM96IV2rHe
	 rlNYJ6hnwm4WaRVdFwZ2dK8VbYRM/m63uYbIdVBMgRWhEhmn+qqwL8bcRXbH8a2kz663l
	 vdrW4ODNqHfbuVLNr1ynznP4mVQrBP1ostizetjY2fay6kylQhjfhEsYZ0juqlD7uZie1
	 qr8jS9eqsZ4/wUgynrT8/E45JFtzfxhG3ZMpQGqn5TsuuSJvs7KlvZFqdP85+c9nDByBn
	 HAplLgCI2Vx9ghV3Upy9ok6jMdF3f/c4FAe4vcFw1J2RQGKjZK9kIQPdfslsaOndxVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436587;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kyg38uA/icDYNG/8NFu78ZtEGYCwHDS6gKa4LgpCiEQ=;
	b=BuMfM96POQ5ycLzNLLmAJ2Yj02GOsZGUgx8DKKut9GQjLoRR5QknPYwVrx4CSoxtYi3h
	 X2JI/hKztwq9JJwluOYcYqPSSkTcPbgbzZrvUKMr1WsKBAMEUTdZ2Eahu4nx8XjxYFn+P
	 GlgGXWKN0F1LMJ5RnPZzkgN1IjW+Gk6C60HvsI3k5vB+MMkq5On91Nrlhs6PWIalhDYio
	 G6JghlvSVOBdj3+p0WifYUJhW0aNPMJLkOu346FQUVNwCxUfQYJ2HJ4RseSs5GWsYtGPA
	 S3C1URDguCn1JLRen39FBpXnyVVI/bcmpoP24mKdYuCTc7zjX5aQNwUtSu3fIsKd8rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdZ9tFwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7C9606A683;
	Wed, 16 Dec 2026 15:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xdZ9tFwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8E891F01562;
	Wed, 16 Dec 2026 15:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436587;
	bh=Kyg38uA/icDYNG/8NFu78ZtEGYCwHDS6gKa4LgpCiEQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xdZ9tFwfkcGUE6VfxJxSt8QOVjeA9I2drLTVMmRzMAITBIJIjitH2JPRuYYE/ear9
	 xh6RTCyNepMxOlxHcvIsp14Si/g5lWVOCj+rdPwtF4Xcq1pmRuVX8OzWCbNrCpWSfX
	 mp9uTtmUUM9t2R6iA4BPJwt3inb13BI7FEFo/k8Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1072/1124] sched_ext: Dont enable or disable a task being forked on class changes
Date: Wed, 16 Dec 2026 15:53:33 +0100
Message-ID: <20261216145409.651918241@linuxfoundation.org>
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

[ Upstream commit 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a ]

A new task is visible by PID before scx_post_fork() runs and stays in
SCX_TASK_INIT until then. If another task moves it to or off the ext
class with sched_setscheduler() in that window, switching_to_scx()
enables it or switched_from_scx() disables it, and scx_post_fork() then
makes its own transition. ops.enable() runs twice, or ops.disable() runs
for a task that was never enabled, and the state check warns:

  [    8.241338] sched_ext: Invalid task state transition 0x4000000 -> 0x8000000 for scxfk[266]

Leave such a task to scx_post_fork() in both callbacks, and make
scx_post_fork() set READY and check the class under the rq lock that
the callbacks hold.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Omitted the separate scx_reset_task_fields() call because scx_disable_task() already calls it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |   50 ++++++++++++++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 17 deletions(-)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4424,21 +4424,23 @@ int scx_fork(struct task_struct *p, stru
 void scx_post_fork(struct task_struct *p)
 {
 	if (scx_init_task_enabled) {
-		scx_set_task_state(p, SCX_TASK_READY);
+		struct rq_flags rf;
+		struct rq *rq;
 
 		/*
-		 * Enable the task immediately if it's running on sched_ext.
-		 * Otherwise, it'll be enabled in switching_to_scx() if and
-		 * when it's ever configured to run with a SCHED_EXT policy.
+		 * Enable @p now if it is on the ext class. Otherwise,
+		 * switching_to_scx() enables it if it ever switches over.
+		 *
+		 * A class switch before this point leaves enabling @p to us.
+		 * Set %READY and test the class under the rq lock it holds, so
+		 * that it can't run between the two and enable @p twice or not
+		 * at all.
 		 */
-		if (p->sched_class == &ext_sched_class) {
-			struct rq_flags rf;
-			struct rq *rq;
-
-			rq = task_rq_lock(p, &rf);
+		rq = task_rq_lock(p, &rf);
+		scx_set_task_state(p, SCX_TASK_READY);
+		if (p->sched_class == &ext_sched_class)
 			scx_enable_task(scx_task_sched(p), p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	scoped_guard(raw_spinlock_irq, &scx_tasks_lock) {
@@ -4575,7 +4577,15 @@ static void switching_to_scx(struct rq *
 	if (task_dead_and_done(p))
 		return;
 
-	scx_enable_task(sch, p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable and re-homing take other tasks
+	 * through %INIT without dropping the rq lock, so no other task can be
+	 * %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(sch, p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -4588,6 +4598,8 @@ static void switching_to_scx(struct rq *
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	u32 state;
+
 	/*
 	 * A class change of the running task: sched_change_begin() put @p with
 	 * no successor, which leaves rq->scx.sched set.
@@ -4604,11 +4616,15 @@ static void switched_from_scx(struct rq
 	 * parent's own teardown). There is nothing to disable; calling
 	 * scx_disable_task() would WARN on the non-%ENABLED state and trigger a
 	 * NONE -> READY validation failure.
-	 */
-	if (scx_get_task_state(p) == SCX_TASK_NONE)
-		return;
-
-	scx_disable_task(scx_task_sched(p), p);
+	 *
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 */
+	state = scx_get_task_state(p);
+	if (state != SCX_TASK_NONE && state != SCX_TASK_INIT)
+		scx_disable_task(scx_task_sched(p), p);
 }
 
 static void switched_to_scx(struct rq *rq, struct task_struct *p) {}


