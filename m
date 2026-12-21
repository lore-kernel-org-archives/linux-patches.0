Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868518;
	b=2d+AfZ2GQ7Bp/JQ2RMlzBnaLsUUdfnFaU9arVtU9r0CK+UM+LLx6my5glsZ22T1GaJFW
	 Nk7nF3aiAQfHwHqn6DcPZIw5sRyi9Byaj1FM2ww0+wt5sapivPjurtrCHw7Le7ME23c6Q
	 pQINjJ/SdKVshIwnF1BZJ1uHHfMI1TRPb8vY0hu5HRkX7kE0i7YfcctuwASYwNgHUGkCQ
	 rc6XXihtvypJGbbuLoHSJN9i/ara2GuMO+DyQ6i5W0nkUqKgLTExmXM+ppkWwCs+I6ROZ
	 RmJSgDvl4fuZwMhlZHLrO6RIeQYjTrFm5OXBl3pj5rVarZvTLMtkTW80SN9GrzD0/iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qEIScxCu3MEn33CGn1fq+4HLDnc9M2IyzGWk7rAV0iU=;
	b=Mcq8cbMiz1l22HG50/60ZQ/NVtbPOddJA8APs6HuAr4H1AUoNPpjFevcnDYACsFf+Kfn
	 Z77Xx/tfYGgpJ78zQmwe2iotGvgH2ot3vYfTKGjektFDAvF2eOdPy+EIWU7fFgr3pOHJs
	 i1aiZOhws8CM+uZgixScrcgPwhIjR+87yOyUnv0YWhOcxWYu8C9eft5kJvvSSyhwxng4a
	 GkLW4PMUkNpv6rnIJAUDISwRkdQmMueZUvFLr8rohdKhY2qwdwc3HCKyxyrFsXpTeRC5j
	 LSHmNtsNJGMAW5qBOI2E2QjFRkzfi2TlAKMCEpyKoWdDp1J59wYvcatVRL+zxmMwN/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e6At8ReH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC6E606A334;
	Mon, 21 Dec 2026 15:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e6At8ReH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4371F000D9;
	Mon, 21 Dec 2026 15:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868518;
	bh=qEIScxCu3MEn33CGn1fq+4HLDnc9M2IyzGWk7rAV0iU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e6At8ReHzHUuQHMF2Vv4v5+rajbRjLb3aalvIOjp2iLos+c07IQR95O+UQ+DgWMWd
	 tIv0ZUUDumDvUCSaHTfFVOl3ITiboYjcloESDaUCDkfltR5u+IberqWd1Xf8rL2+jJ
	 AJ7BtWWKkXELYR2/5nKDq6ly2gTMRJozP45wDLmg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 006/359] sched_ext: Dont enable a task twice when it migrates during fork
Date: Mon, 21 Dec 2026 16:48:26 +0100
Message-ID: <20261221155106.151325597@linuxfoundation.org>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

commit c65f28c86c4b80643df67e5835c2f6fc3e9dbefa upstream.

A cgroup.procs write can migrate a new task between cgroup_post_fork()
and scx_post_fork(), while it is still in SCX_TASK_INIT. If the new
cgroup belongs to another scheduler, scx_rehome_task() sets the task
READY there and, on the ext class, enables it. scx_post_fork() then does
the same again, so ops.enable() runs twice, or the state check warns
about READY -> READY.

Leave such a task at INIT in scx_rehome_task() and let scx_post_fork()
finish it under the rq lock, as the previous patch made it do.

Fixes: bf9dee58ab56 ("sched_ext: Re-home tasks on cgroup migration")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ chengyang: context only, 7.3's scx_rehome_task() takes the
  sched_change guard without scx_prepare_task_sched_change() ]
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext/ext.c |  8 ++++----
 kernel/sched/ext/sub.c | 27 ++++++++++++++++++++-------
 2 files changed, 24 insertions(+), 11 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index b1114d6403fa6..4bb8c5b48e67b 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -4431,10 +4431,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8321a79d7d00e..43cd69bd2f835 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1467,24 +1467,37 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 		scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
-- 
2.53.0



