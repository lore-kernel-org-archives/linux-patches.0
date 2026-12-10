Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913203;
	b=pxPocvEeHgsnr9ldgIMGuU9zLwYK1RVnn8rwOJeaEZBknG0KY1KqgYVQlVxl267dw9Sg
	 ZfjO7XiJPRbUOGWBvckgO04SP8NXYJBJQAdXen/3aLNwQTibQfP3hFiHwdoryzVE1cU4S
	 LMh2alduPhwUVTg2NdcfFququwOz8MX5ZSB2w/SofoUUEG8NjPhgCAnwaPdA85JDYeWlo
	 Ah5kxW1NoeBeWL39fozFu6pEZ4pQDbR/FoS9KdfhemQUJ2cxESwoxpV4csQmPlqtHZ94T
	 M7ycDIiL15zpQnk+YDs3doKXEHNzuUNh/wT7bLo5EgFs1NYB5ItxCPcjQiTfSOigoTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kRRqpSlvr30Pr/bq8Onp1AoGXwZ/mYQ2ySigc20FQUA=;
	b=Zvmuuwb8hartYYOPZHVhYzvKvVIEaJxFa+VBeJI0dLqeF4+2UhmZJJBow99GvO56yGm7
	 28P5muLNMsbhBpzma0s3GDE2MXcUrp630NqqOfbPLE032wwYEAbJ/1BZsI0iv3Cl8v4Pm
	 SBfi1oI+kTwTXwUG0N9GRHcOroLeaAhppIndwdU9LLCWAnaGBF++JpXH38hfT9TEx4aTq
	 +Wegt7uDM87oQaf3/ScozrYKM+tlCowi4lQLXPtEOOOo4ZS7zM0NzYUyW+pQXLJYxoOAg
	 Kuh6N8UqUR4/f1uwEn2vSZs4aCKAhyyt5NITBISRUbqFSPj99J3aUEkYTFSF9G1bbTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obuzArlj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AAE606A338;
	Thu, 10 Dec 2026 14:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=obuzArlj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BCC1F00A06;
	Thu, 10 Dec 2026 14:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913203;
	bh=kRRqpSlvr30Pr/bq8Onp1AoGXwZ/mYQ2ySigc20FQUA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=obuzArljk56H0ITZpXZrFdA78cKqjPAYfbv9LYIa1YrlvnhA4xZLGwNluMP2MBRv0
	 x6bqJLMIp/MqfRigT9OXUiIgZAIhfYkeJzVxC5JTNW1fNQRkW5LRZcReA3f32G+yM+
	 T9JoVSzxQ6vmka1bfYSZCoaI9/IUmmt2ZYpwhqz4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Francis <David.Francis@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 429/588] drm/amdkfd: Acquire buffers in CRIU queue restore (again)
Date: Thu, 10 Dec 2026 14:38:21 +0100
Message-ID: <20261210134042.855408459@linuxfoundation.org>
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

From: David Francis <David.Francis@amd.com>

[ Upstream commit 37820a7c716636b6ea499cc73875617886f4377f ]

CRIU queue restore doesn't acquire the bo buffers in the same way
normal queue creation does. In normal queue creation, the driver
gets an additional reference on the queue's underlying buffers
that lasts until the queue is destroyed; this prevents the
queue's buffers from being removed from underneath it.

Acquire them, but don't get the svm bo. SVM isn't yet fully
restored by this point in CRIU and so there's no svm range to get.
This will be addressed in the next patch.

v2: Don't use checkpoint ctl_stack_size
v5: Also avoid cwsr in criu failure path

Signed-off-by: David Francis <David.Francis@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 56ca6fb5b148eb045aef34c4e05f1f56864611d5)
Cc: stable@vger.kernel.org
[ sashal: adapted the new is_criu signature at existing CRIU restore call sites, since earlier backports already added the acquire call and error handling that upstream adds here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c            |  4 ++--
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h               |  4 ++--
 .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c  |  8 ++++----
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c              | 13 ++++++++++---
 4 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index 4560858f55210..76075deb36911 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -358,7 +358,7 @@ static int kfd_ioctl_create_queue(struct file *filep, struct kfd_process *p,
 		goto err_bind_process;
 	}
 
-	err = kfd_queue_acquire_buffers(pdd, &q_properties);
+	err = kfd_queue_acquire_buffers(pdd, &q_properties, false);
 	if (err) {
 		pr_debug("failed to acquire user queue buffers\n");
 		goto err_acquire_queue_buf;
@@ -403,7 +403,7 @@ static int kfd_ioctl_create_queue(struct file *filep, struct kfd_process *p,
 
 err_create_queue:
 	kfd_queue_unref_bo_vas(pdd, &q_properties);
-	kfd_queue_release_buffers(pdd, &q_properties);
+	kfd_queue_release_buffers(pdd, &q_properties, false);
 err_acquire_queue_buf:
 err_sdma_engine_id:
 err_bind_process:
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 401f5bc225483..ab13a73960d96 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1342,8 +1342,8 @@ void print_queue(struct queue *q);
 int kfd_queue_buffer_get(struct amdgpu_vm *vm, void __user *addr, struct amdgpu_bo **pbo,
 			 u64 expected_size);
 void kfd_queue_buffer_put(struct amdgpu_bo **bo);
-int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_properties *properties);
-int kfd_queue_release_buffers(struct kfd_process_device *pdd, struct queue_properties *properties);
+int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_properties *properties, bool is_criu);
+int kfd_queue_release_buffers(struct kfd_process_device *pdd, struct queue_properties *properties, bool is_criu);
 void kfd_queue_unref_bo_va(struct amdgpu_vm *vm, struct amdgpu_bo **bo);
 int kfd_queue_unref_bo_vas(struct kfd_process_device *pdd,
 			   struct queue_properties *properties);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 17ccc209b3986..5921bce55a1a5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -225,7 +225,7 @@ void pqm_uninit(struct process_queue_manager *pqm)
 										     pqm->process);
 			if (pdd) {
 				kfd_queue_unref_bo_vas(pdd, &pqn->q->properties);
-				kfd_queue_release_buffers(pdd, &pqn->q->properties);
+				kfd_queue_release_buffers(pdd, &pqn->q->properties, false);
 			} else {
 				WARN_ON(!pdd);
 			}
@@ -558,7 +558,7 @@ int pqm_destroy_queue(struct process_queue_manager *pqm, unsigned int qid)
 				goto err_destroy_queue;
 		}
 		kfd_procfs_del_queue(pqn->q);
-		kfd_queue_release_buffers(pdd, &pqn->q->properties);
+		kfd_queue_release_buffers(pdd, &pqn->q->properties, false);
 		pqm_clean_queue_resource(pqm, pqn);
 		uninit_queue(pqn->q);
 	}
@@ -1077,7 +1077,7 @@ int kfd_criu_restore_queue(struct kfd_process *p,
 	mqd = q_extra_data;
 	ctl_stack = mqd + q_data->mqd_size;
 
-	ret = kfd_queue_acquire_buffers(pdd, &qp);
+	ret = kfd_queue_acquire_buffers(pdd, &qp, true);
 	if (ret) {
 		pr_debug("failed to acquire user queue buffers for CRIU\n");
 		goto exit;
@@ -1088,7 +1088,7 @@ int kfd_criu_restore_queue(struct kfd_process *p,
 	ret = pqm_create_queue(&p->pqm, pdd->dev, &qp, &queue_id, q_data, mqd, ctl_stack, NULL);
 	if (ret) {
 		kfd_queue_unref_bo_vas(pdd, &qp);
-		kfd_queue_release_buffers(pdd, &qp);
+		kfd_queue_release_buffers(pdd, &qp, true);
 		pr_err("Failed to create new queue err:%d\n", ret);
 		goto exit;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_queue.c b/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
index 4fee5303e52fa..b201f4c3aa4cd 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
@@ -240,7 +240,7 @@ static void kfd_queue_put_bos(struct queue_properties *properties)
 	kfd_queue_buffer_put(&properties->cwsr_bo);
 }
 
-int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_properties *properties)
+int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_properties *properties, bool is_criu)
 {
 	struct kfd_topology_device *topo_dev;
 	u64 expected_queue_size;
@@ -332,6 +332,12 @@ int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_prope
 
 	amdgpu_bo_unreserve(vm->root.bo);
 
+	/* CRIU svm buffers are restored at a later stage than queues. They'll be in
+	 * before the queue is actually used, so no risk here
+	 */
+	if (is_criu)
+		return 0;
+
 	err = kfd_queue_buffer_svm_get(pdd, properties->ctx_save_restore_area_address,
 				       total_cwsr_size);
 	if (err)
@@ -360,7 +366,7 @@ int kfd_queue_acquire_buffers(struct kfd_process_device *pdd, struct queue_prope
 	return err;
 }
 
-int kfd_queue_release_buffers(struct kfd_process_device *pdd, struct queue_properties *properties)
+int kfd_queue_release_buffers(struct kfd_process_device *pdd, struct queue_properties *properties, bool is_criu)
 {
 	struct kfd_topology_device *topo_dev;
 	u64 total_cwsr_size;
@@ -378,7 +384,8 @@ int kfd_queue_release_buffers(struct kfd_process_device *pdd, struct queue_prope
 		return -EINVAL;
 	total_cwsr_size = ALIGN(total_cwsr_size, PAGE_SIZE);
 
-	kfd_queue_buffer_svm_put(pdd, properties->ctx_save_restore_area_address, total_cwsr_size);
+	if (!is_criu)
+		kfd_queue_buffer_svm_put(pdd, properties->ctx_save_restore_area_address, total_cwsr_size);
 	return 0;
 }
 
-- 
2.53.0



