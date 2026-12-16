Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441646;
	b=i4kXHbspR5NL/ZtvVPUYUcG+TseVxc003bPfgxRW2NZmr1tmme3+xQdJmxnG8GqqRvl5
	 3AFqqRtLmIPUD3Ib4D3uBwNuk8oBBw0s6nHNcxAFyr42efUGOiqdvHy3gIFj1AojGjCEP
	 SI5H7gAumcJqmYdd3D3f6NODW5py1+xrSubeesFsyHzFugh2XG/z/wDBA5dMmSVubyQdS
	 LnBT9C0pz3gOMjEDaSeAYlOn5xjN0reLZ0qs1OoCEjLP2iAPd5TIfWoSUVSOZVerQ7eF2
	 6gWve0Md4cCnOQaJVvC56/d7uHDN902klSi++hbIdN/iP5/eVsCuu3t3VwNIBMvK1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i9Eyh/mj9MYGsQGZaAaHqln3MBlFlvNSFjjMYn6p3Yk=;
	b=ETMl5t1CvGQaGONVeP4r5hm9Hes6FYaF0M9lksypbDf9DiG6MvXlU55kaUDFh4JrGrSN
	 KhXLTasmNyffEVD+h6u2ImcC/+BIFYo4K86NSvxivfXyY3jjToGn0TkO3zh+8GVKoGBp1
	 MF39f5NjMP0ALhR29ZZP5/WK8PtSycbvmvSIqMThUxHWQ4wtxT1k4gSHAQZWgAVr9O3+x
	 fwHHsTIVZ5CNS8hIVxyb8fW04YuD/NCBBCc5pOrjqGsUkSU93OMTkkVOQxcS/fxq2gTB0
	 AZtCdMyhmiEQO37r5Rj7xskFDnvSCW+EowSInbh2ZJ4gwQlneZ6LbbVTEHKHQJEvrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kJ6W5DZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48D40606A320;
	Wed, 16 Dec 2026 17:20:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kJ6W5DZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94F0B1F00936;
	Wed, 16 Dec 2026 17:20:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441646;
	bh=i9Eyh/mj9MYGsQGZaAaHqln3MBlFlvNSFjjMYn6p3Yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kJ6W5DZ4c6vCfavtjzSilSZrgo6A9B8d1/ESJ8y4kjUtWON0UUDHsMOlcvXNVLrF5
	 XY2FbOJoRM74AThiyzsmW4t96v9EiwzfO9K9ImKDmqks7XJaO8QLTTxp3CS7HcdwVz
	 q3W5BZImE4DE7nxNCD2fdNXkOxiGgjYu1/oMS7OA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 497/747] drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
Date: Wed, 16 Dec 2026 15:49:27 +0100
Message-ID: <20261216145319.365628209@linuxfoundation.org>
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
@@ -1769,8 +1769,8 @@ static int svm_range_validate_and_map(st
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


