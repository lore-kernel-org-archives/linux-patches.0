Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440246;
	b=aMfYtXZJiNTxDuWfv/fqe9+4r30ngmBSR7pTgiBnZxvpfbbFiZf2v6nfXcl0PDaCKuee
	 0YfAt/IPUwIsSskyWUsfUUsOqCIA0jZbeI5/qGkSC2RY1foMQ+SQGcPJrIQDT/SF5B+3b
	 xR9lM17meCSo79VfhgG0g8XfRW6n7VDY+w+J3sANN6T9YRA0/uXBOV+VJ9mJV4Po1wn8g
	 BDRULNpS5bu83PazEYjvDvFp2X5vFgHn04yhoQ1Pr2NbdpPDrywIdD5mV4u6Wisfo4LzW
	 U1i5bEJJdsXVDio+xqplOpOfiTT8zURtFKRrOefou5F1+yOCZFvZpIEtdonOrBMVyuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Fd/8Bz10RYVmLVdCAhgkqbqldkVhtHwpWpbuiAhadqw=;
	b=qCaiTIZsjrdPbu5bGl8pjMaUzB16MHvg8WoQmI4rz12f4Jvzy0LfFWqBWqxihaiOrWo1
	 WastFFOhPDKKsd/pCR0ZuhobaqKLTA9tWV89VxFxvfJRqEsh7qgzN3XrcofyvofiIEcG/
	 PcDWU5oyH7eRs3ZYfpxQgqro7PKsNqI7ggaJazpHZsJFImY9oAjf9KF+kcNKw+xs/KOuk
	 OdrXpaLS55xJan4loa8S6DmF3n1CWhX9A2UBCHXysZZgPJ0EctKvOuy/vU/lyWpreDQVK
	 TbhrQ7ftKuVB7kKeje8p+4T2/lEaDNULLEZ8Bc0tEjvZCRIJTKEZlesMIeYBrtax1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DLrJwiPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 777DA606A326;
	Wed, 16 Dec 2026 16:57:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DLrJwiPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CD861F01565;
	Wed, 16 Dec 2026 16:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440246;
	bh=Fd/8Bz10RYVmLVdCAhgkqbqldkVhtHwpWpbuiAhadqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DLrJwiPH5X6H2g6afBaOLcEdRYug4XSO/eLd+nGwsdnYWuRnv4U2s2B71996LDvjU
	 6Ev5lvsreLfn3lVH7TfJPoQ9YK43ATG8fYsmT4V+75zzW5zgYFWa0B92vjRWVdNsfO
	 mwqKIQyWM5ZoW+/MT17tTISUGzshZrvyG2tX8ayw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"hang.zhengyang1010@gmail.com, stable@vger.kernel.org, tj@kernel.org, jserv@ccns.ncku.edu.tw, chia7712@gmail.com, Cheng-Yang Chou" <cheng-yang.chou@linux.dev>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Subject: [PATCH 6.18 984/986] sched_ext: Dont enable or disable a task being forked on class changes
Date: Wed, 16 Dec 2026 15:54:03 +0100
Message-ID: <20261216145352.586355000@linuxfoundation.org>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

commit 8c8dc4ec717f2ec7cb883b691f67c715e7d2b02a upstream.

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
[ chengyang: 6.18 has no sub-scheduler re-homing, and its root enable
  inits tasks before any can switch to ext; reword the comment for that ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext.c |   42 ++++++++++++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 12 deletions(-)

--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -3087,21 +3087,23 @@ int scx_fork(struct task_struct *p)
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
 			scx_enable_task(p);
-			task_rq_unlock(rq, p, &rf);
-		}
+		task_rq_unlock(rq, p, &rf);
 	}
 
 	raw_spin_lock_irq(&scx_tasks_lock);
@@ -3180,7 +3182,14 @@ static void switching_to_scx(struct rq *
 {
 	struct scx_sched *sch = scx_root;
 
-	scx_enable_task(p);
+	/*
+	 * A task being forked is %INIT until scx_post_fork(), which enables it
+	 * if it is on the ext class by then. Enabling it here as well would
+	 * call ops.enable() twice. Root enable inits all other tasks before any
+	 * task can switch to the ext class, so no other task can be %INIT here.
+	 */
+	if (scx_get_task_state(p) != SCX_TASK_INIT)
+		scx_enable_task(p);
 
 	/*
 	 * set_cpus_allowed_scx() is not called while @p is associated with a
@@ -3193,6 +3202,15 @@ static void switching_to_scx(struct rq *
 
 static void switched_from_scx(struct rq *rq, struct task_struct *p)
 {
+	/*
+	 * %INIT means @p is being forked and hasn't been enabled.
+	 * scx_disable_task() would WARN and call ops.disable() without a
+	 * matching ops.enable(). scx_post_fork() will find @p off the ext class
+	 * and leave it %READY.
+	 */
+	if (scx_get_task_state(p) == SCX_TASK_INIT)
+		return;
+
 	scx_disable_task(p);
 }
 


