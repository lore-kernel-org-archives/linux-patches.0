Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435290;
	b=SrT0hReMv1UD+dq7ZUTxiXMLLOKwHvjh+lVAVyPSTYlpoRBVl7+IxOO8E8ycRScWbbTO
	 yUHpNmekhD3aa560b93BxslV1cltzaOR1XjtEaI0wQ+qjqy8S3ODdPq/RUcwexUNAjkxa
	 IhklhAM48c3RMfUOWLTzV18FnVTL3IBXvexheBxplm0aqb248dMK4jfRIwSmBPKLewD8I
	 mhMaCOyQlomzLpjbYRdqa5PNgA6mmqO/GJQiytxgWWLquWcfYR9abNlwjqJXhd4R7Bftw
	 WIXvE8TqJNjmr7fHycFp2WHsnLCx0Zk7zvdPEvoVPBr6kgke+gpzDk6ul+HYZNixcsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LwTpLq5b+Qi6IeFZXTuDV9AYPfpxrSk/9VGnN467ew4=;
	b=g1P7fqqCDyG3Ik3Qf5Hm4jm0/D/DNwbP3ztQ6ZPYrPDUvMCAeW6rwV+hZo0f6eZFixom
	 wnh/9x5VaGK3xwkTI+g4AC+Yx7c79mS/DHfo/dCwPdp+iE4d9FPaXccaJX5g+H9HMN6Bx
	 +5q6inqjYs0okc3P4n83Fal2ukrDHgqgAjADA8oV9aBCJ8sN2mwPeuuP+72eBeshN2GK0
	 FMMG6IL+cLamCq0IzyihrIhrYhjyeBzuqD8hWNTledizj/8Lvcpq28NvX60U3+FkFvE8H
	 3ZTWHhhOeP361mkmRgv50BIJZIaQBgXrSGl7QxVZouHdiIbfVt1HF5BjVFp8OZ/iMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z3bF71fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E7E606A31D;
	Wed, 16 Dec 2026 15:34:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z3bF71fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F114C1F00936;
	Wed, 16 Dec 2026 15:34:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435290;
	bh=LwTpLq5b+Qi6IeFZXTuDV9AYPfpxrSk/9VGnN467ew4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z3bF71fDazNTIJTm/YqXp2IPgFxHybObcxVGKfueLiZB8J6nZ50n2DO12VIuXF8Km
	 xwh2qQlEsaI7AUSjhuTGrjzL3oQ4ikPzo8o51ifLY/dBcH0r12Ra3JDubThr8Kzc8X
	 XRbKoxpAgeRJ1GXdGqNIHVYegNG7XcGvhEEkxKiE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Perry Yuan <perry.yuan@amd.com>,
	Yifan Zhang <yifan1.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0646/1124] drm/amdkfd: fix units when unmapping a PROT_NONE VMA from GPUs
Date: Wed, 16 Dec 2026 15:46:27 +0100
Message-ID: <20261216145358.834042169@linuxfoundation.org>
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
@@ -1850,8 +1850,8 @@ static int svm_range_validate_and_map(st
 				svm_range_lock(prange);
 				if (vma->vm_flags & VM_WRITE)
 					pr_debug("VM_WRITE without VM_READ is not supported");
-				s = max(start, prange->start);
-				e = min(end, prange->last);
+				s = max(addr >> PAGE_SHIFT, prange->start);
+				e = min((next >> PAGE_SHIFT) - 1, prange->last);
 				if (e >= s)
 					r = svm_range_unmap_from_gpus(prange, s, e,
 						       prange->bitmap_mapped,


