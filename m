Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868928;
	b=nfQld8voMOdk2VEFiBmLDpLA5JU95hftwVHneCS9/eVVSzUhWPa4t4wDvJdrzBFO3UqH
	 NsfHXlAUa3YaNna/WTfpX9K/yBa+UMgzmmMqJUnpT1MEdMvbdqGtuht6I4L7MMFAqvQ6k
	 1dPUSPXouiKlt0EAPX3emLfPo7gCSN4A4LudB3FG4MDq7DhQH1wnNZzZxgB1lIRsXIOAs
	 aR+j5rGS2lJIeKhFLUbWKn8bNUjiFVsrflyksw6bhJeDIeAPMJtQW3tt/sJWLKXguze8i
	 wECD7W34KzkKQDGgirclJXdPYXdOUZuwZTrN//1f41wPQl26Kjex6RykOtcIsobGdPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kOyFaPmLU3l2HMJM6K4igEIP0exjS3HqsjVM+5rza1s=;
	b=yORIF2RBLCa87smOI2DcwWLPQ8I8NlTuOw7ir1fBlYqWSXn/GmrzB5ToQQNC5REFWzWS
	 nwuhAKnoW+/Jl1bXaRDq44CvzDpbV0tUxEekEM7iBWZkn3ZcbU8LqX/7eTBvrBMhaK/gJ
	 50ZnENDeUzK5sqKqaUNT1OMV6GgDXdAmbh12cYJRmTrJLiBvSUJaemasoGZytHCssOutG
	 b/GPgURBz68uI95EMRCYOIMqrjBFI8ucAFXBx9FCs6Vy9fTawDBXyAx3dBki8RE4ljAR5
	 nfJ7adZmQkFZp7HCSKtsYORE5JE1cUnT++NuamrZe1fxwLuSoLrMcgI12OFRfy3+PMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJACC0aK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD80606A31A;
	Mon, 21 Dec 2026 16:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJACC0aK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A5E71F000D9;
	Mon, 21 Dec 2026 16:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868928;
	bh=kOyFaPmLU3l2HMJM6K4igEIP0exjS3HqsjVM+5rza1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJACC0aKZqVVXeXpNgzVNGTuHz/7PyJcm2eIb8/vZkkhhxr4DuZd0+99Yvti/2E/9
	 KUJXaUwII2Na9Jbm5PLuF2eyT4tseRejY03DfSTJcYt46VuA1aWpJCm8yeYEI2dcy4
	 3u5Y7O5tszMZjGNRx0hoKj3g1Hw494htBXoFyF9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 193/359] drm/amdgpu: Unreserve the GART BO before freeing it on bind failure
Date: Mon, 21 Dec 2026 16:51:33 +0100
Message-ID: <20261221155110.556843775@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 5bd2651fba5ad2af520c55e02b6fbf9ed06ac53c upstream.

When amdgpu_ttm_alloc_gart() fails in amdgpu_gart_table_ram_alloc(),
the code calls amdgpu_gart_table_ram_free() while the BO is still
reserved:

	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
	if (ret)
		amdgpu_gart_table_ram_free(adev);
	amdgpu_bo_unreserve(bo);

	return 0;

amdgpu_gart_table_ram_free() reserves the same BO again, so it waits
for a reservation that the current task already holds. If the wait is
interrupted and the cleanup returns, amdgpu_gart_table_ram_alloc()
still returns success although adev->gart.bo has been cleared, and
gmc_v9_0_sw_init() goes on without the GART table.

Unreserve the BO before calling amdgpu_gart_table_ram_free(), and return
the error from amdgpu_ttm_alloc_gart() instead of reporting success.

Found with a static analysis tool and checked by hand.

Fixes: c9a502e981a9 ("drm/amdgpu: Allocate GART table in RAM for AMD APU")
Reviewed-by: Christian König <christian.koenig@amd.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 48eb459a6cefb85e6249c47a16bc1813373dc30c)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
@@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct a
 	adev->gart.ptr = page_to_virt(p);
 	/* Make GART table accessible in VMID0 */
 	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
+	amdgpu_bo_unreserve(bo);
 	if (ret)
 		amdgpu_gart_table_ram_free(adev);
-	amdgpu_bo_unreserve(bo);
 
-	return 0;
+	return ret;
 
 error_resv:
 	amdgpu_bo_unreserve(bo);


