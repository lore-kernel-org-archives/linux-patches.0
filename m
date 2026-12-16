Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435293;
	b=4q1pQMtCtgGSmcx21H2j9uFbFyWAqYtjZyj06eKjOXX9ckeFJmsGLwGBLjwRq2C3rdJM
	 YBGsFCLv4UG1XsZrXKZ4sFJV/X1QIPDgSwaX/fOMKKG0fzJBUe+3SAPhwhFBK7ZGumMmh
	 IBg5/7P3vJ57wqQgliXhookJuIg1GZjE8xWJGD5V4C4zBcsfVIpFtgw6gr5LSTFSMxw65
	 xELRGNnFsRqnrk/zTwsXzngaUnLabFP9xa1bVpBD53Ma7NmXKX60Y8bsFNBOjwLo+TT/1
	 QSV91Tp43pued5YVyZ751Fke32OHESnQspFbUi3N7R74e/iaUz5YUC7Zm7p1gc2XZ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6Y6vby7sNkGKQPNCIuzUcXpU7cg4GTVPF8LbJM/8oPk=;
	b=yUyt66IR/+dx3cq/bTamh9FDA4gMwmPTV45wKMoeah/upPaV7jeSIG0H4lx8JvefQa8g
	 vTsLt/d3HDAC3b7cpitiFSZrHBvxyiOqcJvvbCJZZsIVHlhl3IatEloVzawgpSCYQB8CJ
	 BV+OUdrA78QVQEFCk69rPuP0i//9dIYLQREo8ZaqyUF5ibHfvBXvgq0Zzok3NT03Ks+yX
	 UXE1C95kVbQ16kVitKatQxCT/ftSgers6veS9w5QvbezVgMPLbF1ecDVuWTlaeJEfRBqB
	 +ez3JFaTeC/C2sQkiFRhPArcG9FYZ1LIYNzYhVNPsmLEmNXNIt+HD5Q0GaXpuy1ffnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owmbucUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69942606A320;
	Wed, 16 Dec 2026 15:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=owmbucUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB8471F01565;
	Wed, 16 Dec 2026 15:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435293;
	bh=6Y6vby7sNkGKQPNCIuzUcXpU7cg4GTVPF8LbJM/8oPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=owmbucUDFaFxvGKKjVv9pA3svaxRenqsLwtkutKXsa3DIl38f/Yg8mKwdYDGz62mK
	 F0EdeJCjNAIGN9vRSJugRUWhyRo0r2BxdZIK81RJ5z2cVKcksR17/VUdLUJdqvAheu
	 djzACu9t0sgUkpAbagfo09Eum8NvkAwYJ2wZjeNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hongyan Xu <getshell@seu.edu.cn>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0647/1124] drm/amdkfd: fix use-after-free in create_process() error path
Date: Wed, 16 Dec 2026 15:46:28 +0100
Message-ID: <20261216145358.859504339@linuxfoundation.org>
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

From: Hongyan Xu <getshell@seu.edu.cn>

commit 389ce3e5088d5156921fba809f759dc778d834b4 upstream.

create_process() publishes the process in kfd_processes_table before its
last failing call (alloc_notifier() must find it there), and its error path
frees it with a bare kfree(), ignoring the refcount.  find_process() takes
its reference inside the sRCU critical section but callers use the process
after leaving it, so synchronize_srcu() misses them, and the error path
cannot unref once either: it holds two (kref_init() and the one keeping
free_notifier() from starting kfd_process_wq_release()).

Release the process as soon as it is visible: take the lead thread
reference right after lead_thread is assigned, run ida_init() before
mmu_notifier_get(), so the release work is safe on a half-built object.
The published error paths unlink with hash_del_rcu(), synchronize_srcu()
and drop both references, so the last one runs kfd_process_wq_release().
Both labels hold exactly two references, so nothing is freed early and no
path falls into the unwind the unpublished labels keep, now with
put_task_struct()).  Restore pqm_uninit() (kfd_process_queue_manager.c):
pqm_init()'s 128 byte queue slot bitmap leaked per failure.

Fixes: 3248b6d3cbcd ("drm/amdkfd: Use mmu_notifier_get")
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
[Felix: dropped changes in kfd_debugfs.c, fixed by a previous patch]
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit b5528ff019b07caa7bd1f938a35391528b26dfdb)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |   46 ++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1674,6 +1674,11 @@ struct kfd_process *create_process(const
 	mutex_init(&process->mutex);
 	process->mm = thread->mm;
 	process->lead_thread = thread->group_leader;
+	/*
+	 * Take the reference on the lead thread before the process can be
+	 * released through kfd_process_wq_release(), which drops it again.
+	 */
+	get_task_struct(process->lead_thread);
 	process->n_pdds = 0;
 	process->queues_paused = false;
 
@@ -1723,13 +1728,17 @@ struct kfd_process *create_process(const
 	 */
 	if (primary) {
 		process->context_id = KFD_CONTEXT_ID_PRIMARY;
+		/*
+		 * Must be initialized before the process can be given to
+		 * kfd_process_wq_release(), which destroys it.
+		 */
+		ida_init(&process->id_table);
 		mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
 		if (IS_ERR(mn)) {
 			err = PTR_ERR(mn);
 			goto err_register_notifier;
 		}
 		BUG_ON(mn != &process->mmu_notifier);
-		ida_init(&process->id_table);
 	}
 
 	err = kfd_process_alloc_id(process);
@@ -1739,7 +1748,6 @@ struct kfd_process *create_process(const
 	}
 
 	kfd_unref_process(process);
-	get_task_struct(process->lead_thread);
 
 	INIT_WORK(&process->debug_event_workarea, debug_event_write_work_handler);
 
@@ -1747,8 +1755,39 @@ struct kfd_process *create_process(const
 
 err_alloc_id:
 err_register_notifier:
+	/*
+	 * The process is already in kfd_processes_table, so find_process()
+	 * may have handed it out with a reference taken on it.  Unlink it
+	 * and wait for the readers that are still walking the table before
+	 * dropping the references held here: afterwards no new reference
+	 * can be taken and the ones already taken keep the process alive.
+	 * The memory is then freed by kfd_process_wq_release() when the
+	 * last reference is dropped.
+	 */
 	hash_del_rcu(&process->kfd_processes);
-	svm_range_list_fini(process);
+	synchronize_srcu(&kfd_processes_srcu);
+
+	/*
+	 * kfd_process_wq_release() frees the memory, but it does not
+	 * destroy the queue manager: on the normal path that is done by
+	 * kfd_process_notifier_release_internal(), which neither of these
+	 * two error paths can reach, because no mmu notifier was
+	 * registered for the process.  The process is unlinked and no
+	 * reader can reach the pqm any more, so destroy it here, before
+	 * the references are dropped.
+	 */
+	pqm_uninit(&process->pqm);
+
+	/*
+	 * Drop the reference that keeps a failing free_notifier() from
+	 * starting kfd_process_wq_release() and the one taken by
+	 * kref_init().
+	 */
+	kfd_unref_process(process);
+	kfd_unref_process(process);
+
+	return ERR_PTR(err);
+
 err_init_svm_range_list:
 	kfd_process_free_outstanding_kfd_bos(process);
 	kfd_process_destroy_pdds(process);
@@ -1758,6 +1797,7 @@ err_process_pqm_init:
 	kfd_event_free_process(process);
 err_event_init:
 	mutex_destroy(&process->mutex);
+	put_task_struct(process->lead_thread);
 	kfree(process);
 err_alloc_process:
 	return ERR_PTR(err);


