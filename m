Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869820;
	b=LXtSxYeZLJHDemN5rDNO1YXsy184SsPfsl2RMXeYiDu6X86FkWyL7NhVwP49D4mg5j1o
	 3D/kp0JO9i5PmJ5HoqlDoH+1CRgsvR8X3nfGFI1ZZueDE5D4HVrEdRDXXRuWUwUwTMBAd
	 Z/Ms/Wfzx6cFlrq1x0nkLVnb2MJTw50cLQDMR53PCFu2RAsT7TTASmpH49LD9QYboTYlD
	 GVwtkaui3upLj7rucuh9AaFFaPmwT+n9c5g4KbZBWG+2Zmw9xPmw4EC5lZD87dNFisB++
	 jSNL5RAj5dALp8806HLuc7Eu76Hows6yZBj1eilUTBoRswBBkLHDIEHRsoCI2BLGBYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NWa9LkRfJHhoTmNHjz9UQtOovVm5vQjOTS5uFojNtao=;
	b=HrBun+TzCnr+BPq8cFcuvud1djRPfhb76DhnFb/SuUa9tQMJjYUCFhXviUw/Qo/RI72T
	 YBnRzwr5AtsKtiKZnChmoz1JK2x/Tv/LxrSSJoYiFwYL0pRwzX1p7wHCwHGgj7DY3w3fs
	 B9CzLOihX+njG2GVJTbbSHEt2inKXDEHaEOxWHo+cdZhahHm4GR5prZ8QmaLtaTxCdH5W
	 WX81qE5Syrk+DzT6xBoAPXEwLcg/SFkNWTXZNnYZ5Q+XU9quc2gb0+qTINR7FNhU3XRO/
	 KWmTQbQczohn30AAGvwLMpFwj7VKi3VVfRgmdU1fMbMX6BLJ2/1PLAMt5OMou1HNSYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9g5bdDx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DB3606A31A;
	Mon, 21 Dec 2026 16:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9g5bdDx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E541F000D9;
	Mon, 21 Dec 2026 16:16:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869820;
	bh=NWa9LkRfJHhoTmNHjz9UQtOovVm5vQjOTS5uFojNtao=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j9g5bdDxFaxe+h4duEbFOtwE56Nf14ORqNwnbX8HRpyRw/7ZqatbF+p4jJ6DlrubH
	 6jHciJTkKvKd8gfCAqiA8aISbd4Z9fRfAFActr5xQu5q4HJ4LnWi1QNZnFsH5/bSrS
	 E5YcMP6KS7rrg8DPZIXFqQ6ocbKdlmX3z//gUdwM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 190/336] drm/amdgpu: Unreserve the GART BO before freeing it on bind failure
Date: Mon, 21 Dec 2026 16:52:11 +0100
Message-ID: <20261221155107.751254382@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


