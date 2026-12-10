Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911230;
	b=s66S/rVXkZMpSTqUXlTfw8njMjcbZobhV05tqzP+KnwWdGaJCfgbQACm28xcH0DBl+ce
	 95vqFsWBwTHNwt4e5llr7NWhpxaNFh8AXw2VYqAkKkIiODJi/1wpvklM246bCPSH9FX+G
	 RmN05DnyiWyelGP/Oy+FNr4sKhZ2csPDjEwQFIm5m4GWwpr7O9zAP1Q+MFI0jwT/70x5e
	 aVUPRdCvlseAYkunWQQIYAhrw3HGkn2T9mRbH8Hf82ocVNm69JAtOIjPe2FW90ycTPKMJ
	 zBVCGicnh9w4uOaLZIfXf69SvG4GtwbEKx1B71HUJKBvfkmenLo37Hy1STPH2LVGy3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ps2v5VqhwQmgpWC/zeirAzAYrHyTAft9xX0+rSmXi4M=;
	b=OIKwKNoaro1DrihUDmTquF+Ysljfm3/tmjFjuNqYrD7gb4n29lakUK5N84yqI8JDiYsh
	 fdncZZtUcPoh1Q/asyKd/4Tfngcpy+bmjS4BwWdUOYKnM15g7FpdsXf6UIzbg3vDMQyZ+
	 TslUST6KrOdC3Ut0ZVxg7lsiYV+uo2YluuSjiPlonF+fDwj4lWK8G0zHk3Z0bLf8zyar4
	 XB+ScgKIUFoShsatswulUSkvhASol0NlplMfG/3TCcZ7M1oNNixB8qjh0xWGRlH//vfwE
	 gAn+d8AHYyoutw82klQwcNWy54se++cinJDO6Sv+0e2rOXf6AlrMsGKT3lN1ztTNudg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PvB93uLF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC726606A329;
	Thu, 10 Dec 2026 14:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PvB93uLF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C961F0092B;
	Thu, 10 Dec 2026 14:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911230;
	bh=ps2v5VqhwQmgpWC/zeirAzAYrHyTAft9xX0+rSmXi4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PvB93uLFhZ9aHieAjqTF3umLRdiUoA1d6JPN63wyBGE12wExxL3Bl31c86rX/xOOb
	 pvitDrnMBKJrP1rAjpzb46L9g0HvbsSGb0yvDiGugeiHNVPjaIf2u1ILthNOPZAgwP
	 xAARM5mx9OBLVXbK+S84wi28+aN3yxcDOYkmRwHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 7.3 392/509] tracing: Fix deadlock and UAF when rmdir races with backup autoremove
Date: Thu, 10 Dec 2026 14:38:59 +0100
Message-ID: <20261210134033.749294102@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

commit f19be31878d4ad53a0ff709056a697109aec4bce upstream.

__remove_instance() is called with event_mutex and trace_types_lock held
and calls trace_array_cancel_autoremove(), which invokes
cancel_work_sync(&tr->autoremove_work) when work_pending() is true.
However, trace_array_autoremove() calls trace_array_destroy(), which
acquires event_mutex and trace_types_lock.

When a manual rmdir (or trace_array_destroy()) races with a queued
autoremove_work, this creates two bugs:

1. ABBA deadlock: if the worker dequeues autoremove_work between
   work_pending() and cancel_work_sync() and blocks on event_mutex,
   instance_rmdir() blocks forever inside cancel_work_sync() while
   holding event_mutex and trace_types_lock. Lockdep also flags the
   circular dependency:

   WARNING: possible circular locking dependency detected
   repro_rmdir/89 is trying to acquire lock:
   ((work_completion)(&tr->autoremove_work)), at: __flush_work
   but task is already holding lock:
   (trace_types_lock), at: instance_rmdir

   Chain exists of:
     (work_completion)(&tr->autoremove_work)
     --> event_mutex --> trace_types_lock

2. Use-after-free / ABA race: if autoremove_work has already been
   dequeued (so work_pending() returns false) and is waiting on
   event_mutex, trace_array_cancel_autoremove() skips cancellation and
   __remove_instance() frees tr while the work item is still executing
   in the worker. If another trace_array is later allocated at the same
   address before the worker acquires event_mutex, trace_array_destroy()
   could also destroy the wrong instance.

Remove trace_array_cancel_autoremove() and let trace_array_autoremove()
exclusively destroy tr once tr->autoremove_queued is set. Consolidate
trace_array_destroy() and instance_rmdir() so that if tr->autoremove_queued
is set, they release the locks, wait for autoremove_wq to flush, and
return -ENODEV (avoiding double dentry removal in vfs_rmdir()).

Fixes: eca33fdab47b ("tracing: Remove the backup instance automatically after read")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636442838.1289712.13795618409820116708.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/trace/trace.c |   82 +++++++++++++++++++++++++++++++--------------------
 1 file changed, 51 insertions(+), 31 deletions(-)

--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -575,11 +575,14 @@ void trace_set_ring_buffer_expanded(stru
 	tr->ring_buffer_expanded = true;
 }
 
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove);
+
 static void trace_array_autoremove(struct work_struct *work)
 {
 	struct trace_array *tr = container_of(work, struct trace_array, autoremove_work);
 
-	trace_array_destroy(tr);
+	__trace_array_destroy(tr, NULL, true);
 }
 
 static struct workqueue_struct *autoremove_wq;
@@ -594,16 +597,6 @@ static void trace_array_kick_autoremove(
 	}
 }
 
-static void trace_array_cancel_autoremove(struct trace_array *tr)
-{
-	/*
-	 * Since this can be called inside trace_array_autoremove(),
-	 * it has to avoid deadlock of the workqueue.
-	 */
-	if (work_pending(&tr->autoremove_work))
-		cancel_work_sync(&tr->autoremove_work);
-}
-
 static void trace_array_init_autoremove(struct trace_array *tr)
 {
 	INIT_WORK(&tr->autoremove_work, trace_array_autoremove);
@@ -8933,7 +8926,6 @@ static int __remove_instance(struct trac
 			set_tracer_flag(tr, 1ULL << i, 0);
 	}
 
-	trace_array_cancel_autoremove(tr);
 	tracing_set_nop(tr);
 	clear_ftrace_function_probes(tr);
 	event_trace_del_tracer(tr);
@@ -8963,39 +8955,67 @@ static int __remove_instance(struct trac
 	return 0;
 }
 
-int trace_array_destroy(struct trace_array *this_tr)
+static int try_remove_instance(struct trace_array *this_tr, const char *name,
+			       bool from_autoremove)
 {
 	struct trace_array *tr;
 
-	if (!this_tr)
-		return -EINVAL;
-
+	/* Making sure trace array exists before destroying it. */
 	guard(mutex)(&event_mutex);
 	guard(mutex)(&trace_types_lock);
 
-
-	/* Making sure trace array exists before destroying it. */
-	list_for_each_entry(tr, &ftrace_trace_arrays, list) {
-		if (tr == this_tr)
-			return __remove_instance(tr);
+	if (name) {
+		tr = trace_array_find(name);
+		if (!tr)
+			return -ENODEV;
+	} else {
+		list_for_each_entry(tr, &ftrace_trace_arrays, list) {
+			if (tr == this_tr)
+				break;
+		}
+		if (list_entry_is_head(tr, &ftrace_trace_arrays, list))
+			return -ENODEV;
 	}
 
-	return -ENODEV;
+	if (!tr->autoremove_queued || from_autoremove)
+		return __remove_instance(tr);
+
+	/* Return positive to flush autoremove work queue */
+	return 1;
 }
-EXPORT_SYMBOL_GPL(trace_array_destroy);
 
-static int instance_rmdir(const char *name)
+static int __trace_array_destroy(struct trace_array *this_tr, const char *name,
+				 bool from_autoremove)
 {
-	struct trace_array *tr;
+	int ret;
 
-	guard(mutex)(&event_mutex);
-	guard(mutex)(&trace_types_lock);
+	if ((!this_tr && !name) || (this_tr && name))
+		return -EINVAL;
 
-	tr = trace_array_find(name);
-	if (!tr)
-		return -ENODEV;
+	ret = try_remove_instance(this_tr, name, from_autoremove);
+	if (ret <= 0)
+		return ret;
+
+	/*
+	 * Wait outside event_mutex and trace_types_lock for
+	 * trace_array_autoremove() to finish destroying this instance,
+	 * then return -ENODEV so vfs_rmdir() will not run d_delete_notify()
+	 * on the dentry already removed by tracefs_remove().
+	 */
+	flush_workqueue(autoremove_wq);
+
+	return -ENODEV;
+}
 
-	return __remove_instance(tr);
+int trace_array_destroy(struct trace_array *this_tr)
+{
+	return __trace_array_destroy(this_tr, NULL, false);
+}
+EXPORT_SYMBOL_GPL(trace_array_destroy);
+
+static int instance_rmdir(const char *name)
+{
+	return __trace_array_destroy(NULL, name, false);
 }
 
 static __init void create_trace_instances(struct dentry *d_tracer)


