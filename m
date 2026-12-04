Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380720;
	b=19VFga17PMcFCITIcqSVI4GU6P7RonGnb1V8zd1cgWF1jibh692LCPjk74J6SOchS+O5
	 y32DfzHgIKF/Cbu1bsv7frpP3OQ1dUa0n9juqnmIR27XXoqGZ1jUK3lDIDbRNopbI9dNj
	 TYJCqns5OdERSVlQOuPK8xiEsmCO/DCZYfy+Pj67yPO+drW18FNo6WS1E/k8+CGRssYoy
	 vdlsxRlKEMZtT8QpKAqC+y45qOpHe9q0atcTm2WaDSNaBAE5s9OzGq78Yc6V9kmFoAeP7
	 ttusrq0ERWZ6xf36Fo43tW7WDx6s18IrkMXxv/JO+IzW28x6FzFGap/UCjtSrLmFY7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXYQOhkU9M5foagiVYws97iJgenGzH3y55GqvwqP+rs=;
	b=roAvDbDwwTUEGrkLiHWpK6QFSopvcrxXa3ahkYEOH/DyoW0u/HOxW3FUMjj5se5E/a9z
	 TSGb1EgviWIAHwwWHsoY2cVuBUKM7Bb8cWF2n9+WAj6Qbo8l1wvIN0NqaNJoPvZLQXu0H
	 zxAI9y2SLp/oumy8/8X4m++BwwSG7bBdos2hUGzwvBGa4hFfXVO1XKeQ0CB1bRqP5K0Bf
	 3D9Tx5qMG6Jid2Sv7wHSo5/OAuF3U30DQrFMZAx7uxvKph+MHY69dptrTT0WXUJ7ZIeRe
	 tmdiPI8/C4ruyzKDebvIxn4XmdS+NSCrHiX7Cr1yIQbL7oEHlXVqp6+SHf/WVQ2sh+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GdlCjnsi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD0A606A322;
	Fri,  4 Dec 2026 10:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GdlCjnsi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B921F000C2;
	Fri,  4 Dec 2026 10:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380720;
	bh=GXYQOhkU9M5foagiVYws97iJgenGzH3y55GqvwqP+rs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GdlCjnsiN2JLpGw7py1d4etUQzCNkZcEaqU918+msfXGfFzcsU3MVibP65+dZk2DA
	 RH+FW2csmZLzyNMG+WDo4acoLTbWptyeUAelTESkh0fWS54j0NaeZHUO274H7I1rHE
	 RU/outVQLXVzCoTSYFSXzmFzLfNwNud5VBkWQNXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Francis <David.Francis@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 393/742] drm/amdkfd: Acquire cwsr buffer during CRIU resume
Date: Fri,  4 Dec 2026 19:04:17 +0900
Message-ID: <20261204100645.530370975@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -2863,6 +2863,8 @@ static int criu_resume(struct file *file
 		goto exit;
 	}
 
+	kfd_criu_resume_queues(target);
+
 	ret =  amdgpu_amdkfd_criu_resume(target->kgd_process_info);
 	if (ret)
 		pr_err("amdgpu_amdkfd_criu_resume failed for %i\n", args->pid);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1376,6 +1376,8 @@ int kfd_criu_restore_event(struct file *
 			   uint8_t __user *user_priv_data,
 			   uint64_t *priv_data_offset,
 			   uint64_t max_priv_data_size);
+
+int kfd_criu_resume_queues(struct kfd_process *p);
 /* CRIU - End */
 
 /* Queue Context Management */
@@ -1392,6 +1394,7 @@ void kfd_queue_unref_bo_va(struct amdgpu
 int kfd_queue_unref_bo_vas(struct kfd_process_device *pdd,
 			   struct queue_properties *properties);
 void kfd_queue_ctx_save_restore_size(struct kfd_topology_device *dev);
+int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size);
 
 struct mqd_manager *mqd_manager_init_cik(enum KFD_MQD_TYPE type,
 		struct kfd_node *dev);
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -1122,6 +1122,38 @@ exit:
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
@@ -182,7 +182,7 @@ static void kfd_queue_buffer_svm_put(str
 }
 #else
 
-static int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
+int kfd_queue_buffer_svm_get(struct kfd_process_device *pdd, u64 addr, u64 size)
 {
 	return -EINVAL;
 }


