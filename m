Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440435;
	b=3pqtyBisADHM1mo1QuHzly5ZZ5auq7ovdmdESatSNHzMxzh4TRn8Ce6GtrTABENhyR3M
	 vy1qciTWWrKailwF3mjRlPJ7AbYWLEyU3TCUNOCfYieDUySPJx59UbpFpyT1NraCjLOxc
	 gB25TR3LxKVj1qBEJgF5vi9N6XfPZE5nIZbOHxh6Ehs0kisrunwGci8NTpUVrpce9pRb5
	 A6OFjekPcrLRUPh3NLpnnk9vPIIGwyAtoWCCC+QlcrS+YEYDhRPxJ6ipYq6Hd4PizYG1W
	 gE98xM8XGZBh9o+R4inE3jm0qD9XnIFxpyezvkFgwYrrv3MAAX8tNT493oCrMYUGtKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iBlHFsb1dNmk+gfnWO63Tr2bYD5iBc84D3zvSbJighU=;
	b=RHCAdhT5B/btUu5ddaVriM0/2Y++fPRQZg8AbXiwy2vOAgvClX13O2EUpQmacOaQl1AS
	 1Bc5IKK9SrPcWhvlsvmT8jH9oURrMPerdahBOqIqV8SplpBbsN7VTseRZgCMHp0Xb1q6I
	 wjfuqJmZq8SH1f0UqLq8dqk/EGkpZmvqyaq31g4A1cITC6RlpafkFicrDi5ZhXp7cAB0D
	 DFsNOye5OV1TdiWlBt3K/WgyqbjhgDZHCgqysg72xsioZ3CcMKMHVcOV8ZlRumy5dWCYo
	 KwGO8WtC6cm0vCEEgoqLT5GGkIWwZVmlyk5c4rlHD1L5Of0M/4CeVbhtffHFLx57TEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RpNgx5R1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96480606A320;
	Wed, 16 Dec 2026 17:00:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RpNgx5R1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD24A1F01562;
	Wed, 16 Dec 2026 17:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440435;
	bh=iBlHFsb1dNmk+gfnWO63Tr2bYD5iBc84D3zvSbJighU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RpNgx5R1zmIGhiPh2inE4uJ+D1uzPelU9P6atMsuzRPOxiXuFMpLsEm6YbYXj/DdC
	 9J3ZY1EUrfnx/0e2ptVi5Bv8YcgSD9/VMmlk5M0xk4OV9hkRl8bViqxBsWs7rEgj9L
	 8k/NQKheZELXuBk8F2WuEaixOlk/eJNKA+On7Vn0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 068/747] tracing/user_events: Fail fork when event state duplication fails
Date: Wed, 16 Dec 2026 15:42:18 +0100
Message-ID: <20261216145307.505661301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Jeff Barnes <jeffbarnes@linux.microsoft.com>

[ Upstream commit dacbba76c2d0d057772d2c4ac5f253191aa9bf46 ]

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
[ sashal: Adapted the fork changes to the existing unsigned long clone_flags parameter and exit_task_namespaces() cleanup call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/user_events.h      | 18 +++++++++---------
 kernel/fork.c                    |  8 ++++++--
 kernel/trace/trace_events_user.c |  8 +++++---
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/include/linux/user_events.h b/include/linux/user_events.h
index 8afa8c3a09730..c42dd26f31411 100644
--- a/include/linux/user_events.h
+++ b/include/linux/user_events.h
@@ -27,28 +27,27 @@ struct user_event_mm {
 	struct rcu_work		put_rwork;
 };
 
-extern void user_event_mm_dup(struct task_struct *t,
-			      struct user_event_mm *old_mm);
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm);
 
 extern void user_event_mm_remove(struct task_struct *t);
 
-static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+static inline int user_events_fork(struct task_struct *t,
+				   unsigned long clone_flags)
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
@@ -67,9 +66,10 @@ static inline void user_events_exit(struct task_struct *t)
 	user_event_mm_remove(t);
 }
 #else
-static inline void user_events_fork(struct task_struct *t,
-				    unsigned long clone_flags)
+static inline int user_events_fork(struct task_struct *t,
+				   unsigned long clone_flags)
 {
+	return 0;
 }
 
 static inline void user_events_execve(struct task_struct *t)
diff --git a/kernel/fork.c b/kernel/fork.c
index 1cc75f9a9824d..c46e7fbf18dd2 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2417,9 +2417,12 @@ __latent_entropy struct task_struct *copy_process(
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
@@ -2653,7 +2656,6 @@ __latent_entropy struct task_struct *copy_process(
 
 	trace_task_newtask(p, clone_flags);
 	uprobe_copy_process(p, clone_flags);
-	user_events_fork(p, clone_flags);
 
 	copy_oom_score_adj(clone_flags, p);
 
@@ -2680,6 +2682,8 @@ __latent_entropy struct task_struct *copy_process(
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
 	exit_task_namespaces(p);
+bad_fork_cleanup_user_events:
+	user_events_exit(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index bd3f52950c0bc..d36d4c2eed149 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -868,7 +868,7 @@ void user_event_mm_remove(struct task_struct *t)
 	queue_rcu_work(system_wq, &mm->put_rwork);
 }
 
-void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 {
 	struct user_event_mm *mm = user_event_mm_alloc(t);
 	struct user_event_enabler *enabler;
@@ -877,7 +877,7 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	t->user_event_mm = NULL;
 
 	if (!mm)
-		return;
+		return -ENOMEM;
 
 	rcu_read_lock();
 
@@ -889,10 +889,12 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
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
-- 
2.53.0



