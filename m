Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912479;
	b=ABB1KJxNQp2hIofyzGOeYohFCiM0qr9+oAIYerz3wpNy5MvQbDjl227csK8LL0tFX1Tn
	 /trprTiJC/zu1vjj/TV1C55IoSwlDpLaQnDgCAxXOOMkVK/PruxqVOoSn7jeWGKfI6DgE
	 MJqlZsu1CHVKGRaveVh9YwbfQOuXirur3wEGVWJYLeJVA5V7Neu8T6yA+iJSZVaBSPaGB
	 R/DFfONLLWwSs07kO0uvroo831uQbGigq0+VaCmlJKcSuM+4TmsZwLHE9Gnr+qYKEs9ba
	 PQZj5NkkaFj6PbelzsIpt/rVDO/lm0cEmhv2J/oGCxV1d/OMCcTgXXvU5P0zTTEXVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4I8iILz8FfixgHTQoRQU1WoqnNRGLdJ/oEnOQcQEbrY=;
	b=2QmuN3zqe+xzlLrd1LqVP6kn3c8PYuGI1VQxlK1zSl4RFrqcvtm6lLe8nK4Mn7GmJ4Vi
	 zB+5YV1bbg/Gt1XD1MFdWx+XhOwChaPLaJDYRwGn1qgtCFS8bxUs53O3SlsmdhWtXHK9H
	 dY6LNRLgrAp3+HzMiWTkTCGnhElbkepJnti2CzgU3QgpxrxiaZjKciWvaEYU47Rds8f3t
	 oSKLsY5enm2mVGz35kw7L9t7CV2VkStskrmTWz9OlaC2LZ8R3fJeh8G9FuOF5uu0ArIKD
	 vslC2jFuJtJ5dYuqAAUmxJ633KK0x6U1vtEs1wGrlfccDBtwJBVdFfppYtmQLM26c4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HHDj9Ybo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF545606A68A;
	Thu, 10 Dec 2026 14:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HHDj9Ybo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A0F1F00A1C;
	Thu, 10 Dec 2026 14:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912479;
	bh=4I8iILz8FfixgHTQoRQU1WoqnNRGLdJ/oEnOQcQEbrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HHDj9YbojoEfcnv5eu4yWVcAgQudGDkbhvjaDxPIBbVxBDBHACFgmEvfH5WYfTuL2
	 H0XbUhHar2DrcVv5AsolBAKqVL58Wx9E1gsCrqmD/f2GJmJB9B7hnx7SCMAGpzWXSK
	 5mFaBADrD2TR8TZ3/5TXpZLb/vvRW7ICkA7/ObhU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 329/588] sched_ext: Reject scx_bpf_destroy_dsq() in tracing programs
Date: Thu, 10 Dec 2026 14:36:41 +0100
Message-ID: <20261210134040.459893126@linuxfoundation.org>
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
[ sashal: Moved scx_bpf_destroy_dsq from the any set to the no_tracing set without KF_IMPLICIT_ARGS, and dropped the sub-scheduler comment text since those kfuncs don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index c99979e5e090b..a5785898151c5 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -7040,7 +7040,6 @@ __bpf_kfunc_end_defs();
 BTF_KFUNCS_START(scx_kfunc_ids_any)
 BTF_ID_FLAGS(func, scx_bpf_kick_cpu)
 BTF_ID_FLAGS(func, scx_bpf_dsq_nr_queued)
-BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_new, KF_ITER_NEW | KF_RCU_PROTECTED)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_scx_dsq_destroy, KF_ITER_DESTROY)
@@ -7080,9 +7079,13 @@ static const struct btf_kfunc_id_set scx_kfunc_set_any = {
  * and these kfuncs would acquire the already held rq lock again and deadlock
  * the CPU. They cannot be made safe for tracing programs, so keep them off
  * the tracing hook.
+ *
+ * scx_bpf_destroy_dsq() takes a user DSQ lock. A tracing program can run while
+ * that lock is already held and recursively acquire it.
  */
 BTF_KFUNCS_START(scx_kfunc_ids_no_tracing)
 BTF_ID_FLAGS(func, scx_bpf_cpuperf_set)
+BTF_ID_FLAGS(func, scx_bpf_destroy_dsq)
 BTF_KFUNCS_END(scx_kfunc_ids_no_tracing)
 
 static const struct btf_kfunc_id_set scx_kfunc_set_no_tracing = {
-- 
2.53.0



