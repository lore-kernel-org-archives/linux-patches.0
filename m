Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913377;
	b=PsSjZALriskJcSUsrPPWqK927iJFfLEA2gfYYnRAl/+WhTcGVrxzApdpAS8mtiJ16jML
	 4+RkNEXTxA2RJlx8R4pAK8Al9J35ilAjWVZB8r2O5UdAkMzVqqn0Yi9wQVqJRYKrupNzT
	 yOz9IkF4ul18ooEXqfdTQrOeFM8FpY2riKqFL1/Uda0hM493A1tmQn5k+Gy/OiZVQODuG
	 w4T9EHzjjE/Y5s0nSYwMoreD4rNc1kC6wnEjOc8doHcAHKHsdh2C2yHwA7zqzsEMuwtGG
	 Cu90KB1If6FFqutQ0qUwFrE1l3+4IF4pC+5Qc133oKRFqZXJhSEQT3PcweKoeLe+0Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3QE+l5C4mVkRbhxdPyPtz2bShZLNPNMRvMLcnGQFN6E=;
	b=faRCZo+QAwQWLHawmYpCQcLwS7Q1JPLGQAqYu8fE7ctifnnXQDGQBwUj5/vP2HdO3c/J
	 scN4F2t+KeRQ5LyRONxszA+Ef2gRQOVGpLmMrVEIzLb+hdN4YFwYLATMZrAA3m4dXc9fH
	 vF0Z8wkrUQa+6pGwiIcLInlVMonyvOH3n+VmvvfOKzg5nvimK+0k899VTU5KVRhoKMQeA
	 Jpk5d9nfyp/JJmeu4tQpszEsflojQ00GDK2kxsL8OizrPNHbOj+0juxD63O83Y/Pvs82w
	 UTPfYQ2ypUYkw22xZEBbkMj213ZA0Q1JfkfwXcWxWKRVXMQg15gbTJoEZb43/XM4ZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kxYnjV8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0EBC606A31D;
	Thu, 10 Dec 2026 14:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kxYnjV8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 213801F0092B;
	Thu, 10 Dec 2026 14:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913377;
	bh=3QE+l5C4mVkRbhxdPyPtz2bShZLNPNMRvMLcnGQFN6E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kxYnjV8gZqjAYwGvTnVSFkp60DJM7Z+Fcx4ixaBlym4gPKIHSeuUdgGZOM5Cr+TyK
	 WlNKxGit0NZCyHJz1/Ez1Vfg48ZqwX7oEqqugL2o1BPvf9ip/ctoWont9kdBbJVY/H
	 NMbCsSTKZe5lbsE6ym/pS91JgC0hMGddQ3xyIrgU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: [PATCH 6.18 473/588] tracing/user_events: Fail fork when event state duplication fails
Date: Thu, 10 Dec 2026 14:39:05 +0100
Message-ID: <20261210134043.954235663@linuxfoundation.org>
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

From: Jeff Barnes <jeffbarnes@linux.microsoft.com>

commit dacbba76c2d0d057772d2c4ac5f253191aa9bf46 upstream.

Registered user events are retained across fork, but duplicating their
state for a child with a separate mm can fail. Both user_event_mm_dup() and
user_events_fork() currently return void, so allocation failure silently
creates a child without the inherited registration state.

The child can consequently retain a stale copy-on-write enable word and
miss later event enable and disable updates.

Return an error from user_event_mm_dup() and user_events_fork(), and
perform the duplication in copy_process() while failure can still be
unwound. Return -ENOMEM when the child user_event_mm or any of its enablers
cannot be duplicated.

Add a cleanup path so successfully acquired user-events state is removed if
a later fork operation fails. Preserve the existing CLONE_VM behavior and
its task reference accounting.

A deterministic allocation-failure test on upstream master previously
allowed fork() to succeed while the child missed an enablement update. With
this change, the same fork fails with ENOMEM. The complete user_events ABI
suite passes.

Cc: stable@vger.kernel.org
Fixes: 7235759084a4 ("tracing/user_events: Use remote writes for event enablement")
Link: https://patch.msgid.link/20261002222639.1964370-1-jeffbarnes@linux.microsoft.com
Signed-off-by: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Reviewed-by: Beau Belgrave <beaub@linux.microsoft.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/user_events.h      |   16 +++++++---------
 kernel/fork.c                    |    8 ++++++--
 kernel/trace/trace_events_user.c |    8 +++++---
 3 files changed, 18 insertions(+), 14 deletions(-)

--- a/include/linux/user_events.h
+++ b/include/linux/user_events.h
@@ -27,28 +27,26 @@ struct user_event_mm {
 	struct rcu_work		put_rwork;
 };
 
-extern void user_event_mm_dup(struct task_struct *t,
-			      struct user_event_mm *old_mm);
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm);
 
 extern void user_event_mm_remove(struct task_struct *t);
 
-static inline void user_events_fork(struct task_struct *t,
-				    u64 clone_flags)
+static inline int user_events_fork(struct task_struct *t, u64 clone_flags)
 {
 	struct user_event_mm *old_mm;
 
 	if (!t || !current->user_event_mm)
-		return;
+		return 0;
 
 	old_mm = current->user_event_mm;
 
 	if (clone_flags & CLONE_VM) {
 		t->user_event_mm = old_mm;
 		refcount_inc(&old_mm->tasks);
-		return;
+		return 0;
 	}
 
-	user_event_mm_dup(t, old_mm);
+	return user_event_mm_dup(t, old_mm);
 }
 
 static inline void user_events_execve(struct task_struct *t)
@@ -67,9 +65,9 @@ static inline void user_events_exit(stru
 	user_event_mm_remove(t);
 }
 #else
-static inline void user_events_fork(struct task_struct *t,
-				    u64 clone_flags)
+static inline int user_events_fork(struct task_struct *t, u64 clone_flags)
 {
+	return 0;
 }
 
 static inline void user_events_execve(struct task_struct *t)
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2181,9 +2181,12 @@ __latent_entropy struct task_struct *cop
 	retval = copy_mm(clone_flags, p);
 	if (retval)
 		goto bad_fork_cleanup_signal;
-	retval = copy_namespaces(clone_flags, p);
+	retval = user_events_fork(p, clone_flags);
 	if (retval)
 		goto bad_fork_cleanup_mm;
+	retval = copy_namespaces(clone_flags, p);
+	if (retval)
+		goto bad_fork_cleanup_user_events;
 	retval = copy_io(clone_flags, p);
 	if (retval)
 		goto bad_fork_cleanup_namespaces;
@@ -2431,7 +2434,6 @@ __latent_entropy struct task_struct *cop
 
 	trace_task_newtask(p, clone_flags);
 	uprobe_copy_process(p, clone_flags);
-	user_events_fork(p, clone_flags);
 
 	copy_oom_score_adj(clone_flags, p);
 
@@ -2458,6 +2460,8 @@ bad_fork_cleanup_io:
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
 	exit_nsproxy_namespaces(p);
+bad_fork_cleanup_user_events:
+	user_events_exit(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -868,7 +868,7 @@ void user_event_mm_remove(struct task_st
 	queue_rcu_work(system_percpu_wq, &mm->put_rwork);
 }
 
-void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 {
 	struct user_event_mm *mm = user_event_mm_alloc(t);
 	struct user_event_enabler *enabler;
@@ -877,7 +877,7 @@ void user_event_mm_dup(struct task_struc
 	t->user_event_mm = NULL;
 
 	if (!mm)
-		return;
+		return -ENOMEM;
 
 	rcu_read_lock();
 
@@ -889,10 +889,12 @@ void user_event_mm_dup(struct task_struc
 	rcu_read_unlock();
 
 	user_event_mm_attach(mm, t);
-	return;
+	return 0;
 error:
 	rcu_read_unlock();
 	user_event_mm_destroy(mm);
+
+	return -ENOMEM;
 }
 
 static bool current_user_event_enabler_exists(unsigned long uaddr,


