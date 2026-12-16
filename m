Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434724;
	b=I13wnNLCdJespsbrcnhuFK3UW2cFqaNUGeVTrLW5dWIggaIP0oTccL09ZxAgcTQ+SXTR
	 +CXMRPPChUUQfgP4dMQpoH+VGAYOqqz7CbVI+h7LUWtAtFd93bJaGuGois6eSVmwCxTK8
	 JRe62RXrrNyr+XLYMlUIITswYSlepbcTLIeLpds6H9qM7YVn5gDn94bMRgXL5U/4bDG9H
	 rNAnBURwkrhpS7ls0VBXG/ZVc77BVFFSuH70a126yshFdeDjYOxrK7p0xWKBlm42bnngN
	 bV8mR5zCgHDAkdr1QNXLTDoWbxSdpK/+nmRttu5UTJNkit+mqOitw/sPySQUsG81dgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q/4QoUOjosgD4hDR6Fa79+R3c1Yo0GgewWFx+XhJOSQ=;
	b=aeOVgiQOpWxzdVjepRuAJa81tAY19XOj+YNyh8bghIZnwoykRbWQnVoWyqAzshvuT9wH
	 3vE1SytFX/xFegkWCGBuJ3sttWBKHGcaz73Vc9E8iJhAFZDPQFOLjQWMIp3qJTj8XYKRI
	 WDkvEMgpzOf7DT5gmZ6g3zXW/8Vl6+9TZLBLv6nUe0ijiddfVgqZ5/m7X/mh8guihyxQp
	 xSWyoh/fvMDhzdGvYzb20zSo1s/ZQvrCfTSpE5EpThBCOuB57QWYdr2XPjiG+cke7sqOX
	 HVeYZYNb2zA2+sanqegmS8FHP8hBT+AX1va526ggGBzYJfMk80mQZAV42ihHPCXgi9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lfRNwYHM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B479606A31D;
	Wed, 16 Dec 2026 15:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lfRNwYHM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9D051F00936;
	Wed, 16 Dec 2026 15:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434724;
	bh=Q/4QoUOjosgD4hDR6Fa79+R3c1Yo0GgewWFx+XhJOSQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lfRNwYHMTPPIJ1K0lbfAORdYwIboJzs5zJt7UWx4FL+qdRmUfqmUpoImtnwY0rTjB
	 tHlWjQo2/sTTxRLGzoSE+iJafHQeg0VUEbzS8+dDzuRa7Y3aywpnj3CH/E4MsCVOM+
	 alSdok1vfP5HkBymL2NUciuUDPkw2YM1zGJZrQck=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 0445/1124] sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue
Date: Wed, 16 Dec 2026 15:43:06 +0100
Message-ID: <20261216145353.588825469@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

commit 2f7928516314f37d7cb334675656b4412edc8be3 upstream.

select_task_rq() sets WF_RQ_SELECTED and ttwu_do_activate() maps it to
ENQUEUE_RQ_SELECTED so enqueue_task_scx() knows whether ops.select_cpu()
ran. wake_up_new_task() also calls select_task_rq() but activates the
new task without the flag, so on the fork path ops.enqueue() never sees
SCX_ENQ_CPU_SELECTED and SCX_EV_SELECT_CPU_FALLBACK never counts a
fork-path fallback: a misbehaving select_cpu() leaves no trace in the
counters, and schedulers testing SCX_ENQ_CPU_SELECTED run a redundant
select_cpu_dfl() on tasks select_cpu() already placed.

Set ENQUEUE_RQ_SELECTED on the initial enqueue when select_task_rq() was
called, matching the wakeup path. Only sched_ext consumes the flag.

Fixes: 9b671793c7d9 ("sched_ext, scx_qmap: Add and use SCX_ENQ_CPU_SELECTED")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/core.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -4980,6 +4980,7 @@ void wake_up_new_task(struct task_struct
 	struct rq_flags rf;
 	struct rq *rq;
 	int wake_flags = WF_FORK;
+	int en_flags = ENQUEUE_NOCLOCK | ENQUEUE_INITIAL;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
 	WRITE_ONCE(p->__state, TASK_RUNNING);
@@ -4993,11 +4994,13 @@ void wake_up_new_task(struct task_struct
 	 */
 	p->recent_used_cpu = task_cpu(p);
 	__set_task_cpu(p, select_task_rq(p, task_cpu(p), &wake_flags));
+	if (wake_flags & WF_RQ_SELECTED)
+		en_flags |= ENQUEUE_RQ_SELECTED;
 	rq = __task_rq_lock(p, &rf);
 	update_rq_clock(rq);
 	post_init_entity_util_avg(p);
 
-	activate_task(rq, p, ENQUEUE_NOCLOCK | ENQUEUE_INITIAL);
+	activate_task(rq, p, en_flags);
 	trace_sched_wakeup_new(p);
 	wakeup_preempt(rq, p, wake_flags);
 	if (p->sched_class->task_woken) {


