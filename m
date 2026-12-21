Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869830;
	b=vN97ztDyr+vDw6hG6s+GnJugGEofaI+qxFAf5ZrzYig/tCBEf37fAgRtcDICSshC1bwJ
	 Csai7ucMDBGp4Tox3gbEe4rP5hnU3i2cKokbQgHa31j8BamVdIYN8MRzuW1m6nAsxKtRk
	 rd8Fq/6a+w1RJi35GP/udwTubprqpV6Z2GqVI91W6Jw3mPeRJx17DPIZ2V0V3UBhslq73
	 v9GDlLCsLIXxX9MgEOCCZL+U1gv5Po1K2qQnEJB6Y4sG3ftI6M05oFQbn9VDwbrFMl36x
	 cVU+fap+XbWS25mUAbnL/WmaLmek5a8b42g0kdtXiEeFAvkQFArl6IWlc1P2kX6VBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ndtmb1jbykDTBUaaYPSFAnsD55FXTTO0ezqp0zi1+AE=;
	b=xSiuDXWhH5+6Pr4Rz9lk0O72P+4PnzKn5QOlMnjZHTCK0cjo0s7/XblWHc8HWudacGVV
	 Xc6od2okDZUSZ4hzjVVW4e76YLa29XE9HwtCueVXbh4m1xM0hrMATVMPv5mS0beENwEoj
	 E4R8RouClnWXnHZiuvzC+1jH1p01Lu4eBYmNyrTTRYN45IdCyW74Cx8r09STjqsFPcano
	 qRWbHxMm7bnwsicCvw0ncjbENT5/fkugnUKyanKWeqI8Gec+I+vFEgzZR2X/5GHjANNb9
	 j/1iVI33HpJnYgwu3IgvEc/f49eQ8NeLRmxUr0TwTW5Ed0GKjoUYTlPoumk24D+8UeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJ13yDf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328CF606A333;
	Mon, 21 Dec 2026 16:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uJ13yDf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92CDA1F000DA;
	Mon, 21 Dec 2026 16:17:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869830;
	bh=Ndtmb1jbykDTBUaaYPSFAnsD55FXTTO0ezqp0zi1+AE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uJ13yDf2O9Xnkr9C3coAYyoN7lZYtqZja1UN3r7B0dmhSD6ATnC/lEbIobfzLisaD
	 YtQkS1W0L9mwvCj3F+kxhM1KaM6i3lJsaQSR/NucDweasFS+USkLT4kD2GJrkUxlmS
	 VYhAkNF/EAEh2QAuKVb/dSwcDUdG2mb8VWcAxc9U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Priya Hosur <Priya.Hosur@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 193/336] drm/amdkfd: bound the APU GTT pool size by KFDs system memory limit
Date: Mon, 21 Dec 2026 16:52:14 +0100
Message-ID: <20261221155107.855597233@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -473,6 +473,17 @@ uint32_t amdgpu_amdkfd_get_fw_version(st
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
@@ -487,7 +498,7 @@ void amdgpu_amdkfd_get_local_mem_info(st
 			mem_info->local_mem_size_private =
 					KFD_XCP_MEMORY_SIZE(adev, xcp->id);
 	} else if (adev->apu_prefer_gtt) {
-		mem_info->local_mem_size_public = (ttm_tt_pages_limit() << PAGE_SHIFT);
+		mem_info->local_mem_size_public = amdgpu_amdkfd_gtt_pool_size();
 		mem_info->local_mem_size_private = 0;
 	} else {
 		mem_info->local_mem_size_public = adev->gmc.visible_vram_size;
@@ -822,7 +833,7 @@ u64 amdgpu_amdkfd_xcp_memory_size(struct
 		do_div(tmp, adev->xcp_mgr->num_xcp_per_mem_partition);
 		return ALIGN_DOWN(tmp, PAGE_SIZE);
 	} else if (adev->apu_prefer_gtt) {
-		return (ttm_tt_pages_limit() << PAGE_SHIFT);
+		return amdgpu_amdkfd_gtt_pool_size();
 	} else {
 		return adev->gmc.real_vram_size;
 	}
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -385,6 +385,7 @@ void amdgpu_amdkfd_release_notify(struct
 void amdgpu_amdkfd_account_vram_pin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_reserve_system_mem(uint64_t size);
+u64 amdgpu_amdkfd_system_mem_limit(void);
 #else
 static inline
 void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
@@ -411,6 +412,11 @@ static inline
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


