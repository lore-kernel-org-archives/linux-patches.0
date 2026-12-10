Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914683;
	b=yxwxBVSTFHe7/DOaYEtOOtgX//jAwYrYfxvQjr0cIel1K2bnjLXcXcZ60Tg7vo1pi7We
	 R7LwlLtgD6NrAx/5y+HGMwYpdIS0X1tkviYnhsij0nst2GBNcrGBX0s7D9jx3bLrmtbjV
	 V7NN7UvkDuDoXwakHWAJXGjMsGHJkGMa7tvmhmBLWiLb7rw6Xl10C72OJ+NH5BqCixjRE
	 xsuF88tK36y0tr+JL9qHJnwnIvz0ZJkBqShIzQ9BQe/TANBvToFCmloVVAr/u+eJbK/t0
	 DhMITYtEc0Qlhy4EpNNsDAVqnTKfrSLMBHBal3Uy+Nr1tKJ2agEN5/0BUK8QlFvn9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W0RYwmZazo2UOKaWihWS9irn9iUogcigY9qIV1qHSvI=;
	b=fxqa5pSIqprg/4fZTJqzbmXZZC5Uq9n7eJZ2+5KO65W73GM3Y8mfM0EOjUGY0zN9ZZ2L
	 GoLvTq0SSzgziwI05/51s2apB1FVgCisuTGYNq+imtvt82uZX/fDQCX9B4HOj0sa0KOph
	 vTbucnEDW3uiqW69BA9OtR1/3XExB96pOmjAw14akDPk+XmqjOb0dG8uL52CDJwgAtxyY
	 rHRZ0BfPxmKMj9DhJOd1bmL4BxiFoghpyPlHigx74Mn7n5kjxNSc1zhQ5r0AAMuYiHwPz
	 cIVPDn6mHEodVt2uH02bPWXIPfeHEmu+jR1Osfr7PvP62QXS++I9CroLElUNb/UABZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DSL1h5fj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A82C606A681;
	Thu, 10 Dec 2026 14:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DSL1h5fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2311F00A06;
	Thu, 10 Dec 2026 14:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914683;
	bh=W0RYwmZazo2UOKaWihWS9irn9iUogcigY9qIV1qHSvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DSL1h5fjI/1JXrDNNGDc29/mj2tKTth1x/obo76O/Q34BcQvRNb55EWywR1i/Mztw
	 SqOxm8+GbOvEZQVe9pba1ZtPa3A6YJ+IY5kqIRcMWw6l7i/s+gNs1Uw+FWLGyodM/i
	 NjYsE+h/G14Hf5qnB4N3fhMdUE1RGiwkE4Vuxc5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 356/592] sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs
Date: Thu, 10 Dec 2026 14:37:07 +0100
Message-ID: <20261210134041.398192540@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shubhang Kaushik (Ampere) <sh@gentwo.org>

[ Upstream commit 4c2e0751d5e6d181a5b9b2a8ada869b5bee66a83 ]

scx_bpf_destroy_dsq() takes the target user DSQ's raw spinlock. However,
it is in scx_kfunc_ids_any, which is also registered for
BPF_PROG_TYPE_TRACING.

For an active root scheduler without ops.sub_attach, the compatibility
path in scx_prog_sched() lets an unassociated tracing program resolve to
that scheduler. The tracing program can then call
scx_bpf_destroy_dsq() while the target DSQ lock is already held.

For example, a scheduler which mixes FIFO and priority-queue insertions
into a user DSQ triggers scx_error() from scx_dispatch_enqueue() while
holding that DSQ's lock. scx_claim_exit() emits sched_ext_exit before
the lock is released:

  scx_dispatch_enqueue()
    raw_spin_lock(&dsq->lock)
    scx_error()
      scx_claim_exit()
        trace_sched_ext_exit()
          tracing BPF program
            scx_bpf_destroy_dsq(dsq_id)
              destroy_dsq()
                raw_spin_lock_irqsave(&dsq->lock)

The tracing program recursively acquires the same raw spinlock and locks
up the CPU. Because the tracepoint runs before scx_finish_exit(),
disable_irq_work is not queued and the scheduler cannot enter its normal
disable path.

Reject scx_bpf_destroy_dsq() from tracing programs at verification time.
The kfunc remains available to SCX struct_ops and syscall programs.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Signed-off-by: Shubhang Kaushik (Ampere) <sh@gentwo.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Moved scx_bpf_destroy_dsq() from scx_kfunc_ids_any to scx_kfunc_ids_unlocked because the tracing exclusion filter is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 5f5a41f6fed28..53862dca26e00 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -6803,6 +6803,8 @@ __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(scx_kfunc_ids_unlocked)
 BTF_ID_FLAGS(func, scx_bpf_create_dsq, KF_SLEEPABLE)
+/* A tracing program could already hold the target user DSQ's lock. */
+BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq_set_slice, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq_set_vtime, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq, KF_RCU)
@@ -7506,7 +7508,6 @@ __bpf_kfunc_end_defs();
 BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued)
-BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_new, KF_ITER_NEW | KF_RCU_PROTECTED)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
-- 
2.53.0



