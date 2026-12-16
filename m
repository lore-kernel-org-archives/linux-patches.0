Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440062;
	b=Q/qsYDz6nNRKeezxKMNtDV6LBOpwe8DeRGv6ifE9ZQjNDib5milOYhlhG4eRTsjQQGTS
	 7/VUelNKo+oM2arY3FzG3lJ3RpA4VxR6FLFBA+oGlVxHTaL7x8ksx9NCU7hQqID5xAZnB
	 t0LUkyG3Eq6SLNFHHJD4u3YiF+Sa9GiB+d7dRCo7oJCPFraIrr5S+igGbrq3lOB8IbXA9
	 lB26/Ygzp6cdiJ/kkmxZF4QbNGPawaoyZhdsHVgB7QNWiNL6jyzxJVmmIMI34PfGw9EzA
	 H4Ei+xRcS9jfLdi8kQS/7ZClc52bPymOwzz1v2Uv2Os8ssIenRePSKit/fZszFcmYTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pefAtMrpR55J+4JmNcXeiEOpV+gLnYd+YGaVm8h73sg=;
	b=l/i+NDPR7GpGrnsMjxQc0/tCcXDyswntb+YL5luet595J2qvcv2Lrqhf7XkGqxtpixRd
	 1zWNRGgdsVxbww7t3EqosQ25zb8GMnTMB3R90tVe4Z+XPY6sTzwfukzzPZEoBKp0Q+GW3
	 +khEElg/4vz/mm5Q3qy31PUeJs69yza0tj6XqXD4SjCMA5jpLd77u1pY+PPVA/y/Wh/vb
	 q2JrbyJH+FCb9ZTJRbqrImFztq1s24JG2tAqzJDHsfZqKaq4ixIMJ6FSley0BOmZ1w80O
	 plpVsZdZW7LuSn5MEKUHOWcxbuhfbsThJtWbU6TTBxdfAcIFJ1+ihGkf93KfdawBVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RgRuFzoX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA5D606A31D;
	Wed, 16 Dec 2026 16:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RgRuFzoX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4A61F00936;
	Wed, 16 Dec 2026 16:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440061;
	bh=pefAtMrpR55J+4JmNcXeiEOpV+gLnYd+YGaVm8h73sg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RgRuFzoXFRcDyMhGzcWagQ71G58Yz7uJ225MTYzCNIaS67QhCCqoZkz0yEKYASuS6
	 L7qm9sO5jgbwJsE7q3uWmIv3icp7dvbBgAHmozpWTRjA0HJx4M/lWQWXpGlg/d1Gjl
	 amqaxikltpNUYudoF/wa0r3dO1Ri+/YA2ZtrIPns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 918/986] amdkfd: mark the first kfd_process as the primary one
Date: Wed, 16 Dec 2026 15:52:57 +0100
Message-ID: <20261216145350.981251840@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Zhu Lingshan <lingshan.zhu@amd.com>

[ Upstream commit 3272cd887f2bc27825a6c053ca174dbb6eabc636 ]

The first kfd_process is created through open(),
this commit marks it as the primary kfd_process
by assigning a primary id for its context_id.

Only the primary process should register the mmu_notifier.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |    5 +++++
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |   20 ++++++++++++--------
 2 files changed, 17 insertions(+), 8 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1031,9 +1031,14 @@ struct kfd_process {
 
 	/* if gpu page fault sent to KFD */
 	bool gpu_page_fault;
+
+	/*kfd context id */
+	u16 context_id;
 };
 
 #define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
+#define KFD_CONTEXT_ID_PRIMARY	0xFFFF
+
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -68,7 +68,7 @@ static struct workqueue_struct *kfd_rest
 static struct kfd_process *find_process(const struct task_struct *thread,
 					bool ref);
 static void kfd_process_ref_release(struct kref *ref);
-static struct kfd_process *create_process(const struct task_struct *thread);
+static struct kfd_process *create_process(const struct task_struct *thread, bool primary);
 
 static void evict_process_worker(struct work_struct *work);
 static void restore_process_worker(struct work_struct *work);
@@ -867,7 +867,7 @@ struct kfd_process *kfd_create_process(s
 	if (process) {
 		pr_debug("Process already found\n");
 	} else {
-		process = create_process(thread);
+		process = create_process(thread, true);
 		if (IS_ERR(process))
 			goto out;
 
@@ -1514,7 +1514,7 @@ void kfd_process_set_trap_debug_flag(str
  * On return the kfd_process is fully operational and will be freed when the
  * mm is released
  */
-static struct kfd_process *create_process(const struct task_struct *thread)
+static struct kfd_process *create_process(const struct task_struct *thread, bool primary)
 {
 	struct kfd_process *process;
 	struct mmu_notifier *mn;
@@ -1530,6 +1530,7 @@ static struct kfd_process *create_proces
 	process->lead_thread = thread->group_leader;
 	process->n_pdds = 0;
 	process->queues_paused = false;
+
 	INIT_DELAYED_WORK(&process->eviction_work, evict_process_worker);
 	INIT_DELAYED_WORK(&process->restore_work, restore_process_worker);
 	process->last_restore_timestamp = get_jiffies_64();
@@ -1573,12 +1574,15 @@ static struct kfd_process *create_proces
 	 * After this point, mmu_notifier_put will trigger the cleanup by
 	 * dropping the last process reference in the free_notifier.
 	 */
-	mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
-	if (IS_ERR(mn)) {
-		err = PTR_ERR(mn);
-		goto err_register_notifier;
+	if (primary) {
+		process->context_id = KFD_CONTEXT_ID_PRIMARY;
+		mn = mmu_notifier_get(&kfd_process_mmu_notifier_ops, process->mm);
+		if (IS_ERR(mn)) {
+			err = PTR_ERR(mn);
+			goto err_register_notifier;
+		}
+		BUG_ON(mn != &process->mmu_notifier);
 	}
-	BUG_ON(mn != &process->mmu_notifier);
 
 	kfd_unref_process(process);
 	get_task_struct(process->lead_thread);


