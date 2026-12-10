Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914909;
	b=YLzmSFjBwjk2Fxv0wijIsO3svT3BM6Mpdh+a4FAI3vJtKlF88orp42jTD/C9Jh0IIbTq
	 wZxUL19OuLiCKd0MYEQwgZqM3iNgLE7tDB0bLaQziB57b1+xO1wfBQmFGQ30DVilSwkpA
	 uWGbgXFxh7Cp54rqQ2hFt9+e9MaJ6x87hOIGs4PM6UTIO3LN6v3KQdX4GESJ15s9WEQbX
	 THAu5dHINknrojDYeax1TEAKjC8m83mazLSuc/1m+EJGLasG2Emh3J5ihN90SIARE7Jbu
	 rTPrk8hl4s0L20FP1b6GXEpTlSa/ZnywlRuT8Xy64bsuj/m6O/Dlg+/RBgrDaRmiT1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CGkRngywxQcDSqf868Xlo+fn1jPNpfO91OqMGaGcod0=;
	b=LlxzuYPk+V6ogAnFHRSP5Lu6DYPefbmBd3bH7vPgPCixMZ2XjWm+V6D/beXDiqc+NPPa
	 5CgojI/Iocsmoz47WTSnV0nR/K3XakqtsasEOq7xAX4+LEpqRzcH5JdCCJ1U6ThEzt+tA
	 xM/H4Y94Z30NP6GIzmqZSjraOuA+GFtHkLjtn4vTly2NKpxJjpHvmcLMDhAXrTV6a850M
	 9o8I2g69VUHXr3ZZUAE02D5GIjMGf7KzWO+U6DvSy2sbhDv8fFsZJVMR4+NrcIiO5mSBx
	 4+h3ATBFjgVpYnxwjLmjk4lWUdvqCECxS96l8BVAw7lcRsEEZ3wLHJaFKtG/FQ+7ZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HlPMnps2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD50D60A260D;
	Thu, 10 Dec 2026 15:01:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HlPMnps2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE4A41F00A04;
	Thu, 10 Dec 2026 15:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914909;
	bh=CGkRngywxQcDSqf868Xlo+fn1jPNpfO91OqMGaGcod0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HlPMnps2P+bJfynMFETTw4Iwfa5G7Gd4lCXnlwsk0HPu0WUN2kqslNkUkXdEi6vKo
	 /6d1ZjEwBor82AIMCWnet5cu5BpDonvSIB/GjuQhCzNrCnDpOSsdNnqZbaMRewS/V6
	 L6RJABXlPLj1KcVmByWm0oR8vv3pq+gMdec3qOD8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 396/592] sched_ext: Reject DSQ iterator kfuncs in tracing programs
Date: Thu, 10 Dec 2026 14:37:47 +0100
Message-ID: <20261210134042.346650658@linuxfoundation.org>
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

From: Tao Cui <cuitao@kylinos.cn>

[ Upstream commit 700a332c3fe33014bbd5ae852d71ba679fc29e0a ]

bpf_iter_scx_dsq_next() and bpf_iter_scx_dsq_destroy() take the target
user DSQ's raw spinlock, but they are in scx_kfunc_ids_any, which is
also registered for BPF_PROG_TYPE_TRACING.

For an active root scheduler without ops.sub_attach, the compatibility
path in scx_prog_sched() lets an unassociated tracing program resolve to
that scheduler. The tracing program can then call the iterator kfuncs
while the target DSQ lock is already held.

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
            bpf_iter_scx_dsq_new(dsq_id)
            bpf_for_each(scx_dsq, p, dsq_id, 0)
              bpf_iter_scx_dsq_next(it)
                raw_spin_lock_irqsave(&dsq->lock)

The tracing program recursively acquires the same raw spinlock and locks
up the CPU. Because the tracepoint runs before scx_finish_exit(),
disable_irq_work is not queued and the scheduler cannot enter its normal
disable path.

Reject the two iterator kfuncs from tracing programs at verification
time. The kfuncs remain available to SCX struct_ops and syscall
programs. bpf_iter_scx_dsq_destroy() has no independent live
reproduction: its cursor only links into the DSQ after at least one
successful next(), which deadlocks in the same window first. It is
included for symmetry.

This extends the coverage of commit b07a7450f6ef ("sched_ext: Reject
rq-lock-taking kfuncs in tracing programs") and commit 4c2e0751d5e6
("sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs").

Fixes: 650ba21b131e ("sched_ext: Implement DSQ iterator")
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Used scx_kfunc_ids_unlocked instead of scx_kfunc_ids_no_tracing for the two iterator registrations. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 53862dca26e00..16b006111b296 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -6803,8 +6803,13 @@ __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(scx_kfunc_ids_unlocked)
 BTF_ID_FLAGS(func, scx_bpf_create_dsq, KF_SLEEPABLE)
-/* A tracing program could already hold the target user DSQ's lock. */
+/*
+ * A tracing program could already hold the target user DSQ's lock.
+ * Iterator destruction takes the lock only after next() links the cursor.
+ */
 BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
+BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
+BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq_set_slice, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq_set_vtime, KF_RCU)
 BTF_ID_FLAGS(func, scx_bpf_dispatch_from_dsq, KF_RCU)
@@ -7509,8 +7514,6 @@ BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_new, KF_ITER_NEW | KF_RCU_PROTECTED)
-BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
-BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, scx_bpf_exit_bstr, KF_TRUSTED_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_error_bstr, KF_TRUSTED_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_dump_bstr, KF_TRUSTED_ARGS)
-- 
2.53.0



