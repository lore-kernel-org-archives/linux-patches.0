Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434816;
	b=I81sfC7e5T15w5EAgEL5XEwiXQx4hY/qKCgD5H6lKyE1/8yTlhd6MIn7rVEYvbIHVKlf
	 0jInNf2wTLtiOeEq5iqCWMOFrDDYcS8XRYaviUIm4ykrERMJfwdL6z1dmLsZvUFO+qT5B
	 cYLtW4yCYnvdYtPrzsvsOsWCWWzRjWSZcsopYO//bEb0fwMk+KG4Do6SfOyHzOypj3Lyv
	 mZQtteMnnY6YhpgVaDD+OGUs1T7pvRo2r4R8WtlsCAMaLxBiBc/8IkkagrbCSkIl5RPxT
	 ZGubhLUn2sfFk/XkvX+NHHYlloIiaM7N19hLXiaGOwgi4sqO+uSQZSHYj33U07rf94Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p9BVk4voWYS3SVDT21sVxWbNclYUy5wcWaQkoiGMfSE=;
	b=XKeXxR8QW6N1Y6PRiHWHsOv+BrLzzaN6J2k6M6Z6xHmz0bM4h815JaV9URZJPj1cormm
	 GpXZfiPx2X4lzlX0AUZLnUoQKEFSwgHjyraMjM7muXX+yzN8f049G8tzCr6fSmmTOWoDS
	 ZGbuircY+8AGJIxO7bdvIh5lFSpPpphcBMkqlhe7Y0VXFhRX0TPCp07tFyReTrdciOHXg
	 BnYkK4Mo1BXRlzfNLknWP4XL9b1Hh9mKwBtmK9ieRbqQ7iHkb42e5ePII0EzJCHTfbWc/
	 gJVrBClQlaaeQgKbtj3SRN7zKw9gCPVTkeBSyIwoeLA+tvhu/LEQ92tGSsi89KwQ4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XqJIxcM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0984D606A31D;
	Wed, 16 Dec 2026 15:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XqJIxcM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D9281F00936;
	Wed, 16 Dec 2026 15:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434815;
	bh=p9BVk4voWYS3SVDT21sVxWbNclYUy5wcWaQkoiGMfSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XqJIxcM9SHR9Bj1oOq9PDoWAAI5A7mxcruezv4s0PACrl3XryhghCq1+H9BwVY6VL
	 o1EEoYiFmC7Tibg9LTUXXQZSUPFt970F1mkLSGo6aP2EuQ9YHrLO7oFQ15Zz+QAPCM
	 DlpYvWL+idicrGsJE0I2+okmAJG1BhLK1R9WONrA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuba Piecuch <jpiecuch@google.com>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0452/1124] sched_ext: Enforce SCX_CAP_BASE in core-sched task selection
Date: Wed, 16 Dec 2026 15:43:13 +0100
Message-ID: <20261216145353.770161118@linuxfoundation.org>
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

From: Kuba Piecuch <jpiecuch@google.com>

commit 06d89904f7bfe3f538f4386c5bdc4c8f9a27379e upstream.

Under CONFIG_EXT_SUB_SCHED, a sub-scheduler is only allowed to run tasks
on CPUs where it holds SCX_CAP_BASE (apart from migration-disabled tasks
and a task admitted as rq->scx.rescue.curr). The sched_ext dispatch path
enforces this via scx_task_can_stay_on_cpu() and scx_rescuee().

However, ext_sched_class leaves .task_is_throttled NULL. Under
CONFIG_SCHED_CORE, pick_next_task() calls sched_core_find() on sibling
runqueues and sched_core_balance() calls try_steal_cookie() across CPUs,
both of which select directly from rq->core_tree and rely on
sched_task_is_throttled() to filter ineligible tasks before bypassing
pick_task_scx(). With .task_is_throttled unset, a sub-scheduler task
sharing a core-scheduling cookie with a sibling can be picked by
sched_core_find() or stolen by try_steal_cookie() onto a CPU where its
sub-scheduler lacks SCX_CAP_BASE, running without ops.dispatch() and
bypassing sub-scheduler CPU isolation.

Implement task_is_throttled_scx() under CONFIG_SCHED_CORE, returning true
when !scx_task_can_stay_on_cpu(rq, p) && p != scx_rescuee(rq), and wire
it to ext_sched_class.task_is_throttled. Both callers hold cpu_rq(cpu)'s
lock, and scx_task_can_stay_on_cpu() already fast-paths !scx_has_subs()
(and CONFIG_EXT_SUB_SCHED=n), allows local migration-disabled tasks, and
resolves bypass via scx_exec_sched().

Fixes: 46a85ae6fe5b ("sched_ext: Tie cpu occupancy to SCX_CAP_BASE through the task slice")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -3698,6 +3698,13 @@ bool scx_prio_less(const struct task_str
 
 	return time_after(a->scx.runnable_at, b->scx.runnable_at);
 }
+
+static int task_is_throttled_scx(struct task_struct *p, int cpu)
+{
+	struct rq *rq = cpu_rq(cpu);
+
+	return !scx_task_can_stay_on_cpu(rq, p) && p != scx_rescuee(rq);
+}
 #endif	/* CONFIG_SCHED_CORE */
 
 static int select_task_rq_scx(struct task_struct *p, int prev_cpu, int wake_flags)
@@ -5320,6 +5327,10 @@ DEFINE_SCHED_CLASS(ext) = {
 
 	.update_curr		= update_curr_scx,
 
+#ifdef CONFIG_SCHED_CORE
+	.task_is_throttled	= task_is_throttled_scx,
+#endif
+
 #ifdef CONFIG_UCLAMP_TASK
 	.uclamp_enabled		= 1,
 #endif


