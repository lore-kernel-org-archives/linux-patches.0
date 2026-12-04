Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383697;
	b=Nb1brZjbHk5cPn0X1+kYeeU345TF23czVBb9cw+3uBra2r37J6lusvxR6sgkZb5NC+2i
	 AdF5CW7QBvr5z7PaCS5MY8eu1OxgpW3GN1RVFgtpRZH7OKxadaOkIM9iCBvYBN0AW8j9E
	 qx7kNS6Lb/tiIfSUZ0QUmy6EsjSEJyBBUtd+5pyBe5bB/ewLUgaFdxLSCHOi1k/L4t6iG
	 qefvA/8VxjfKfCEn71o70aZknYNDAvBQs4cWWTfBg9qUrQEbtz48aBv+FnUmb3+temxzQ
	 BTirbEKQX1qVnGVz8MDWrQAph9SJvQh1MDsEtHZmAnbNAFj9vVfLTHJJvXgAHMMMMZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ysfQPwhulL5imKndREKygpg/o/AHxp9l+u4JOdC+aPY=;
	b=i/uscXcXifZg8s8U83CuzvbeGfuYGmrh+5uosvTNNjRi28cY8uZHmqVFsJN3ILjrPxcf
	 q4piDzgPbMdOduGLgQ8mLjgAJ0jKmDjVAlx1Mhi5V3ylhEE8UOwqXFDRXBR9hZHUgBsE5
	 Fi500Aj/6F9aJWXWQWvAlfOwLG4uZ7wHirOBwZo9LRjcSnHGum1O1xNeixctRY72mq274
	 Aga9vwMK2ioc0jKiemWydQ9jbdG32LHhVtg/o9DtQHmO+NiVSP+ujEglZhOUdZshq5JNO
	 0hsHmTeSHPtcMTbL7LwoxoopMhRKa7xNCaz/V3SFabCmoFLLUs1DELGvh7syAuIOs9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGU77OZD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9D8606A32F;
	Fri,  4 Dec 2026 11:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGU77OZD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE32E1F00897;
	Fri,  4 Dec 2026 11:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383697;
	bh=ysfQPwhulL5imKndREKygpg/o/AHxp9l+u4JOdC+aPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tGU77OZD8+/SGikx6EBHXZzD/oLrq+sHInSvKrOPqRYJYeU143nS9rP4aA27m7oyR
	 DONmBmXZsnSr0A6nPq0daOz5rggYBuT8W5uHYydey+UUPKYlDMlqJ56OJxWBcICg3S
	 9UNA2sIt67HS+KXSXU5kS6Yw8FweKHDGfYKcoU08=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Francis <David.Francis@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 334/555] drm/amdkfd: Acquire cwsr buffer during CRIU resume
Date: Fri,  4 Dec 2026 19:06:17 +0900
Message-ID: <20261204100622.640893415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: David Francis <David.Francis@amd.com>

commit 86aa8332ab2b2296cda98cde189e2ec539c4e1b3 upstream.

In normal kfd queue create, a reference to the cwsr svm range
is acquired so that this buffer is not freed from underneath the
queue. We weren't doing that.

After svm ranges are restored in RESUME phase of CRIU, go through
all the queues and acquire a reference to the cwsr.

Signed-off-by: David Francis <David.Francis@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 5a00bdd267a5d87307f9aaddabf550f2410c9d40)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c               |    2 +
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h                  |    3 +
 drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c |   32 +++++++++++++++++
 drivers/gpu/drm/amd/amdkfd/kfd_queue.c                 |    4 +-
 4 files changed, 39 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -2689,6 +2689,8 @@ static int criu_resume(struct file *file
 		goto exit;
 	}
 
+	kfd_criu_resume_queues(target);
+
 	ret =  amdgpu_amdkfd_criu_resume(target->kgd_process_info);
 	if (ret)
 		pr_err("amdgpu_amdkfd_criu_resume failed for %i\n", args->pid);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1323,6 +1323,8 @@ int kfd_criu_restore_event(struct file *
 			   uint8_t __user *user_priv_data,
 			   uint64_t *priv_data_offset,
 			   uint64_t max_priv_data_size);
+
+int kfd_criu_resume_queues(struct kfd_process *p);
 /* CRIU - End */
 
 /* Queue Context Management */
@@ -1339,6 +1341,7 @@ void kfd_queue_unref_bo_va(struct amdgpu
 int kfd_queue_unref_bo_vas(struct kfd_process_device *pdd,
 			   struct queue_properties *properties);
 void kfd_queue_ctx_save_restore_size(struct kfd_topology_device *dev);
+int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size);
 
 struct mqd_manager *mqd_manager_init_cik(enum KFD_MQD_TYPE type,
 		struct kfd_node *dev);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -1107,6 +1107,38 @@ exit:
 	return ret;
 }
 
+int kfd_criu_resume_queues(struct kfd_process *p)
+{
+	int ret, i;
+	u64 total_cwsr_size;
+
+	for (i = 0; i < p->n_pdds; i++) {
+		struct kfd_process_device *pdd = p->pdds[i];
+		struct kfd_topology_device *topo_dev;
+		struct queue *q;
+
+		topo_dev = kfd_topology_device_by_id(pdd->dev->id);
+
+		list_for_each_entry(q, &pdd->qpd.queues_list, list) {
+			total_cwsr_size = q->properties.ctx_save_restore_area_size +
+					  topo_dev->node_props.debug_memory_size;
+			if (check_mul_overflow(total_cwsr_size,
+					       NUM_XCC(pdd->dev->xcc_mask),
+					       &total_cwsr_size))
+				return -EINVAL;
+			total_cwsr_size = ALIGN(total_cwsr_size, PAGE_SIZE);
+
+			ret = kfd_queue_buffer_svm_get(pdd, q->properties.ctx_save_restore_area_address,
+						       total_cwsr_size);
+			if (ret)
+				return ret;
+		}
+
+	}
+
+	return 0;
+}
+
 int pqm_get_queue_checkpoint_info(struct process_queue_manager *pqm,
 				  unsigned int qid,
 				  uint32_t *mqd_size,
--- a/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_queue.c
@@ -88,7 +88,7 @@ void uninit_queue(struct queue *q)
 
 #if IS_ENABLED(CONFIG_HSA_AMD_SVM)
 
-static int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
+int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
 {
 	struct kfd_process *p = pdd->process;
 	struct list_head update_list;
@@ -183,7 +183,7 @@ static void kfd_queue_buffer_svm_put(str
 }
 #else
 
-static int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
+int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
 {
 	return -EINVAL;
 }


