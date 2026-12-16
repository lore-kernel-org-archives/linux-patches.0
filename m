Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438622;
	b=WYwO8gdgI8mmJqfzM/GT5E6bH4HJUVIqQWsMmsFbTEM0HQVtvmbEs8dRvPlfddG0tros
	 F+DjgBJsfvE1rvME+9UFpOBq0cFTlvsVFbaREjbyCmyTlYagYt8MpGDbLVyHcD1tSqbeU
	 nqhilJD02EtDqMGwuxaDeuyMWnJukzRrFh57FcgPdpRHRAdgEXkXNEYK6Wg6KiC8kCjaw
	 SykWsDfHX6shQQMrma34+4k5xNdYCSjMPPcQPh1RY0eVWiUuAY8srDZdV3Qw8HS9J921v
	 c99Fj7xiYPgtMgMFpFn5N+Z1iGkXoleAATtQzwgmHxl9AHGor/MlljAUT7Mqct4Sb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3/NSCRujGmEpg7HOinYtRdHeS02e70fEue+d5rslk+4=;
	b=S5KHlZHZUF7xm19Lc0txAyxo30IajI+YWdfdaD5GjtnoaekNZxa97ikoLUvO5rXoap3q
	 avSvGB4FEr401P4tVFynybu3E5tRkn+IccVWMMIvfjrB3vw/UBNtFLPBkPOvFIATjInFy
	 dEDWrnIOicNLicQBKQXMJpirGWndNH/TBgeuHd0zmgPdFdipb7PkztGL3kR6G1JqO2yDC
	 OGg41T1xwEhT27Sgq4x5KmLVaeN1iKvW7sLC2KR3oik23mFVaVAUNhVgh4NTzBT24EJz+
	 ZWzPEO+kb/wADe874eMbxauJ97WaRVyfaeWnRGlr9dlfjrML1soCl2cacFGZbbUTTyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJl8iBju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD86606A321;
	Wed, 16 Dec 2026 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dJl8iBju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C47F1F01562;
	Wed, 16 Dec 2026 16:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438622;
	bh=3/NSCRujGmEpg7HOinYtRdHeS02e70fEue+d5rslk+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dJl8iBjuBXXWrg6haaPY1IvDFLIfar+gB07EdNkQu3THvv8V7oAr+ZKvwyy9NLOwi
	 L/F60rlGo+DkSI0d+hWnNCO+1IA7d69utDyF1Is+pcEKfCYqf1yQueiwJv+pG/lzfv
	 PiYuCcrRVjHrc2af//m4taFTmtolFH6vKXotLd9c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 6.18 391/986] sched/core: Pass ENQUEUE_RQ_SELECTED on initial enqueue
Date: Wed, 16 Dec 2026 15:44:10 +0100
Message-ID: <20261216145338.560144268@linuxfoundation.org>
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
@@ -4820,6 +4820,7 @@ void wake_up_new_task(struct task_struct
 	struct rq_flags rf;
 	struct rq *rq;
 	int wake_flags = WF_FORK;
+	int en_flags = ENQUEUE_NOCLOCK | ENQUEUE_INITIAL;
 
 	raw_spin_lock_irqsave(&p->pi_lock, rf.flags);
 	WRITE_ONCE(p->__state, TASK_RUNNING);
@@ -4834,11 +4835,13 @@ void wake_up_new_task(struct task_struct
 	p->recent_used_cpu = task_cpu(p);
 	rseq_migrate(p);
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


