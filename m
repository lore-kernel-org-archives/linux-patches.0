Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441657;
	b=Ean1sVDCPlLRhCCa8WOH0VGH0JhzL9ipWaiA3wZ/e1NYGJ+evLU/40y7TexI4Uhhu1sR
	 BjAysFs1OVjlpJnjIKmpVU9pid9/DkJPLhkyFuISR0x8l8c1eIxM/pWta54nSZZfUJk/P
	 UOnVAFmscn69e5OX+A35/v8pxk3lX8b55Vp8iLk0hVfRXRxK2ggPKXhz/NAzO8LOfSnpw
	 Z8a31kjvgz5jRDcbKJIFohYiqKAHl86mTlwmTqbKmQ5U5ix8/Y4/dXvlGjib+NzD9NVo+
	 NXZ8xUkzvfTfOOJ4/rQRlLWKz3UUfINV5dcz01sV19nhiDtk3ye9yLJpGMQn5OvQg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XIdCCx/bJCFra8I6+Knx82H6N21yP2HccNq+wYqAkmU=;
	b=uuTcfQXnZgaLPqQ91HPRG/PviIZllfebpMVgVa5h5brwsjFW0tTX8EFkCnfurZZctiZV
	 pU4tVmc1cr098E+OWJFKZ4d53/9pymAGwGLYgpE8OcCkva2XtJ23bJB0H1Q8h62OSjYiX
	 RF9cYV1zOv0Yz3wOR77oJj0BDKCSz887YzGLWEJlShgKUCi0BcSpodCluWQlZsFa45SAC
	 HIenmV3cNE4qJMNztQnxLftegjEq5ON5ytwswe0CefIJ12/CkLsA8XW4vjZK0QLhZE/dG
	 PkSTCSuUlALVcqJSy+tH3PQi9NvqJTXdV+ZA6WFGTR7LdIQy201ypUlFLfEPpvbHtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPLPpUAK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC00606A31D;
	Wed, 16 Dec 2026 17:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FPLPpUAK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1C1C1F00936;
	Wed, 16 Dec 2026 17:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441657;
	bh=XIdCCx/bJCFra8I6+Knx82H6N21yP2HccNq+wYqAkmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FPLPpUAKSFF7Je+jntgzQk/gGiXSPG5ZbzJNIoBeu8QSRrh/x37LKTA7QmW74U4Je
	 9SPrgPqmoVnnxvlpI3cRQEeV+Z3vreVs6I9lT/ETzsXQnckjpMtoMRE1sWFtqti86R
	 DkDCHNha3qyeK6C0IOwnKujJ1scnveqgKLckQ5ac=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 501/747] drm/amdkfd: dont give a GPU access to SVM ranges when no VM
Date: Wed, 16 Dec 2026 15:49:31 +0100
Message-ID: <20261216145319.457980865@linuxfoundation.org>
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

From: Zhu Lingshan <lingshan.zhu@amd.com>

commit f5afbdc590016b17aa66ec8ed6b20bfe884d9e02 upstream.

If a kfd process does not perform ACQUIRE VM for its
kfd_process_device, the VM of the pdd is NULL.

This commit fails svm_range_check_attr() with -EINVAL,
before it changes anything when VM is null of a pdd.

When XNACK is enabled, this commit does not give GPUs that
have not acquired a VM default access to new svm ranges.

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 42107c11cb6e5d928252c68dffaf3485f091b357)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |   18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -349,6 +349,7 @@ svm_range *svm_range_new(struct svm_rang
 	uint64_t size = last - start + 1;
 	struct svm_range *prange;
 	struct kfd_process *p;
+	int i;
 
 	prange = kzalloc(sizeof(*prange), GFP_KERNEL);
 	if (!prange)
@@ -377,9 +378,17 @@ svm_range *svm_range_new(struct svm_rang
 	mutex_init(&prange->migrate_mutex);
 	mutex_init(&prange->lock);
 
-	if (p->xnack_enabled)
+	if (p->xnack_enabled) {
 		bitmap_copy(prange->bitmap_access, svms->bitmap_supported,
 			    MAX_GPU_INSTANCE);
+		for_each_set_bit(i, svms->bitmap_supported, p->n_pdds) {
+			if (!p->pdds[i]->drm_priv) {
+				pr_debug("GPU %d has no VM acquired, skip mapping SVM range [0x%llx 0x%llx] to it\n",
+					 p->pdds[i]->user_gpu_id, start, last);
+				clear_bit(i, prange->bitmap_access);
+			}
+		}
+	}
 
 	svm_range_set_default_attributes(svms, &prange->preferred_loc,
 					 &prange->prefetch_loc,
@@ -753,6 +762,13 @@ svm_range_check_attr(struct kfd_process
 			break;
 		case KFD_IOCTL_SVM_ATTR_ACCESS:
 		case KFD_IOCTL_SVM_ATTR_ACCESS_IN_PLACE:
+			gpuidx = kfd_process_gpuidx_from_gpuid(p, val);
+			if (gpuidx >= 0 && !p->pdds[gpuidx]->drm_priv) {
+				pr_debug("GPU %d has no VM acquired, so SVM does not work on it, please acquire VM for it first\n",
+					 val);
+				return -EINVAL;
+			}
+			break;
 		case KFD_IOCTL_SVM_ATTR_NO_ACCESS:
 			gpuidx = kfd_process_gpuidx_from_gpuid(p, val);
 			break;


