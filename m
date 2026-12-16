Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442500;
	b=xxNAWGAeJ4UMDPGvmxwlwjHSk0fQ8rq/RgX8Ia4UUcQM0+q1tiEUkz78wZnpW1cfFrgx
	 pyqMLOHqZsKiBRL3u/vAaB4WlOXtN2NL1Ha25wScpLVoIT818YLx1PDWxuQW4xdHylV6g
	 7OFWsb1ejV+v/EuyZu4sFvTfPhZHXgvJDXj4dgRs+H3hW83tKrATfN2wCN4OFz3BjOi/q
	 ffHwg/V+5ALz/Ram7hVi/0/zuvY2nGbybCSpgo6gdZnDda7CW9mraaFf+cc7dzGwyFyZq
	 9NT5GaLc/tfZ2UyRREld4D7hMpTGoMjUAlE++xqi2b+lWh1v6CU7gJ/ZD7KVtdmoCIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7LSYo8ih3B1oU4oWlCpjvIxp3C2V+WJRKhA3ND1mACg=;
	b=a9mM0fjnfgGRWJ5khwaGcJQlGxplthZD5hRle3HJpFRF+Q3uUkLu+JW3qOsDCQctHpP8
	 qIKn4jtceME2O8HxZFJc7YZ148/jgSaKAPIhn/HNUtG7AcLdi3lg/CypiIQvA4t0qvVP4
	 vFXFugSTnkvd10p/VxlTZvFlpjxrRH5hdr+v9PI4Wp7Mkk2xGLI0jCS481XUk68vljRcU
	 VCxNQSDJKIHxU1ttdX1IItGapn3Rc2vom63OzFYj9Oh/wU6v73C9v5FOFoEWgdt12mWNS
	 o3yTjOhvEmhyusDWrX74LoHqX2YRqZB6Sp6gBYKnf6M2SKG4f2S3D6JKfU8yTtl9utw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gswat2Jn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E209C606A31D;
	Wed, 16 Dec 2026 17:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Gswat2Jn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F051F00936;
	Wed, 16 Dec 2026 17:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442499;
	bh=7LSYo8ih3B1oU4oWlCpjvIxp3C2V+WJRKhA3ND1mACg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Gswat2JnIWItvL826zeQdzaWSSuNPRTIoqKxe7imJ+6szxsNxFUlXoBCmlmVOnFeW
	 +jxcFe/mwyYgd3JFEjUgDNkMEG5Fz0IJA89kZd/MlBYlpvQEEV63XuY9Fc5+5URcig
	 3qIKMHj3x6MvSvDeFt5e7UPvF90iFVfvDB/Ee6tk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Barnes <jeffbarnes@linux.microsoft.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 058/631] tracing/user_events: Fail fork when event state duplication fails
Date: Wed, 16 Dec 2026 15:43:54 +0100
Message-ID: <20261216145255.564639541@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index e8ae51d7831e7..fabca6380efec 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2514,9 +2514,12 @@ __latent_entropy struct task_struct *copy_process(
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
@@ -2748,7 +2751,6 @@ __latent_entropy struct task_struct *copy_process(
 
 	trace_task_newtask(p, clone_flags);
 	uprobe_copy_process(p, clone_flags);
-	user_events_fork(p, clone_flags);
 
 	copy_oom_score_adj(clone_flags, p);
 
@@ -2774,6 +2776,8 @@ __latent_entropy struct task_struct *copy_process(
 		exit_io_context(p);
 bad_fork_cleanup_namespaces:
 	exit_task_namespaces(p);
+bad_fork_cleanup_user_events:
+	user_events_exit(p);
 bad_fork_cleanup_mm:
 	if (p->mm) {
 		struct mm_struct *mm = p->mm;
diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 0251e1a26a975..2db9140077cf8 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -850,7 +850,7 @@ void user_event_mm_remove(struct task_struct *t)
 	queue_rcu_work(system_wq, &mm->put_rwork);
 }
 
-void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
+int user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 {
 	struct user_event_mm *mm = user_event_mm_alloc(t);
 	struct user_event_enabler *enabler;
@@ -859,7 +859,7 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	t->user_event_mm = NULL;
 
 	if (!mm)
-		return;
+		return -ENOMEM;
 
 	rcu_read_lock();
 
@@ -871,10 +871,12 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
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



