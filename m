Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868938;
	b=U30jBWZllX7EcCelxij6VxgzgRWIjxVk9NHTxFQ8f+R8Z0iVTtYxpPL3MC9hQsjyXAKn
	 DunORs1WR4CDLgvmayS5iQcgGLBrg1OZWQkGauVVE5jjrYL4lZXY4g4KAmoVliImlGYKB
	 ZPh/4FElNyigOXpDQ897SrsQYXzI5lZ2fRAfBvThFR09GTalh3fvGdWhLooHCJz8VFOdy
	 sS44aclqK6slTwNissgVs1joaoAeUivKSn8IiqoSl8WiP0NxgW1AiMtEK4kfHsEop6zaK
	 9cdYXcLCKJch2xlzjWNZa/CYjp69wlcFbxSaDGMrEb550W4otWOuOX8BckcXObnheeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NYbh1YjbtIGg2xeLaaaS2yZF7Z7005nP4h2WySbdWt4=;
	b=wzr6Si+aqQGH4IAMzCzuTuRTs9L86zyqfkGauM+OuuzDUU6QBmyEOAbcivLVWvpgWToL
	 5nhmEulU7P+TqqeDOx1x8dOkImrqBjoRc74GxF+ThOXKsX9alYVvyoHuDfFePkxH7ymqF
	 tvWRHEY2TLuYwCOCAuP8xCvA1jt+LJbtYpdyOg3vfqZPQF4EeeZfiRm5LnJfgXv2COTyt
	 1CbP8gisxmNWW/9EsdU6Z9gGJJF8VGJ63bFluyrY35PotEFZBjgSxiANlxS3Bu6rgKxNS
	 TUJ8fJ4pHag6ZCWYWcVZroIs+jFLihQ2UW1T0f5VI7zFrGpiZ4xn22UF1gYXejr4xRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHbQUp47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6686606A31A;
	Mon, 21 Dec 2026 16:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OHbQUp47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4469C1F000D9;
	Mon, 21 Dec 2026 16:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868938;
	bh=NYbh1YjbtIGg2xeLaaaS2yZF7Z7005nP4h2WySbdWt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OHbQUp47lsyAfi1tXDNl71671IdSd4319MLN+T6lNwKLKoXHGfmYhjy1ur+tthcZs
	 O+4TdXAKPjViH58FI9nLCHsRyN0YepEgin/24pj64rxJG1NYskWWMbjgkBWh6RtRI/
	 ak5yXLY5kz2RUN1f/5AAv6g8ktSC5pp1cnHQE7MY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Priya Hosur <Priya.Hosur@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 197/359] drm/amdkfd: bound the APU GTT pool size by KFDs system memory limit
Date: Mon, 21 Dec 2026 16:51:37 +0100
Message-ID: <20261221155110.646498285@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Priya Hosur <Priya.Hosur@amd.com>

commit 90bdd84ebe984e1f633c819c21e2c83dd1cec557 upstream.

With apu_prefer_gtt, KFD reports ttm_tt_pages_limit() as the local
memory size, which HIP exposes as the device's total memory. TTM may
legitimately be configured above physical memory, since it can swap
buffers out, but KFD allocations are additionally bounded by
kfd_mem_limit.max_system_mem_limit, which is derived from physical
memory. KFD therefore advertises a pool it will never allocate from: on
a Ryzen AI MAX+ 395 with 62 GiB RAM and ttm.pages_limit set to 80 GiB,
HIP reports 80 GiB total while KFD caps allocations at 59.69 GiB, so
applications sizing against a fraction of total fail.

Report the smaller of the TTM limit and KFD's system memory limit, via a
new amdgpu_amdkfd_system_mem_limit() accessor, rounded down to PAGE_SIZE
since max_system_mem_limit is not necessarily page aligned while KFD
allocations are. When no_system_mem_limit is set to allow overcommit,
the TTM limit is reported unchanged. GTT and TTM sizing are not
affected.

Co-developed-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Signed-off-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Priya Hosur <Priya.Hosur@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 0406f7372fecac17eb33955de906eea3d1431aa3)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c       |   15 +++++++++++++--
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h       |    6 ++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c |    9 +++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -504,6 +504,17 @@ uint32_t amdgpu_amdkfd_get_fw_version(st
 	return 0;
 }
 
+/*
+ * Size of the GTT-backed pool reported on APUs. TTM may be configured above
+ * physical RAM, but KFD will not allocate beyond its system memory limit, so
+ * don't report more than that.
+ */
+static u64 amdgpu_amdkfd_gtt_pool_size(void)
+{
+	return ALIGN_DOWN(min((u64)ttm_tt_pages_limit() << PAGE_SHIFT,
+			      amdgpu_amdkfd_system_mem_limit()), PAGE_SIZE);
+}
+
 void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
 				      struct kfd_local_mem_info *mem_info,
 				      struct amdgpu_xcp *xcp)
@@ -518,7 +529,7 @@ void amdgpu_amdkfd_get_local_mem_info(st
 			mem_info->local_mem_size_private =
 					KFD_XCP_MEMORY_SIZE(adev, xcp->id);
 	} else if (adev->apu_prefer_gtt) {
-		mem_info->local_mem_size_public = (ttm_tt_pages_limit() << PAGE_SHIFT);
+		mem_info->local_mem_size_public = amdgpu_amdkfd_gtt_pool_size();
 		mem_info->local_mem_size_private = 0;
 	} else {
 		mem_info->local_mem_size_public = adev->gmc.visible_vram_size;
@@ -856,7 +867,7 @@ u64 amdgpu_amdkfd_xcp_memory_size(struct
 
 		return ALIGN_DOWN(tmp, PAGE_SIZE);
 	} else if (adev->apu_prefer_gtt) {
-		return (ttm_tt_pages_limit() << PAGE_SHIFT);
+		return amdgpu_amdkfd_gtt_pool_size();
 	} else {
 		return adev->gmc.real_vram_size;
 	}
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -401,6 +401,7 @@ void amdgpu_amdkfd_release_notify(struct
 void amdgpu_amdkfd_account_vram_pin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_reserve_system_mem(uint64_t size);
+u64 amdgpu_amdkfd_system_mem_limit(void);
 #else
 static inline
 void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
@@ -427,6 +428,11 @@ static inline
 void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id)
 {
 }
+
+static inline u64 amdgpu_amdkfd_system_mem_limit(void)
+{
+	return U64_MAX;
+}
 #endif
 
 #if IS_ENABLED(CONFIG_HSA_AMD_SVM)
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -130,6 +130,15 @@ void amdgpu_amdkfd_gpuvm_init_mem_limits
 		(kfd_mem_limit.max_ttm_mem_limit >> 20));
 }
 
+/* Returns U64_MAX if the system memory limit is disabled or not yet set up. */
+u64 amdgpu_amdkfd_system_mem_limit(void)
+{
+	if (no_system_mem_limit || !kfd_mem_limit.max_system_mem_limit)
+		return U64_MAX;
+
+	return kfd_mem_limit.max_system_mem_limit;
+}
+
 void amdgpu_amdkfd_reserve_system_mem(uint64_t size)
 {
 	kfd_mem_limit.system_mem_used += size;


