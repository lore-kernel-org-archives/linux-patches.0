Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916471;
	b=G0xMG/M6Dt9QL8KwpBh5jL/rKMt1HjLQ9QVYRQvPKFV4+Wnbmt1QcV2fjcyJ7AXn+qC/
	 PpDYxItvIGD/+LkcC9wwXU0G7vI4K3uNr6MymApqRSE6uLbwmLcdO5rs2nmoH5vuDpDnL
	 D9ZrXH2Km/8revrGLrCn9ODA4MUM8ti7tFtqdJNgjwrc0MIvQBCkn+/N7xXDgOy3eqeYt
	 7j8gshVI+psKodGpD+ypcnDWN9jMLGMvhQLQ2AzRkV88mvkyxVVMk2yuaMAp3/zfBo65s
	 TPqBC1eLzMpkeNwJ1bm3Jes/ukT52A+xEEPK5pmuPR8Xpl2YQnPxIoOaFbLNfHEKpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OJsorI11rMY/yjte+HVIR4W3xFqpfEdQibrLmB34A0A=;
	b=VIWbxdqX15COzKXUkQ7XPXCDHUGp4by/sEOgmT1g+G3PMy/kV+TtwWBCuASTx+k1yf31
	 ksJ91K5U+Zd4ndxV/9UVL+JPAVcMt7vr7iX/zLZwTHQB/S+wfM7qh8AoJw9BcmIAW2FLE
	 JtxZHyG0e85IW2xj1+nq967GnNGvgAPw9N/xZTZqzJv+uFaGUeXKxJwW+/f+GYkbDJupk
	 YcFp25P+ZSUCIhJnTuSt70nQ031KsSf2fgmqypjiZSNcZ1TscWdYRC0dXxJ7oRlhFsUNe
	 Q9eySMcZtgfqI23gO4Vog3gq2/92tBO2O0MXjXf+13aJge6UjG1esT9eqVQJ/Ucn6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sk4kbHJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ED9606A33A;
	Thu, 10 Dec 2026 15:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sk4kbHJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82BB91F0092B;
	Thu, 10 Dec 2026 15:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916471;
	bh=OJsorI11rMY/yjte+HVIR4W3xFqpfEdQibrLmB34A0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sk4kbHJz5ukjAdADpzPWit/QoWB7RpyUxGP4b3NSHY4CqJPIQtNXZLalfYEa5qVip
	 OGUKDbbwEnZTHQiMroXglIXugQ1PH3SAmow7wAr2o7O4voRKChR+2I/NbbeXOgZWM6
	 hNaTVQ0gHOgQWcTBJiVBEbfutfQWPjPvkjGnukZo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tengda Wu <wutengda@huaweicloud.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 386/502] perf: Fix sigtrap for software events
Date: Thu, 10 Dec 2026 14:38:54 +0100
Message-ID: <20261210134033.398753200@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Peter Zijlstra <peterz@infradead.org>

[ Upstream commit 38606d2911f7f2fe80388315da0c4a7fc98af0f8 ]

perf_sigtrap() contains:

	WARN_ON_ONCE(event->ctx->task != current)

The warning assumes that an event's ctx->task always matches the task
that ends up running the pending task_work. That assumption can be
broken by the context fast-swap path.

The failure sequence is:

  1. A -> B switch, perf_event_context_sched_out() takes the fast path
     and does WRITE_ONCE(ctx->task, next) / WRITE_ONCE(next_ctx->task, task).
     An NMI then hits while the context is swapped, and
     __perf_event_overflow() queues pending task_work on the *current*
     task (A), even though the event now belongs to B's swapped-in
     context view.

  2. B -> A switch. Because A now has pending task_work,
     nr_no_switch_fast is non-zero, so the slow path is taken and
     ctx->task is *not* swapped back.

  3. A returns to user mode, task_work runs perf_pending_task() ->
     perf_sigtrap(), and event->ctx->task no longer equals current,
     tripping the WARN_ON_ONCE().

The nr_no_switch_fast bits hard rely on perf_pmu_disable() actually working. It
turns out the software events do not implement the pmu::pmu_{dis,en}able()
methods and generally ignore the state, making the above scenario worse in that
an overflow can happen in the middle of swapping task contexts, making it
impossible to reconstruct state.

Ensure software and tracepoint events respect the disable state.

Fixes: ca6c21327c6a ("perf: Fix missing SIGTRAPs")
Fixes: c5d93d23a260 ("perf: Enqueue SIGTRAP always via task_work.")
Reported-by: Tengda Wu <wutengda@huaweicloud.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Tested-by: Tengda Wu <wutengda@huaweicloud.com>
Link: https://patch.msgid.link/20261125161342.GP2669272%40noisy.programming.kicks-ass.net
[ sashal: Read the local PMU disable count from pmu->pmu_disable_count instead of the per-CPU PMU context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index b13ec533a4388..5875a7b94ad13 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9946,6 +9946,9 @@ static int perf_swevent_match(struct perf_event *event,
 				struct perf_sample_data *data,
 				struct pt_regs *regs)
 {
+	if (*this_cpu_ptr(event->pmu->pmu_disable_count))
+		return 0;
+
 	if (event->attr.type != type)
 		return 0;
 
@@ -10330,6 +10333,9 @@ static int perf_tp_event_match(struct perf_event *event,
 				struct perf_raw_record *raw,
 				struct pt_regs *regs)
 {
+	if (*this_cpu_ptr(event->pmu->pmu_disable_count))
+		return 0;
+
 	if (event->hw.state & PERF_HES_STOPPED)
 		return 0;
 	/*
-- 
2.53.0



