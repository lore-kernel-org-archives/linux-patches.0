Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912583;
	b=zcoM8iGrF4LyRbvuWSaSF7i7iQjjR0kmumMIm5D3N0MicnXY5rwZWzH/jVD3aYTVkfwz
	 leKGkpr7ATFtYtaDP8y5hTOU7gVOyEO3qYtds7yyRQ1Yvja8l7xJlrRmd7PAfCX4fJxqc
	 CDOpcFrQIxr87TgUJ0sB+NCASW/gO/ELsBmoP/fk6rZBkytGlxAW295cKRZwTIM1Bfhdt
	 gE4mNiR53+t5ZlFAGE7Kg4+BnpQ0Mp5DuHW/iq0jqCmxQdXnc8uTHytTNgKzioyojZ7am
	 NDXf3eYPUw3UWih3KH8BClDkz/v4czxigXLC/q14qJhSs43wYyT4tafDdHkgANd904g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ThknMDphQYaIAA/hpZ2CtHWC+pcQsz9oKnJvxE9cPvU=;
	b=u/C9gSPDBZBSJq8ET9TCkXSKvMh+izvTZ7palBsajn9OLRn03oWuR+UPXmAeQ37IebXC
	 0eKBLCMoPTRJQO6GVtouTPmL8M0cPSz5yIanx4TQbvxZ2rwtP7/9+cLA2OBnlJo0Qo8NU
	 pULExESegIEunG7SH2hSjNcQ573EztwlYC9BTzGZx6t4FDtg0ncCkLwb+kFM++GGUa93J
	 IOAlQJbVvZoeYhVblHAYSJg/StTedtJQYcN7Kef2u5l5lEjFTsmL7fyCAY0GAjEytT/B4
	 MsuU6PO54SYdEKI4lDeF50OO7vhmZtXkM7HGo/jV8TSaqaVr2aKsf9nhpFvFzp7ia9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2AcVxIRz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42FB606A336;
	Thu, 10 Dec 2026 14:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2AcVxIRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076FE1F00A04;
	Thu, 10 Dec 2026 14:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912583;
	bh=ThknMDphQYaIAA/hpZ2CtHWC+pcQsz9oKnJvxE9cPvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2AcVxIRz9BzNTm5xBURiie6FNVqPTwtyx2xU4cpi1FHbl4foTrf23iYgNEfPxdAJp
	 DLKDxQUH8QJcnV2f7bhmvh4s2hkFT8hQmgdfkMk9f3OjjwstbaMUCgOq5mnlBK0VFJ
	 9Tt+FHC3y/OyOXHuon7Avxj0ED354H03m2YBYRWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 367/588] sched_ext: Reject DSQ iterator kfuncs in tracing programs
Date: Thu, 10 Dec 2026 14:37:19 +0100
Message-ID: <20261210134041.373156822@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ sashal: Moved bpf_iter_scx_dsq_next and bpf_iter_scx_dsq_destroy from the any set to the no_tracing set, and dropped the sub-scheduler comment text since those kfuncs don't exist here. ]

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index a5785898151c5..bfeced00518fc 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -7041,8 +7041,6 @@ BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_new, KF_ITER_NEW | KF_RCU_PROTECTED)
-BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
-BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, scx_bpf_exit_bstr, KF_TRUSTED_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_error_bstr, KF_TRUSTED_ARGS)
 BTF_ID_FLAGS(func, scx_bpf_dump_bstr, KF_TRUSTED_ARGS)
@@ -7080,12 +7078,16 @@ static const struct btf_kfunc_id_set scx_kfunc_set_any = {
  * the CPU. They cannot be made safe for tracing programs, so keep them off
  * the tracing hook.
  *
- * scx_bpf_destroy_dsq() takes a user DSQ lock. A tracing program can run while
- * that lock is already held and recursively acquire it.
+ * scx_bpf_destroy_dsq() takes a user DSQ lock. So do
+ * bpf_iter_scx_dsq_next() and bpf_iter_scx_dsq_destroy(), the latter only
+ * after a successful next() has linked the cursor. A tracing program can
+ * run while that lock is already held and recursively acquire it.
  */
 BTF_KFUNCS_START(scx_kfunc_ids_no_tracing)
 BTF_ID_FLAGS(func, scx_bpf_cpuperf_set)
 BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
+BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
+BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
 BTF_KFUNCS_END(scx_kfunc_ids_no_tracing)
 
 static const struct btf_kfunc_id_set scx_kfunc_set_no_tracing = {
-- 
2.53.0



