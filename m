Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443764;
	b=TT5yFqJ1gzhN+fQTDh1d2UMDLtfHMsk0zEOd3SAa1SZYrOmHS+qe8aUocWxbaiE6ssw1
	 nTcrxt6KfyHjDVGWEKFRQ2HBTXIppvDBTRfAf0+SSnJOdlKLb489F/Q22EEMLDt8AARvg
	 VCmNkwyRlicakRk/XPLY3XAxoe567ikUnHb6X/Y4ZAnhGMrBjalt92VmXqWqC2BXYiLLS
	 Ai1KXDVlIm96sgMWpHkO/71b3OYdI1PngdvTZ2THXVTPC5EvjSDictxVkSuEyFC+TY0U/
	 iW7pCoF8vmxvL81cjZtiMXCLCS4uCbKenp58rKzh7J9LQ6+jYzsm4bR6q5C847BsCew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H6CXIJJAAVvLpLegvA43Dkx7WepemVss+mWPSGM577U=;
	b=bewTQtM+bO/0/n3LMgbmhGLUDQafx6v44sket3BMqeNXBUbjrvbpcSXpbxFHDZYQemaV
	 ZBqSWXKoOTWSKgx93k3zUCSSsRCYgRd6twPkci9thwNz8DECqmJX36tI3VptuskfV/FD1
	 Ruy2whf2I46vmkOY0ZrVZfZhOlAY6If7AmSBGMLm7Lma+7TlwfghkFx79L/pHeqt4R0CH
	 9JHTTp9N62aCLCVJrAwwi0EVWRQsbXv6ipSICIC+dmpL6SvxjFt3sWufaI0kL1bKu5xiz
	 OfCQRO8doiyeV2s8oaBUbrLtbO+WjUMePi1Z7RvXzDhzJAe0MffhEO03TuIHWw5igaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qeT8ZZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2956606A326;
	Wed, 16 Dec 2026 17:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qeT8ZZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35B111F00936;
	Wed, 16 Dec 2026 17:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443764;
	bh=H6CXIJJAAVvLpLegvA43Dkx7WepemVss+mWPSGM577U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0qeT8ZZIpMOKIRQ7HOoBVnS4/N28hGdW0mgYQWN2lXul7stELnbm7Q7LyPQk1bI51
	 PlgVemGNidbQk1qFK3lyJSgb0OPqItr9Gvj918+sThO/RV8ALmykO7lHgm8zWYpG4t
	 zyJcRLmswlNkwFDPseqAUisQCOL8qWzCf+y+7u8Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Qingye Zhao <zhaoqingye@honor.com>,
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: [PATCH 6.6 503/631] cgroup: dont lose a task in css_task_iter when a migration fails
Date: Wed, 16 Dec 2026 15:51:19 +0100
Message-ID: <20261216145307.564056251@linuxfoundation.org>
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
@@ -875,6 +875,35 @@ static void css_set_skip_task_iters(stru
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
@@ -2622,7 +2651,7 @@ out_release_tset:
 	spin_lock_irq(&css_set_lock);
 	list_splice_init(&tset->dst_csets, &tset->src_csets);
 	list_for_each_entry_safe(cset, tmp_cset, &tset->src_csets, mg_node) {
-		list_splice_tail_init(&cset->mg_tasks, &cset->tasks);
+		css_set_splice_mg_tasks(cset);
 		list_del_init(&cset->mg_node);
 	}
 	spin_unlock_irq(&css_set_lock);


