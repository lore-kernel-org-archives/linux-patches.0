Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443579;
	b=vxNdk+CZ1TnQvHlAosntiianuSIkVnzm00772L7qrntTjJqKg/KH9hZzMkDLu9B7q77O
	 kdOOI6VIdsnJ7pzbu2HupnCLXXx+qQnvXAI8wHYwuilB/3sIiFr96ddnQy1b0rNtQRLxH
	 +4ETg61JzASp5aZiEYS7hgOwBhYJ2qHdTTdD7JQ3Rs6tvxeCpdN/vDaAQmcFF4jQFwdrT
	 ayXD2rvJOM2GIBhfya4PleB4Cm4q6/e3ct38ChDaSx77MmPfU1hzQ0qhcyfC/4ml+S3o9
	 xA6gDJTzq91bprpmRhX2zS4gJ6tpOpfvAIogFl+dwEdt+7O2NC68fWMn8P07HK0UPBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=regBIptSEyNRUT07rthQkYg6DR9zaAz6gFcrVxjPJTM=;
	b=nRQfavNOlAKmxzS1cY8YSF1pN6eaAUCpAnW+b7Ibm0+eD6MVrys8/UwRQLqqeGjTTxA7
	 s3jw3bM2N0ZcBz4UpJII2J/8gEeYmz65UjaOd4nL+tvlqkpiQdFVTj4g8vm9n4+/NHyAC
	 w1fOGa85zPqrh9E3wJtKIK1ARlGxfrmyAdbkW9NomkYWyEjFCOn5bALs2QT9oD64Xv1U9
	 89ZrwSbXsgejV1RJ6Zne/BpkAG2dMkng4l8pU9ctWkhJPFIOBTROMmNCw5PKeEcfLYFBL
	 i+U8MHnqVzJf5OAGhLtH95aQebQFqwgWtcCLsbuyjWpJ/S0BOTKYEKMeBxCD8Oyo5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ySbBF0kQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF997606A31D;
	Wed, 16 Dec 2026 17:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ySbBF0kQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F21381F00936;
	Wed, 16 Dec 2026 17:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443579;
	bh=regBIptSEyNRUT07rthQkYg6DR9zaAz6gFcrVxjPJTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ySbBF0kQLklHC4xUtjF6Zs+jI4hU01GR1VOQH+KxdGsEy2PzAULRRJhL1FJciebmo
	 sFjDpsYiRIF6wHDXQNPavBDC4lSwCAZT47dj4RwVAUDP2x18nYUVa2dsyYXcMDsCbA
	 0rH7ACJREi0NMtKBFl/Fh2P6EuQsJebUkI8O8YoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 435/631] drm/amdkfd: dont give a GPU access to SVM ranges when no VM
Date: Wed, 16 Dec 2026 15:50:11 +0100
Message-ID: <20261216145305.551487480@linuxfoundation.org>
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
@@ -337,6 +337,7 @@ svm_range *svm_range_new(struct svm_rang
 	uint64_t size = last - start + 1;
 	struct svm_range *prange;
 	struct kfd_process *p;
+	int i;
 
 	prange = kzalloc(sizeof(*prange), GFP_KERNEL);
 	if (!prange)
@@ -364,9 +365,17 @@ svm_range *svm_range_new(struct svm_rang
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
 
 	svm_range_set_default_attributes(&prange->preferred_loc,
 					 &prange->prefetch_loc,
@@ -738,6 +747,13 @@ svm_range_check_attr(struct kfd_process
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


