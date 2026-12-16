Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443571;
	b=TBCuI3t8bceHLGNW+5H3oPQ/2lMN/kP0c3og7XbeHsUIOgMDoIrU/4NlhZC6aWZf2VcR
	 AANcrCM2r+ToEU+vZvwip+O6SAQhxz97WHTme1unCPLJzidz0xuduk3SbRlzF1PYxtYSk
	 OcQ+OtWHOIhDz4xsB0qJ/c636iGQJLweCKViVMwCx/58r3Ca7DkQuOl+Fq8TrcXP4Rhdq
	 YNkjtCGN4/u9f0XflTQIe6sCdLNcKd+yfAh8Mzc9iqOqZikVdjEtAHylKADSBcaB2wKBW
	 c6L2nnDVCZ8mkHs2xZtLjueUQq/nAUX03MF3Cehm9309lq8D54NA8R9CFsZlUuO1VlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t29Z0yZGY02ql/jUUN2x5QRl8iHHVEpY2O65waeUB1w=;
	b=2mdx7KjgqrT2JQ6Ar+CewUzx7Xi8lvm124TxYeGOq62JyBbPKuOYBOC3/4kV2L2Jttoo
	 Ox0DIT6w9wXSWdV542cY4NJ1fCR4kO61DEYwqcH9yxNpcG4fks3WwykpPWS+Sawk4Kb1j
	 FFMHCByYJ0NEMcWeE9pKd9QD5xVyPjMGg7/52pHEIM+nG3Hiv+6ixfDALKmXr9NQ2gEbH
	 JNOuJI2sfvDCb8I9VCyd+B0H7feAZLSoh/jDCcdCrkME8CF6Fxoe7hKndLP/nFkP3Zwcf
	 J63pDFRTafHEGbDEbUNiXUny/0YW91HiDIB3eqDW8tFuT2sO3hgT8rMFyi9HSgP8vjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=010Uv0Fn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67343606A31D;
	Wed, 16 Dec 2026 17:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=010Uv0Fn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAEC91F01562;
	Wed, 16 Dec 2026 17:52:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443571;
	bh=t29Z0yZGY02ql/jUUN2x5QRl8iHHVEpY2O65waeUB1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=010Uv0FnNXLp23aB7HNNoY90xpvBzM58KX6fkI7luJRdE0w/7kdTzfeIo6UvvbbQc
	 carq4s9088jqUpDrpatwvpetHdIdSk1FVCahPvxck2Qn1/A0o+bs2hS8MPkz/WVS2/
	 z7ycWFeXgFiWVCahp1JmemEREDwKAq8pboJR2sgQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.6 432/631] drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
Date: Wed, 16 Dec 2026 15:50:08 +0100
Message-ID: <20261216145305.475605527@linuxfoundation.org>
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

From: Perry Yuan <perry.yuan@amd.com>

commit 4731720b3dbc02990a08326afbb7beb0e1dde9f7 upstream.

In svm_range_validate_and_map(), start and end are byte addresses
while prange->start and prange->last are page numbers. Mixing them
makes e >= s false in practice, so a VMA without VM_READ is never
unmapped from the GPUs. The bounds also covered the whole request
instead of the current VMA.

Use the page numbers of the current VMA, [addr, next).

Fixes: 0ed704d058ce ("drm/amdkfd: Handle lack of READ permissions in SVM mapping")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit f9886bfab9d623012c962598865a0a7273f3eb85)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -1736,8 +1736,8 @@ static int svm_range_validate_and_map(st
 				svm_range_lock(prange);
 				if (vma->vm_flags & VM_WRITE)
 					pr_debug("VM_WRITE without VM_READ is not supported");
-				s = max(start, prange->start);
-				e = min(end, prange->last);
+				s = max(addr >> PAGE_SHIFT, prange->start);
+				e = min((next >> PAGE_SHIFT) - 1, prange->last);
 				if (e >= s)
 					r = svm_range_unmap_from_gpus(prange, s, e,
 						       KFD_SVM_UNMAP_TRIGGER_UNMAP_FROM_CPU);


