Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435332;
	b=yp/8seDHfKJ6Qrqrg7w4R/3yi9t2UydP+dtBm1mEFyaJBJm92+tVXlPJDVJNTYtsPkWX
	 e2nR2ojHglOdHNxXnWp5DAXtFqkU99nlDwWlOhtwDubtYPZtoIusXUsKvuegvtfX4lCTX
	 lqfPf12u7wi1zhM5juBmNP79ULwZ7MS9YzFN/SdRtoZ+9FU5h4hfbyF8i6InXcpRi1Fh2
	 U/L6K+ObHpeDlemEJqdZ3UM59e4/oSUXZoNX9FNvuKhulzSPgrGP7OiLBvbZyHJv724vX
	 q1GdtsAZGIO/mSEqQ7Go8r1XjyOqEtf74wMiH2hV/0k9P+TSYdomxXJqAwL6I4vieiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PhfJKLmTADffujuDydcZkyzbRNMN13DUXzjJZPEY0D4=;
	b=IUt1ye6AbRMH1Inh7cCYVRU+mm6gVKmP08PUXJVmaWOZNGrlyIOImfdTlB2GUDHaB/Eg
	 qDtBrjeFAZarzGgktNmvFPVhHFr+U+21+gWnCS/4A7c9Aep7EJpwYZLo1QYQGbXsHK7CM
	 QraDTNg0jL17JwAn+vkO+criSLi0JmhJOwMKclYqdJYk9hRGh+6z38/1mcsDvdpbWfWgg
	 EuWR3rZtEaHUZFE29OUgqfmBm0DOL2gmudhbiRDjkZyfSFhvqx8KKbL0VJloQwupkB7O9
	 jFOqq9Z8kGwBrCGnM8FE0g7FdpL5+nDUDY7kJ2p+U4xY4fFmUG/P5UmSPoGn4yqmshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rBbeGO1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3215606A31D;
	Wed, 16 Dec 2026 15:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rBbeGO1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B4A91F00936;
	Wed, 16 Dec 2026 15:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435332;
	bh=PhfJKLmTADffujuDydcZkyzbRNMN13DUXzjJZPEY0D4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rBbeGO1wf/a3IDJx1uYX24nDRa8bi5Y3XhTnDxigAQSgvRhN+Wsnr7kEpEiAlXVDZ
	 MOO5ViIzl08OBq/fjIXwVGuvSuqXI7a5uXd/o1cqX0lv/6FV7f5MEaHIPGSoshLRAR
	 jXyCX0g4VI5M/xqb5NXvT4VOAbyh9xPE6qbXqUMU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0655/1124] drm/amdkfd: dont give a GPU access to SVM ranges when no VM
Date: Wed, 16 Dec 2026 15:46:36 +0100
Message-ID: <20261216145359.070288000@linuxfoundation.org>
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
@@ -359,6 +359,7 @@ svm_range *svm_range_new(struct svm_rang
 	uint64_t size = last - start + 1;
 	struct svm_range *prange;
 	struct kfd_process *p;
+	int i;
 
 	prange = kzalloc_obj(*prange);
 	if (!prange)
@@ -387,9 +388,17 @@ svm_range *svm_range_new(struct svm_rang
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
@@ -742,6 +751,13 @@ svm_range_check_attr(struct kfd_process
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


