Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917775;
	b=5ceCB0DXUtEyBgZGstXnHqPGc+SNB0izjLvU+fSog98UeGneUdxb+VAwVQn2NNf9IKXL
	 +z4B+PGuZmQQVLx1/qI3QL+5fpZT8uYkORm4yysseiodXJK+QoyEgUvPZF5/wngtBpCsc
	 Pjmhf7yzFB0KLlmhz9526XnmtbdKZ3oIoyhxZi/owyZXSHdvrzsiDYbAqHegdwNr3PlbP
	 SeoVssBj9p3//bngtqhwh9//TwM7H4OspCMoM/kyhe0o3BgK2PuERo3nqAQuj9lM160Yk
	 HXsYMV8Rj0ewxhz9s3ZDI5DJF6zebmJTsNneN3wd/0ywNKgdw47LupdCaHridRUSujw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Qpb4l9xEWd1iYw7XPc6UtWBQJKlaASVudum8SCAshw=;
	b=bJAMduhVRZoEzEZabofdEfOHGqmh3Pmt6nqSC9Jz4Z1sDBmawj1XqeBqwbehjmL+DXyI
	 kfJD8JR9E+XSZ+SlXylyQtdSAOHjN58ui1ParYpOKMyHdYW1dD5HaHsj61vEfZ4ubhaEw
	 lskOGPOxBOQ5W2AIZsukG3QDycwLlURuvcQyvQpX5+39wraS8KzSdp1Q67Xg5qX5II44c
	 igLae0E8G/S4ETeeQbSwCYsgcZFAMnXGZzit4YdHVJzBFjGDbUVWKJX/tGeO6s9TGJmNF
	 g25c9zZH9hTQdHrazkQLvEuduhpo1odDig/Zxvq8Sg1A8pYh6xYfUYy9+AUu4wGuxdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPMvlRKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD2E606A336;
	Thu, 10 Dec 2026 15:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oPMvlRKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E8931F00936;
	Thu, 10 Dec 2026 15:49:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917774;
	bh=/Qpb4l9xEWd1iYw7XPc6UtWBQJKlaASVudum8SCAshw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oPMvlRKOZLOu+dOctiLDu+zS+smhXoqGudbfewdZFjqoiOfNr6HZuiVm+f1Ccyrh+
	 AokruZEQMD57Q+0D8CoKKHCgJAlbsdqI/TKfDQil9lbcE1Nj263YVf3PzezweWJHdQ
	 y4U2/J5ic2XORSBri0z2lmeRScL1m7fjiLluau8U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tengda Wu <wutengda@huaweicloud.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 348/443] perf: Fix sigtrap for software events
Date: Thu, 10 Dec 2026 14:39:11 +0100
Message-ID: <20261210134029.347233309@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced the upstream helper with inline checks of the per-CPU disable counts for both the event PMU and the context PMU in the software event and tracepoint matchers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 412a8b68f8bdd..4519baa7e98d6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -9627,6 +9627,13 @@ static int perf_swevent_match(struct perf_event *event,
 				struct perf_sample_data *data,
 				struct pt_regs *regs)
 {
+	struct pmu *ctx_pmu = READ_ONCE(event->ctx->pmu);
+
+	/* A context switch disables the context PMU, which may be shared. */
+	if (this_cpu_read(*event->pmu->pmu_disable_count) ||
+	    this_cpu_read(*ctx_pmu->pmu_disable_count))
+		return 0;
+
 	if (event->attr.type != type)
 		return 0;
 
@@ -9967,6 +9974,12 @@ static int perf_tp_event_match(struct perf_event *event,
 				struct perf_sample_data *data,
 				struct pt_regs *regs)
 {
+	struct pmu *ctx_pmu = READ_ONCE(event->ctx->pmu);
+
+	if (this_cpu_read(*event->pmu->pmu_disable_count) ||
+	    this_cpu_read(*ctx_pmu->pmu_disable_count))
+		return 0;
+
 	if (event->hw.state & PERF_HES_STOPPED)
 		return 0;
 	/*
-- 
2.53.0



