Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439972;
	b=HH36/pGCmmyPTylQX7UmSkV7KicbXC5xLOt48bpPxT9ibE8YpJSnspNgFt33WM8OgLeR
	 xLeHvhVyRLVnAxyI6/A8PTF1Pj5wXibCwe7f2Rt4yNHTVJN99vfotFFwojzU7Zu3sJihW
	 t2L+AGhcsVHTYNPpX1hiTOhSjEe1wR6CIRzsFVhHkbct0cBWyFG8WHRVKgsHrfIW0nHc9
	 xwvyUghVPZXzIEN/n2aVzJdpYrmo9BrFfaUgoNOrbvSTQf9kDa/MpU3scBlw3/e82wKPA
	 mNklSdiVItGV2OwUsMbmEZPTYxER+jAcgTBBe85zGI1tV/EXMwwaKu4cBZJsm9mruhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4zteBsLIluJTLmTBr11NnF/Ldp4e9YLNKU4YRxGY9WY=;
	b=ntesctJKO96IUlc6RIBCDpEkUoRsMDOj2nZ+kzt7KPKB7j9g2yheRkYOwVhUwWsd9jMW
	 KiZlGvsu8imu5jvcCijC2ZjOV3OJmniw+pERiUFMP622UPdo8vxzXsXU+j9bUuEMclwRo
	 YPURjQHqZ5b+mNVA89i7MCDAhPbcKHBGuOqgER9cJgZAUVkjBR3dZ7dB9ssRdHi74l+B9
	 L8QqvAN983yMm1kyYCWznVYMk+YfVuz24FkPveVp6L5d+pZ5j0PI+KnQ1woSOd87CeJrr
	 d7Ht3Lyt/r5So1iuHCNpJgq2O+J1+O3zPtGnh0rlSjkdrA4rzJpTPf3JP2P6olaUaCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwypZ20s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1EC606A31D;
	Wed, 16 Dec 2026 16:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OwypZ20s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C95101F00936;
	Wed, 16 Dec 2026 16:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439972;
	bh=4zteBsLIluJTLmTBr11NnF/Ldp4e9YLNKU4YRxGY9WY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwypZ20szrvPfQOiYGtl2gaoBsD7bg0mtPzqn1cB+zPqOJ/1qyxsUcGQAGcWsNMbO
	 KkjfStgaumUi50bZNOzipug7rNXbk7dYzA9QIRvu1DaB/MXaBtGgpgeeqks2zODK8d
	 vgbpFMuyMJGG3YWH48b0lJzQHqs+su8E+vuKXKoU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 880/986] drm/amdkfd: preserve the byte address when removing retry faults
Date: Wed, 16 Dec 2026 15:52:19 +0100
Message-ID: <20261216145350.043813175@linuxfoundation.org>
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

From: Aveline Noir <jm5905938@gmail.com>

commit f37d2c36832eb335b96c29cf41a1b5ac3e86de0a upstream.

svm_range_restore_pages() receives a CPU page number, but passes it
unchanged to amdgpu_gmc_filter_faults_remove() when recovery is deferred
or returns -EAGAIN. The software fault filter uses a byte address and
PASID as its key, so this can leave the fault filtered until the entry
ages out.

Pass the original byte address to svm_range_restore_pages() and derive
the CPU page number locally for range operations. Use the original
address for both filter removals. This also preserves the GPU subpage
offset when CPU pages are larger than the 4 KiB GPU page size.

Fixes: b3dc91f97317 ("drm/amdkfd: enable subsequent retry fault")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203586@kernel.org
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1686421350c18d4943a72e795846d114ea78bf05)
Cc: stable@vger.kernel.org
[ Aveline: Adjust the call to svm_range_restore_pages() for
  the older VM locking code. ]
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c   |    7 ++++---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.h   |    4 ++--
 3 files changed, 7 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -2976,7 +2976,7 @@ bool amdgpu_vm_handle_fault(struct amdgp
 		return false;
 
 	if (is_compute_context && !svm_range_restore_pages(adev, pasid, vmid,
-	    node_id, addr >> PAGE_SHIFT, ts, write_fault)) {
+	    node_id, addr, ts, write_fault)) {
 		amdgpu_bo_unref(&root);
 		return true;
 	}
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3070,8 +3070,9 @@ svm_fault_allowed(struct vm_area_struct
 int
 svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
 			uint32_t vmid, uint32_t node_id,
-			uint64_t addr, uint64_t ts, bool write_fault)
+			uint64_t fault_addr, uint64_t ts, bool write_fault)
 {
+	uint64_t addr = fault_addr >> PAGE_SHIFT;
 	unsigned long start, last, size;
 	struct mm_struct *mm = NULL;
 	struct svm_range_list *svms;
@@ -3186,7 +3187,7 @@ retry_write_locked:
 	mutex_lock(&prange->migrate_mutex);
 
 	if (svm_range_skip_recover(prange)) {
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 		goto out_unlock_range;
 	}
@@ -3290,7 +3291,7 @@ out:
 
 	if (r == -EAGAIN) {
 		pr_debug("recover vm fault later\n");
-		amdgpu_gmc_filter_faults_remove(node->adev, addr, pasid);
+		amdgpu_gmc_filter_faults_remove(node->adev, fault_addr, pasid);
 		r = 0;
 	}
 	return r;
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.h
@@ -174,7 +174,7 @@ int svm_range_vram_node_new(struct kfd_n
 			    bool clear);
 void svm_range_vram_node_free(struct svm_range *prange);
 int svm_range_restore_pages(struct amdgpu_device *adev, unsigned int pasid,
-			    uint32_t vmid, uint32_t node_id, uint64_t addr, uint64_t ts,
+			    uint32_t vmid, uint32_t node_id, uint64_t fault_addr, uint64_t ts,
 			    bool write_fault);
 int svm_range_schedule_evict_svm_bo(struct amdgpu_amdkfd_fence *fence);
 void svm_range_add_list_work(struct svm_range_list *svms,
@@ -225,7 +225,7 @@ static inline void svm_range_list_fini(s
 static inline int svm_range_restore_pages(struct amdgpu_device *adev,
 					  unsigned int pasid,
 					  uint32_t client_id, uint32_t node_id,
-					  uint64_t addr, uint64_t ts, bool write_fault)
+					  uint64_t fault_addr, uint64_t ts, bool write_fault)
 {
 	return -EFAULT;
 }


