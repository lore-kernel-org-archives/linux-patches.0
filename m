Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868936;
	b=LK376aUqK7zYp4dms3S0vmsVYbbmBNfgScLHKAUzLOHMDblZ0GO7SNOABJE7Wq8yXaFu
	 ZKSEbLlSR2YUyY1FFILtIF/pLGuj4NDNyX04e0f3QuPM38nHfGPADMUlBiCKPLpCqVqh+
	 zJZVwrdnKMWJGXVfdC66Hw8MhChle7+HALs24IZZPxYfsWTo0pMM7ri9Urd6xWwyN1Dtu
	 0IHjlevzU16muwjzm8WZ306n/CbNUqUqJhlfKMw+xzYvoN19WIxmNUpP5DM9dBerV7fiJ
	 KSOJxSPZIsyGJU7LI0ciU9RKTuOP8yUU8zA9Kw1FYFvTo9CC10l5CgdojE5TXGa9CLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QJDgufdhUVNSjAbZfVBVm8F7GrKm2KHLgTwaUP/KUKQ=;
	b=ye6K3+YyLcDROD2uPBLKQODY9v23ZR0TB5cwfxS3uG82YJL5SgLYAEn4O47r+z5x6PHs
	 iRec20bnTCvaxyU43M6VjJNrjLLcqbbk0Yx+rF1ifK87KzQdY2Ih9jDebHCZxF48dqI6s
	 FfvLmGzU5yyVIAZ5eQzFHqRqi435rAFZbzINiJlylPLLmnE134RlKyGyciCOOEcLb+0Ey
	 Jrkr/mIJv5m2KBLCaqYM7IjOTHXTxaKA34bcyPQAVyBc48Ag5CCKV1TtUeMi9I/gsPgte
	 icQmxsK8lwNt27SS2ag8NFJO+vsWgt6PFydjdd4JtE5WTQ+UzV7AVdFS1VVtAJKJ4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u15rS6VY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B8F606A336;
	Mon, 21 Dec 2026 16:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u15rS6VY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BEF1F000E7;
	Mon, 21 Dec 2026 16:02:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868936;
	bh=QJDgufdhUVNSjAbZfVBVm8F7GrKm2KHLgTwaUP/KUKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u15rS6VYeG5nbxgsvrRbFTq6FIosCjDdFgwtNk9VamQh+Jjafue/0PYLADx9GFvWh
	 FeHIbPu2/ZZKAUTlDutxy1oNzDPxsSQfBxrbF7y+ivxLc6MxxN5hZ6YhjrHK8hUl20
	 7/9vencCXtrvp1W2Ns2YrkAymNF1XkfpvXOls5pI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Priya Hosur <Priya.Hosur@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 196/359] drm/amdkfd: bound APU available memory by host available memory
Date: Mon, 21 Dec 2026 16:51:36 +0100
Message-ID: <20261221155110.623983361@linuxfoundation.org>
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

commit 3f0f7c8ddb4b2a0c3ab50b0badb225f268848882 upstream.

On APUs where the VRAM carve-out is smaller than GTT (apu_prefer_gtt),
KFD serves VRAM allocations from GTT, which is ordinary system memory.
amdgpu_amdkfd_get_available_memory() then reports the minimum of the
static KFD system limit, the TTM limit and the XCP size, each reduced
only by KFD's own allocations. Memory used by the rest of the system is
never subtracted, so AMDKFD_IOC_AVAILABLE_MEMORY, and hipMemGetInfo() on
top of it, overstates what can be allocated.

On a Ryzen AI MAX+ 395 (gfx1151, 62 GiB RAM, ttm.pages_limit 80 GiB)
with 40 GiB held by another process, hipMemGetInfo() reports 59.67 GiB
free while MemAvailable is 20.39 GiB. Applications that size buffers
from it (e.g. a KV cache) overcommit and, without swap, trigger the OOM
killer instead of failing cleanly.

Bound the reported value by si_mem_available() when apu_prefer_gtt is
set, unless no_system_mem_limit is set, which explicitly allows KFD to
overcommit system memory. si_mem_available() includes reclaimable page
cache, so this does not under-report on an idle system.

Apply the bound in amdgpu_amdkfd_get_available_memory() rather than in
__get_available_memory(), which is also used by the allocation path for
is_app_apu. Allocation limits are unchanged; only the reported value is
affected.

Co-developed-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Signed-off-by: Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Priya Hosur <Priya.Hosur@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 04b6dfda4dd6df2f6f55e5f28ea6d4412a318d0a)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -1732,6 +1732,16 @@ size_t amdgpu_amdkfd_get_available_memor
 					   adev->kfd.vram_used_aligned[xcp_id]);
 	spin_unlock(&kfd_mem_limit.mem_limit_lock);
 
+	/*
+	 * In GTT mode, KFD allocations are backed by ordinary system pages, so
+	 * memory used elsewhere on the host is not available to the GPU either.
+	 * KFD only tracks its own usage, so also bound the reported value by the
+	 * host's available memory. This affects reporting only, not the limits.
+	 */
+	if (adev->apu_prefer_gtt && !no_system_mem_limit)
+		available = min_t(size_t, available,
+				  (size_t)si_mem_available() << PAGE_SHIFT);
+
 	return available;
 }
 


