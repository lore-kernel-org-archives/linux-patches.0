Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445397;
	b=Pr8WAI5RXNXIOmdrpJwMH+Wl5qtGog8vG+v7zWQnjdYB+AXW1Xfd2i+u5hyFfvEHRQFu
	 NlQqv8TuiYwd/7T8ELDgMvGCsivkaW/jqp9TDfH6yjY4z4F/ZYUHy5TrUOY9tH98BYEls
	 YDyJAy9gdP4NrHaAE2OoeIUkXCmTwIc8OY0SPwogDkrG/mx8nS2p1+2fdfgdeiVfWm4/5
	 GlysA9QwFl7ahA2c7lavvz0mHiBjukHpxK7d5bu8FrbH4IgIY/2a62VnhfXW5zAsSW7Y9
	 JT3pKdQEzmHxtF0z8DdZchE2ur6cGGffw3NM5korRQOKAm/SWu+WRzOSn7ujm/dIQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rDgxRpIYvJ+rSnNoM815HseAkUs5FGx8AwSmE23TA8Y=;
	b=jjrv6Fd78mxQXmgML4BVzq/dLZJUbUPpGi0XIrS434rWHN81Q9CjcUbANQbuu+G+SRwX
	 UIBqhoPHwGejV1OXVGEVhBfFnN/tJnB1HtMapNCSjvNikm4bgM7Kw8Of5s6MbHgzZhtE5
	 Yq6iNEN7iqrdnom7RcX3bJ+kiJMS/hd63CX+oddIXcNxTh88bRt3AFfOVdZ229XOhz7++
	 1VNJdkQVbx3xrdY6BxQ2wyDpOuoJPWTbl8cYnXd8IRrKXRiEdazNCbz0faHa/7X+IZacm
	 XNy6kBB13AcLiKcS1n7dJtnQ3tlhdqzGXfMlnaM6wyO0an/cpWg9qG1/ZDy2L0IoacQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xmf9FRfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF93606A31D;
	Wed, 16 Dec 2026 18:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xmf9FRfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28731F00936;
	Wed, 16 Dec 2026 18:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445397;
	bh=rDgxRpIYvJ+rSnNoM815HseAkUs5FGx8AwSmE23TA8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xmf9FRfFo61V3G/c9+q4csiebf8xB85KBJRhCnczof5jz7ytos6Z6LxqL5cVu8igB
	 JVmQeCavAzFeRVqhdzdhzEq5nHWAao9LCj5Orlh1OgF358cSrSAejcRN0NHknASYbt
	 x521mKRcQhjIA6PNaxzrnRrX9u5O1e7kQ7hgREfI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Qingye Zhao <zhaoqingye@honor.com>,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: [PATCH 6.1 444/540] cgroup: dont lose a task in css_task_iter when a migration fails
Date: Wed, 16 Dec 2026 15:51:41 +0100
Message-ID: <20261216145258.552676841@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

commit 32c7f8ae3bba90b86d2b93bc8bbcf97879be5bfb upstream.

A cgroup.procs reader can miss a process that never left the cgroup.
With processes 148, 150 and 151 in src:

  read one byte of src/cgroup.procs
  echo 151 > empty/cgroup.procs        fails with ENOSPC
  read the rest                        "148 150", 151 is missing

Since commit 5ee01f1a7343 ("cgroup: fix race between task migration and
iteration"), cgroup_migrate_add_task() skips an iterator past a task
before it moves the task to mg_tasks. If the task was the last one on
->tasks, the iterator stops at the head of ->tasks and goes to mg_tasks
next. If the migration then fails, out_release_tset splices mg_tasks
back onto the tail of ->tasks. The iterator finds mg_tasks empty and
moves on to the next css_set, so it never returns the task.

Any task walk that doesn't hold cgroup_mutex can miss a task this way.
cgroup.procs reads are the easiest case, because they keep the iterator
between reads. A ->can_attach() callback can fail the migration, for
example cpuset's for a cgroup without CPUs.

Point such an iterator at the first task that is moved back. The
iterator can then return a task twice, which a migration to a css_set
it hasn't walked yet can already cause.

The selftest added later in this series fails without this patch.

Fixes: 5ee01f1a7343 ("cgroup: fix race between task migration and iteration")
Reported-by: Tejun Heo <tj@kernel.org>
Closes: https://lore.kernel.org/r/a6553d7921f3f47b7b890bfd232de644@kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-241838@kernel.org
Cc: Qingye Zhao <zhaoqingye@honor.com>
Cc: stable@vger.kernel.org
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/cgroup/cgroup.c |   31 ++++++++++++++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -908,6 +908,35 @@ static void css_set_skip_task_iters(stru
 }
 
 /**
+ * css_set_splice_mg_tasks - move the tasks on a css_set's mg_tasks to its tasks
+ * @cset: css_set of interest
+ *
+ * The tasks go to the tail of @cset->tasks.  An iterator that is done with
+ * @cset->tasks and is about to move on to @cset->mg_tasks would miss them.
+ * This happens when cgroup_migrate_add_task() skipped the iterator past the
+ * last task on @cset->tasks and the migration then failed.  Point such an
+ * iterator at the first task that is moved.  It may return tasks that it
+ * returned before, as it may when a task migrates to a css_set it hasn't
+ * walked yet.
+ */
+static void css_set_splice_mg_tasks(struct css_set *cset)
+{
+	struct css_task_iter *it;
+
+	lockdep_assert_held(&css_set_lock);
+
+	if (list_empty(&cset->mg_tasks))
+		return;
+
+	/* only a skipped iterator stops at the head, see css_task_iter_skip() */
+	list_for_each_entry(it, &cset->task_iters, iters_node)
+		if (it->task_pos == &cset->tasks)
+			it->task_pos = cset->mg_tasks.next;
+
+	list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
+}
+
+/**
  * css_set_move_task - move a task from one css_set to another
  * @task: task being moved
  * @from_cset: css_set @task currently belongs to (may be NULL)
@@ -2684,7 +2713,7 @@ out_release_tset:
 	spin_lock_irq(&css_set_lock);
 	list_splice_init(&tset->dst_csets, &tset->src_csets);
 	list_for_each_entry_safe(cset, tmp_cset, &tset->src_csets, mg_node) {
-		list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
+		css_set_splice_mg_tasks(cset);
 		list_del_init(&cset->mg_node);
 	}
 	spin_unlock_irq(&css_set_lock);


