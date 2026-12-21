Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869827;
	b=1/vA6upPjvmbfbXwH71+XpmQspSPujoBgW3Y29umfqCzV89aCnGf2NLuW2ASd95mWBq+
	 6deJTb98hfUiipvDTCIANJfo0PDk4/8xW39J8lF0xRsZvFsucgCq93cgr7duh0/CMF1Kd
	 uwfb5ookpKfz9xfDP8XS3u6mtdfRiS7fp1MmQmQrL/tzaWawBOTlKH7mV2Yrdfsj8UHZn
	 PTaOfyxctCNHFdm0uQtus/x8mI3S+x1Goa56fpedxIDjgVM0mTfBiU7sulTuT8MnhvrZJ
	 CIaNH4cSfvuRiMp3dyBGKc1h78QOF7RFuVpS6fJHW4Ay0zVHufDa/MuhOwJhnKwP69Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gq7k5LJqcRmUzuUWm4K9AdsQIOCEVe9PoHRisYhW91s=;
	b=qguirjBwoMVrQ1MiB52TlHBqiZ4MeShz7hGuifKBlBx4vF8/xuGPBTmUOIrYyA5QAiDf
	 q8PbVPSyt2EszBBTDAfqrp21iBmgwsCLKsTfID/j1zmzkThrdrPz+oX+4mJivL/Yk4nIh
	 1eIjgCZ/VVq98w7qeWpXnEoUwfunWWGNaLwfClH5uFnOOz1lpcbpMKGZRIEqWblHM6OUu
	 4PY73WycBfefwwWirFuRhwtjN6OeIM1nD6GU1eeX6BC1P+Z5gQgS3Ipyj9p0FeuYbS9NY
	 5LDll24URVELQUsyb8jjsgyqk2GRt5nT/6aQdHUNzffI20TZGXcMupeCOtGdj2S3Wfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRyMr7XQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0CC606A33B;
	Mon, 21 Dec 2026 16:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRyMr7XQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1650F1F000D9;
	Mon, 21 Dec 2026 16:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869827;
	bh=Gq7k5LJqcRmUzuUWm4K9AdsQIOCEVe9PoHRisYhW91s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRyMr7XQV7lTuQajCjUyxkGhUse/rF8bZJATS64tgE8HrqIYK86eBGpga8HETLN1F
	 TF0A1iR72VnQXYpvRF3SNDO6x1I1E+X2gHsIUrVX/sz5WyDnig654iBUdsmpT4ATb2
	 S69l/2dovfXdX4w4j4tWdDYChBw+W2EuBQwfioIE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Strahinja Stamenkovic <strahinja.stamenkovic@amd.com>,
	Priya Hosur <Priya.Hosur@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 192/336] drm/amdkfd: bound APU available memory by host available memory
Date: Mon, 21 Dec 2026 16:52:13 +0100
Message-ID: <20261221155107.831242037@linuxfoundation.org>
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
@@ -1712,6 +1712,16 @@ size_t amdgpu_amdkfd_get_available_memor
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
 


