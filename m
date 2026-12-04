Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382156;
	b=gCjPtMII06u3Vq1yyzUvySG5x0Oa6dNOeP2g18081E5N1tNIw/82o24hyu75BmxZE3li
	 LcJZZ9SlGTNKShBWPslpvxu+z0rP+sGN36A05XCJEZDNt+u/505MD6nYnJ0s4Rj3coPWU
	 zW+qCtTCD2Z8EbEt6IlYsGVfr1kiZNMgwSuRn2uRL3ybCaPk3QADFlmJSN3ZIo3f5CF2k
	 6oMiVYXiqdLU/xPb6sq8zANZ77x7dUhOEPFXSDK9qDrUgcsEJH2z+O/mrk+pDg0pDDahf
	 9style5IHH0VLfQX1nwsM+diQOhl+tcxQ3OpbFAfImdIG9eYl2wITuxJFeh3ApjwtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JRdJ4pvNLbPoohFnK6sdo68RHPIctAgCMZYLbjzaByQ=;
	b=oJ+Fr54WDild//gNlUxVHcAWCSidrq6QyVEHfd05CohCSX27Ra2v9nHhc05Gv8X+OR1z
	 3eZC9695t/mEFzfht3KirIbJ7nSaovuedlxNLc6v30lJTpOwvB6Bgj0b+MNXCgzAP1ZUD
	 bFKrcPtXI3nwpDyre0x7NaFN7xI/OTwTFbLdPZfzneZt4Pz6hZLPzFFHENHZP6EqE6Am4
	 8mYsx/rk8Emv94SZXKLwEdZ2gw7rOOXz15KIhulrQI/MUWVozfms8gZmt83N+QyJvCUas
	 pbhm5ncz9mBcIbjFKi0kPXp8WLah4V2h69NOZhZgAuLFq/22SzNYultoUvDGIZtBLFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhjAs3sb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF68606A32F;
	Fri,  4 Dec 2026 11:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KhjAs3sb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F091F00931;
	Fri,  4 Dec 2026 11:02:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382156;
	bh=JRdJ4pvNLbPoohFnK6sdo68RHPIctAgCMZYLbjzaByQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KhjAs3sb2Xlm2q0eDXD09oPOsIH2lBvZjMj5UUtHOjDwgBCVpquCj4Y53q/8eb8NR
	 J1533uMoUQHklpkVHQYp+g+ENk22c9NA8/nhZmkAZk55Qdmz+L+ak/avuWh63dggZv
	 b/AadiOk+0Ye7i3jgDmPyZlSDHRxSNML8jqz+SAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 334/703] bpf: Reject kernel threads in bpf_task_work_schedule()
Date: Fri,  4 Dec 2026 19:03:53 +0900
Message-ID: <20261204100636.671211399@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Sechang Lim <rhkrqnwk98@gmail.com>

[ Upstream commit 3c625090b46b0d683112465a07d95bf5ff71174f ]

bpf_task_work_schedule_signal() on a kernel thread sets
TIF_NOTIFY_SIGNAL, but the thread never returns to user space, so
nothing clears it and signal_pending() stays true. Interruptible sleeps
in the thread return immediately.

For kthreadd this means spinning at 100% CPU. io_ring_exit_work() waits
on ctx->ref_comp interruptibly, assuming a kworker gets no signals. If a
prog running in that kworker schedules task work on current, the wait
returns -ERESTARTSYS and the ctx is freed while ctx->refs is still
switching to atomic:

  WARNING: lib/percpu-refcount.c:114 at __percpu_ref_exit+0x77/0x110
  Workqueue: iou_exit io_ring_exit_work
  ...
  BUG: KASAN: slab-use-after-free in rcu_cblist_dequeue+0xd3/0x120

The callback can't run before the thread exits anyway. Reject kernel
threads with -EPERM, as bpf_send_signal() does.

Fixes: 38aa7003e369 ("bpf: task work scheduling kfuncs")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261126053016.1145482-1-rhkrqnwk98@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index d1cd4f301f05b..fe1082782962d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4228,6 +4228,9 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 
 	BTF_TYPE_EMIT(struct bpf_task_work);
 
+	if (task->flags & PF_KTHREAD)
+		return -EPERM;
+
 	prog = bpf_prog_inc_not_zero(aux->prog);
 	if (IS_ERR(prog))
 		return -EBADF;
-- 
2.53.0



