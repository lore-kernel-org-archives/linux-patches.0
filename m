Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445227;
	b=OCgm4TJOidEI7FY/ODTXb+4xwXgBeXk5f4BjMYA3KmzIuPutoo9U9/RLbdUA//X4CDHc
	 wQhvuSZQYmI/WIXZcVuChrcNPOT3HGjmX19GZvxGXvar818Sr5JB0+vm0qMyLbJbsdDMw
	 Y4KmaM1m9YqjrJEF+Je75k6njKZfQeIdX1hnNl2gbDmg1ZuBHOelHLU1MC1WH9U81yFll
	 t756J02bIYqKRJ9Yk79hSA3H34NgszjCi+jFST+dfZLD3xmrFRw+pFxMD31B1Lfewce6w
	 dZUQJBIAEFZ1IY/hxh0ntG/Yi0reFlqFVJP9uV36v/apN4+doe1co3uRI2DEAIlqYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pe9SFfnPOT+pCoGw120OiZWSxudS/1Sq8YC6HRcwMII=;
	b=tkEgxabjTKvhUwd5lSjroQtnPAgM3Mox77+7fbGdxIYrnkVhxbcfdNfYZ2vLqhH6NyJr
	 jdqthLiLEZEOh2EWIFGGjllroi41JUo9j2LGI8Yd7o4VbtuikH1sAlEVmnie6QBu0fd4x
	 iZZ2ozWAbDvl6sKLQqxdUZOYXnBeLXTaCXU9k4jIJGbZA5EvVx1y7nOGVvSiG7JPCG7r1
	 t4mCaMai82ADhkZ5Wju6k21uQfsDkIyBTjiL2HePMb6t2FpvolxReVUyfB9x91EwVmDIa
	 O9/68VE4wUoy3XfB3jaTiuLrvJTX6w3S0k1DUmmypWP+4Ue0WUZJMSUc9qPz7/u7mzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zn95KB/g";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB663606A31D;
	Wed, 16 Dec 2026 18:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zn95KB/g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CC0A1F00936;
	Wed, 16 Dec 2026 18:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445227;
	bh=Pe9SFfnPOT+pCoGw120OiZWSxudS/1Sq8YC6HRcwMII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zn95KB/gTJA5fEEkyv1pty3JYSvpyRcvDiZ3QoL4ujK9As+p7GOwtFu3z9ntfUtLK
	 peuj7It8ckBGhedebKs3XimoLMc66dfi0x86B0FLH0/N0cJJBfmiRtizKjL4GI3N2P
	 FHrDcMWwnNshk5z1e+b3Q3XBcFnToHNb5K4cdfCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.1 385/540] drm/amdkfd: dont give a GPU access to SVM ranges when no VM
Date: Wed, 16 Dec 2026 15:50:42 +0100
Message-ID: <20261216145256.940812092@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -305,6 +305,7 @@ svm_range *svm_range_new(struct svm_rang
 	uint64_t size = last - start + 1;
 	struct svm_range *prange;
 	struct kfd_process *p;
+	int i;
 
 	prange = kzalloc(sizeof(*prange), GFP_KERNEL);
 	if (!prange)
@@ -332,9 +333,17 @@ svm_range *svm_range_new(struct svm_rang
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
@@ -690,6 +699,13 @@ svm_range_check_attr(struct kfd_process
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


