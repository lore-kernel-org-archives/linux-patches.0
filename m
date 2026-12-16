Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439156;
	b=I8lfcVTlwzWtldeer5fnGxeZJN3Nz0wWzI3xgOkYlFGzfUaf9mWS/Qsp5GgTFGgJEYVY
	 rw13rrOkUayFQ34Lzuvs1kIQIsgT0yEEyjukLqnh0wEOEsPmty/rLBwYPlbFe1bgC0d9s
	 1yGakPHwh56uQVqDZ31EK+hU5FSFAqw3Pa6ThJHXIzqTSWhK1wXUrNOBJRCpdh8f+R2SA
	 gfbcyxAqNzM/HxdEBnTS/Frw97ov1QPUA5gOhoHfRsUIkrlgedgDWyeA628WvUUxXkJ+v
	 26lZwy58YvxCkmDcfjd5EPJpT8vYG9/XugLHmdNiAyKdesq5Lkvho/RWQQGFrf4/Xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439156;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7xCzhDJuZPfYS49CXcW5DOZS4U6psoeJmLtEC74TBSw=;
	b=TgMFsVz/OPb0XwM2P1M88amHvXXKZrpUwQjX5+Phby3oso2mf5jv73A8j9pRJw30lG9k
	 GaSznhBvceMb933RB72gXLjjR0K+dbCy07Ynx6Q34tgPg0bRxbomFpAlZ5qennYMmoKn5
	 B3ImGwPrjeB7lDUuSxQCE8AvynjY3R8Ul0uwtzuy1wFhBA1aAtIsCR808oxM31EkbLqq+
	 NNUzUmKuNvI1t32F44PmtSVq7drrmkGuSc6rfeFD67X/CE4N63+l9HSByxB+O6n/xH2fj
	 i61xXQs3HRT1p+XJrFuOvC0ZBwgiuHUv/7G0WdqxXShEyBok7BikUKJrEVMIl+RfBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TkWwW7HC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A84A606A31D;
	Wed, 16 Dec 2026 16:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TkWwW7HC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 517241F01562;
	Wed, 16 Dec 2026 16:39:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439156;
	bh=7xCzhDJuZPfYS49CXcW5DOZS4U6psoeJmLtEC74TBSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TkWwW7HCDjsqJio4apYkMtz8opulNS6P1DXa8BpLT+3KUbz6ExRmeEtO63y6SvpyR
	 fINoYvmtJI54HYEnYnHasunrVuijnD2yMObW8ERtJWvCWlxqtaQntiaHo8T2Bd3pev
	 rThGBWXf9UsWsqfWxsFHy391XU1SjcH/lf4mLPGk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 560/986] drm/amdkfd: dont give a GPU access to SVM ranges when no VM
Date: Wed, 16 Dec 2026 15:46:59 +0100
Message-ID: <20261216145342.345493272@linuxfoundation.org>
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
@@ -754,6 +763,13 @@ svm_range_check_attr(struct kfd_process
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


