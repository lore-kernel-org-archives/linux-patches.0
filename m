Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433324;
	b=FNjiCrUggl+1lhdxbh+CverS9ckeDY1mgFyMsumGD3I6aZRmRH2uDOnOm5aN1vJ8umKq
	 +4r0hznxmWVIGHc4q95zjIiFokAxutIy5uAPSYafDG48r/2jYqcyqYG7cvbKcE5ybtRLz
	 aQTflXVn87KcsDl0UAWKFYyiNE/VfujUfS84Kfa+vjOX/u1LO+Cd0nHvCgMCBlgFOnsAc
	 zQOqzdGQ9au7bj1r9S9BSd0DYsUlTIwT3OhXvne7rWBBX02FJDGw0bxUWk/FRe3TWW8+Y
	 EIfL7okPneb87sumtyBdUd3bCKi7PfC0nLiddCPCdULXZG7zYxnQc2YlBpTalz2ydow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433324;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ST/ECEy/5KjyCBOYomB9J8IvIovNcOEZwPxh3+W+o1U=;
	b=mXF9nItGuiLmgnHbA8hlKflexpogCssoac07TXijkp9yMlAM2bZ9ZGIu+iXK2sj+9sKP
	 XWY4aFDcpwfNSW1kRX6sQ1Ary3hNq4IsrfcvDYtT8Ndgc3Dla9OPesG5h/yeergFMO8Lb
	 AEcpN3CcccjULeauDMSxk40KQgl6JeT5ihvI6qHbwmm2I00G7Z7W+aF2J/nFfIG8DEK/W
	 dALvI2XR24pXPDN6oKlQgaTWowaB2lzdOmjyq0ZC1dH36KkQSDwQVPIds+1ZpnsCMglYf
	 CRMVk1a9TtBwEtF8qB6cdroek4fbggx1NBsCKaZAxulJrjEdhvOSFF/uvWns6K8R55w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+mApDEv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47084606A324;
	Wed, 16 Dec 2026 15:02:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+mApDEv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97AB31F00936;
	Wed, 16 Dec 2026 15:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433324;
	bh=ST/ECEy/5KjyCBOYomB9J8IvIovNcOEZwPxh3+W+o1U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X+mApDEvlUQFJ2ipKpEk59FNMc2yd0gd6hJjNTRPswmsVOB6uWolFcwI/PEik7qau
	 oieFp2W7mSlfMXwZtUUFwKYMcWN4V39OKMxlBI6JsAC+EnciZAnGHUFAKe90Jkm7UD
	 ANSr9UjIrxSw4/S9yW9b7zzdaeWzcYOWwdNqNhhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0157/1124] tracing/probes: Guard kprobe and fprobe dispatchers with tracepoint_srcu
Date: Wed, 16 Dec 2026 15:38:18 +0100
Message-ID: <20261216145346.510498026@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 7ca3bd50b02eea46fbddd25d15a26af039bd1240 ]

Since commit a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of
__DO_TRACE_CALL() with SRCU-fast"), tracepoint_synchronize_unregister()
waits only on rcu_tasks_trace and tracepoint_srcu, and no longer waits
for a standard RCU grace period.

However, kprobe, kretprobe, fentry, and fexit event dispatchers still
execute only under standard RCU protection. Because
trace_probe_remove_file() only unlinks and defers freeing the link
without an inline synchronize_rcu() since commit a6ed2aee5464
("tracing: Switch to kvfree_rcu() API"), teardown paths that
synchronize via tracepoint_synchronize_unregister() -- such as
event_trace_del_tracer(), __ftrace_clear_event_pids(),
trigger_data_free(), and perf_trace_event_unreg() -- can free
trace_array (file->tr), ring buffers, PID filter lists, trigger data,
or perf state while a kprobe or fprobe handler is running.

Guard the kprobe, kretprobe, fentry, and fexit dispatchers with
guard(srcu_fast_notrace)(&tracepoint_srcu) so that probe execution is
synchronized with tracepoint_synchronize_unregister() while keeping
standard RCU protection for RCU-freed objects and avoiding an inline
synchronize_rcu() in trace_probe_remove_file().

Before entering tracepoint_srcu (which uses SRCU-fast and relies on
synchronize_rcu() instead of a read-side smp_mb()), verify that
rcu_is_watching() and cpu_online(raw_smp_processor_id()) are true so
probes hitting functions in RCU-idle regions or after
rcutree_report_cpu_dead() do not race with synchronize_srcu().

NOTE: Uprobe and uretprobe dispatchers are intentionally not guarded
with tracepoint_srcu: all callers in kernel/events/uprobes.c already
hold rcu_read_lock_trace(), which tracepoint_synchronize_unregister()
waits on via synchronize_rcu_tasks_trace(), and uprobe handlers perform
faultable user-memory accesses and sleepable BPF execution that must
not stall non-faultable tracepoint_srcu grace periods.

Also update the stale synchronization comments in disable_trace_kprobe(),
disable_trace_fprobe(), and disable_trace_eprobe().

Link: https://patch.msgid.link/20261210003246.83683-1-mhiramat@kernel.org
Fixes: a46023d5616e ("tracing: Guard __DECLARE_TRACE() use of __DO_TRACE_CALL() with SRCU-fast")
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_eprobe.c |  5 ++++-
 kernel/trace/trace_fprobe.c | 24 ++++++++++++++++++------
 kernel/trace/trace_kprobe.c | 21 ++++++++++++++++-----
 kernel/trace/trace_probe.h  | 11 +++++++++++
 4 files changed, 49 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index f65393fb1c102..7ea0d0189a83f 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -711,7 +711,10 @@ static int disable_trace_eprobe(struct trace_event_call *call,
 	for_each_trace_eprobe_tp(ep, tp)
 		disable_eprobe(ep, file->tr);
 
-	/* Synchronization is done in below function. */
+	/*
+	 * disable_eprobe() synchronizes via tracepoint_synchronize_unregister(),
+	 * and trace_probe_remove_file() only unlinks and defers freeing link.
+	 */
 	trace_probe_remove_file(tp, file);
 
 	return 0;
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 9ab0871a64619..0b8af2c223637 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -519,9 +519,14 @@ static int fentry_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
 	int ret = 0;
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fentry_trace_func(tf, entry_ip, fregs);
 
@@ -538,8 +543,13 @@ static void fexit_dispatcher(struct fprobe *fp, unsigned long entry_ip,
 			     void *entry_data)
 {
 	struct trace_fprobe *tf = container_of(fp, struct trace_fprobe, fp);
-	unsigned int flags = trace_probe_load_flag(&tf->tp);
+	unsigned int flags;
+
+	if (!trace_probe_can_trace())
+		return;
 
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tf->tp);
 	if (flags & TP_FLAG_TRACE)
 		fexit_trace_func(tf, entry_ip, ret_ip, fregs, entry_data);
 #ifdef CONFIG_PERF_EVENTS
@@ -1530,10 +1540,12 @@ static int disable_trace_fprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 1dd6a6942eb7d..50c94e7d73584 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -437,10 +437,12 @@ static int disable_trace_kprobe(struct trace_event_call *call,
  out:
 	if (file)
 		/*
-		 * Synchronization is done in below function. For perf event,
-		 * file == NULL and perf_trace_event_unreg() calls
-		 * tracepoint_synchronize_unregister() to ensure synchronize
-		 * event. We don't need to care about it.
+		 * trace_probe_remove_file() only unlinks and defers freeing
+		 * link without waiting for an RCU grace period. Teardown of
+		 * trace_array, triggers, PID filters, and perf events
+		 * (e.g. event_trace_del_tracer(), perf_trace_event_unreg())
+		 * synchronizes with in-flight dispatchers via
+		 * tracepoint_synchronize_unregister().
 		 */
 		trace_probe_remove_file(tp, file);
 
@@ -1834,11 +1836,16 @@ static int kprobe_register(struct trace_event_call *event,
 static int kprobe_dispatcher(struct kprobe *kp, struct pt_regs *regs)
 {
 	struct trace_kprobe *tk = container_of(kp, struct trace_kprobe, rp.kp);
-	unsigned int flags = trace_probe_load_flag(&tk->tp);
+	unsigned int flags;
 	int ret = 0;
 
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
+	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kprobe_trace_func(tk, regs);
 #ifdef CONFIG_PERF_EVENTS
@@ -1867,6 +1874,10 @@ kretprobe_dispatcher(struct kretprobe_instance *ri, struct pt_regs *regs)
 	tk = container_of(rp, struct trace_kprobe, rp);
 	raw_cpu_inc(*tk->nhit);
 
+	if (!trace_probe_can_trace())
+		return 0;
+
+	guard(srcu_fast_notrace)(&tracepoint_srcu);
 	flags = trace_probe_load_flag(&tk->tp);
 	if (flags & TP_FLAG_TRACE)
 		kretprobe_trace_func(tk, ri, regs);
diff --git a/kernel/trace/trace_probe.h b/kernel/trace/trace_probe.h
index aecc9f24951dc..942429427a7e6 100644
--- a/kernel/trace/trace_probe.h
+++ b/kernel/trace/trace_probe.h
@@ -312,6 +312,17 @@ static inline bool trace_probe_is_enabled(struct trace_probe *tp)
 	return trace_probe_test_flag(tp, TP_FLAG_TRACE | TP_FLAG_PROFILE);
 }
 
+/*
+ * Check that this CPU is tracked by RCU before entering SRCU-fast
+ * (tracepoint_srcu) or RCU read-side critical sections. Checking
+ * cpu_online() is also required because rcutree_report_cpu_dead()
+ * leaves CT_RCU_WATCHING set after removing the CPU from RCU masks.
+ */
+static nokprobe_inline bool trace_probe_can_trace(void)
+{
+	return likely(rcu_is_watching() && cpu_online(raw_smp_processor_id()));
+}
+
 static inline const char *trace_probe_name(struct trace_probe *tp)
 {
 	return trace_event_name(&tp->event->call);
-- 
2.53.0



