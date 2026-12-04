Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380554;
	b=Y55dkHgKyb5vxAOTXkNtqPiE8Op7vUFojE6Cm2UP1Vi8v4M1x5Y1ac98WFN/yE/NYLnQ
	 +8OChM9gYq8Wyx8PaZ9KREqIsP1aDcj0UDCBo4HORXuYIJTNx31iZbkX/ZrqvcuywGS+l
	 VKzdPCuj11c15EF7kV0X+kimO2fRqdjdtnAf+PISty0teH60p5v746+LJqLN1nmZXopS9
	 msj3xh3EIDjDP4cayZx8taFE6b4EHPRUBL/c0GSugByXsvrkk4LV69tYLcfqXZbbsx3fE
	 PXpfyBP7l6Dl3Nnk1PcAqOAJl2IsR3bNx3T4NXzH1ZussbX7v1p/mOiB9SqjhA6fwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DLWgYF6LzQgDBKi4wAK0pVgbf+w2B5inmfuiQVRx3yg=;
	b=u8R+vrUlPSnR0KAajVZ1wtKlsVbD9p4yYToMq/ppd01r0Wi6Po6Hf1DidG7PZ/Jqteu8
	 984kY47UPXO8dHWMcma8iHNlfHvuUIVnttaNFO1jZM4/m7N6lIzLUcl+JfNFl1cm7FAQ0
	 Waqo8teNl345t/K5VJekfcUh+PKSnt2AMUYc7issJMHtIX/Ee635gvfpeHgszXIYQLje5
	 TYVsS7dO3cWw8+5skIhkI/6BVVcb9vnfmchk1hdo/J+L2fQjnBuKoaZC9WA4dieE6lJFI
	 vtckzQKaCDNOjeQLTxKJNSGXfb+1ND9pAmG31KKvJao478cgv6CYrVnWSaJQnJz/OeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x7Pg4WRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB79606A33E;
	Fri,  4 Dec 2026 10:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x7Pg4WRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D90C21F000CE;
	Fri,  4 Dec 2026 10:35:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380554;
	bh=DLWgYF6LzQgDBKi4wAK0pVgbf+w2B5inmfuiQVRx3yg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x7Pg4WRvF5fSxiqO5kdzMm/J3JtXV0ZTPk1D5aFuPH08DYjST9HL47h90ieZdqvTS
	 gyh36yABH1GUXXJprqyhSexJ2cLxbHcDp+QBPSuIbaiVpLYep27gQLGya78XIafIsz
	 WLT43ehU1txf6S+4e1DJt4ySD6DpsMe/g+Bt0JCo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sechang Lim <rhkrqnwk98@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 325/742] bpf: Reject kernel threads in bpf_task_work_schedule()
Date: Fri,  4 Dec 2026 19:03:09 +0900
Message-ID: <20261204100643.653523795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index 991d03fede8c2..ed2e8db32728b 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4653,6 +4653,9 @@ static int bpf_task_work_schedule(struct task_struct *task, struct bpf_task_work
 
 	BTF_TYPE_EMIT(struct bpf_task_work);
 
+	if (task->flags & PF_KTHREAD)
+		return -EPERM;
+
 	prog = bpf_prog_inc_not_zero(aux->prog);
 	if (IS_ERR(prog))
 		return -EBADF;
-- 
2.53.0



