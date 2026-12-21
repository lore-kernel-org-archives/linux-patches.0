Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874482;
	b=mL7iGpHNyEPccM3IqZKz8LOJFhSfKuf2wYVWi3oQcQ6A9cvDDFdxNuSRkO8oVqYZOk0c
	 ZjMPsFLjyths+2jOxWZQa8O+Me0Us4iIZZNmPHWiWH6bri9wVm7JVAwBZv3Fi7ByfshQr
	 +UWPjG7VYj47A3bln7onajjmtr6qfHMM9/HQkhKSsN5J6aVwp60gKmy6macr8hfKLMDAj
	 Wsdrju0FOGaclMWxuapidRApY4ZKGP1zdJzGZYmblZUfj9kMzP6HQP4QnJXDPU8WmZaoG
	 LLo2HuWd/pqy5dHN73UtiWc1BEszxcEDFYax/VznAYTyRJt20Uzzpz1wwh8QqXc2gCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6sRJAUQ/x9Pgxqd8fV41rVLEA8w+v+KrUdWXQGzAhLU=;
	b=dkVZ6qlQp07vDNL2sjTUl5/yWeCA1t0SXpDCmPNtQ0SLg/vYD4D6GNVxyTFcS/3Jti2y
	 4PxWMmDF5j+SJoVIJ9YWZF88iPP2jsFy+KJS51yTY/GwPhnBWT5RDnG3Sb5Gic6RfWsvj
	 Eivdg7WK3VvA8NZEeLz+WCgomxwBctZpl570XTo6d/nlLQsRhQPV3lPF6lxxy9KdYlcIz
	 DL1NTvsFM4sB79y8qiXFHFK7hpK93kOWKw6quKsHU+T+pc4Sm1fRsHGDo1QwGACt4DQTY
	 sozHqej2wKve6ZY5ytqMt1xXF6r0pNeP07BcNIkooD4s4IaKhbJSfBssi8ndGdmN5tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5fP9ThK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C01860A92D3;
	Mon, 21 Dec 2026 17:34:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5fP9ThK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3711F000D9;
	Mon, 21 Dec 2026 17:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874482;
	bh=6sRJAUQ/x9Pgxqd8fV41rVLEA8w+v+KrUdWXQGzAhLU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i5fP9ThK6UDilLm/uko5uleT3oMKkmRNk+1DXJPajZ4Z+OT/rsrMhX1FK4IQ/peQB
	 spFy7vwco4tOPKIJBKwHSPJ/3QEb8qmtgtl+Kpht3p0FdFx8E35wjB8IZd5PPZyF8+
	 n7nt140McYv0Xd5cuDZzhaCbJooV+RTs+OGdYKPJDhvyEzedV7MTpqRTyzzYGZvCkX
	 1upfPNOkg7cHmHkIMnwTC2v86v7n9p925oAunW9Wi+RQh9Tf+++1RGLgax3Xt/qiYs
	 sddv6sQ1EexxBn/P9zPe86+Z2VKKDG1lN+nFTF/qV2TmFaCx9OoBrWoRUgowDhCxeB
	 hNla+0dXLyzqw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Belanger <david.belanger@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	Felix.Kuehling@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amdkfd: Disable gfxoff for CU occupancy
Date: Mon, 21 Dec 2026 12:00:06 -0500
Message-ID: <20261221171316.1184659-691-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: David Belanger <david.belanger@amd.com>

[ Upstream commit 2753320ced79623135c0cc37accbf68fc7cdad28 ]

Disable gfxoff while collecting CU occupancy data.

Reported-by: Alex Deucher <alexander.deucher@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: David Belanger <david.belanger@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2753320ced79` to the checked-out v7.3.6 tree.** Its KFD
occupancy reader accesses live graphics registers without holding the
graphics engine out of GFXOFF. A process can own a queue while the GPU
has no waves in flight, so the existing queue-count check does not
establish that the engine is awake. The AMDGPU maintainer identified
this issue specifically for GFX11 and GFX12, both of which have
occupancy callbacks in this checkout. The two-line fix applies and
builds independently. [Local occupancy reader](/home/sasha/linux-
cve/drivers/gpu/drm/amd/amdkfd/kfd_process.c:281) · [Maintainer
discussion](https://lore.kernel.org/amd-
gfx/58a506b4-291d-4e69-9ddb-931e51ecb4ba@amd.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `drm/amdkfd`. Action `Disable`. Hold the
  graphics engine out of GFXOFF while collecting compute-unit occupancy.
- **1.2 Record:** `Reported-by: Alex Deucher
  <alexander.deucher@amd.com>`, `Reviewed-by: Alex Deucher
  <alexander.deucher@amd.com>`, `Signed-off-by: David Belanger
  <david.belanger@amd.com>`, `Signed-off-by: Alex Deucher
  <alexander.deucher@amd.com>`. One person reported and reviewed the
  issue. The commit has no `Fixes`, `Tested-by`, `Acked-by`, `Link`, or
  `Cc` trailer.
- **1.3 Record:** The body describes the power-management change in one
  sentence. It gives no observed output, crash trace, reproducer,
  affected version, or hardware test result. The earlier review supplies
  the missing rationale about register access.
- **1.4 Record:** This is a hardware-access correctness fix. The
  existing sysfs operation needs a power-management request while it
  samples the device. [Original submission and
  review](https://lore.kernel.org/amd-
  gfx/20260821142526.276153-2-david.belanger@amd.com/)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/gpu/drm/amd/amdkfd/kfd_process.c`,
  with **2 additions and 0 deletions**. One hunk changes one function,
  `kfd_get_cu_occupancy()`.
- **2.2 Record:** Previously the function called `get_cu_occupancy`
  directly. The patch calls `amdgpu_gfx_off_ctrl(adev, false)`
  immediately before the callback and `amdgpu_gfx_off_ctrl(adev, true)`
  immediately afterward. The missing-callback, zero-queue, and
  allocation-failure exits all precede the pair. Queue matching and
  arithmetic follow it.
- **2.3 Record:** The bug is an unguarded hardware register transaction.
  The callback selects queues and shader engines and reads live wave
  counters. Its register-selection mutexes serialize access among
  callers. The separate GFXOFF request controls whether firmware may
  power down the engine during that access. [GFX11
  callback](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v11.c:905) · [GFXOFF
  documentation](/home/sasha/linux-
  cve/Documentation/gpu/amdgpu/thermal.rst:115)
- **2.4 Record:** The request and release are balanced, with no
  intervening return. The helper checks `PP_GFXOFF_MASK`, protects its
  request count with a mutex, and permits GFXOFF again only after the
  last request is released. Its mutex is released before the occupancy
  callback acquires the register locks. [Power-control
  implementation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:926)

### Phase 3 — Git history

- **3.1 Record:** `f2fa07b39faf` introduced the sysfs reader and its
  unguarded callback. `43a4bc828c5b` supplied the GFX9 register
  collector. The reader first appeared in the v5.10 development cycle.
  Blame attributes the current call arguments to later occupancy
  changes, `6ae9e1aba97e` and `e45b011d2c41`.
- **3.2 Record:** There is no `Fixes:` target. Inspection of
  `f2fa07b39faf` independently establishes the origin of the call, and
  ancestry confirms it is in this checkout.
- **3.3 Record:** Related changes updated occupancy calculations,
  corrected GFX9.4.3 accounting, and moved the sample array to dynamic
  allocation (`922f0e00017b`). The candidate was submitted as patch 2/2.
  Patch 1 added GFX10/10.3 callbacks in separate files.
- **3.4 Record:** David Belanger is a regular KFD contributor. His local
  history includes the GFX12 KFD interface and queue-manager support.
  `MAINTAINERS` lists Felix Kuehling for KFD and Alex Deucher as an
  AMDGPU maintainer. [KFD entry](/home/sasha/linux-cve/MAINTAINERS:1217)
  · [AMDGPU entry](/home/sasha/linux-cve/MAINTAINERS:22684)
- **3.5 Record:** Patch 1, `940850827f70`, is absent from local `HEAD`.
  Patch 2 uses only the existing common callback and an existing helper
  already called elsewhere in `kfd_process.c`. Its standalone
  application and build succeeded.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, v1. Alex Deucher reviewed the series. The three-message
  submission thread contains no objection, requested revision, test
  result, or stable nomination. [Submission
  thread](https://lore.kernel.org/amd-
  gfx/20260821142526.276153-2-david.belanger@amd.com/)
- **4.2 Record:** The patch went to `amd-gfx@lists.freedesktop.org`,
  with David Belanger and Alex Deucher copied. Deucher replied with his
  review. Felix Kuehling was not individually listed among the original
  recipients.
- **4.3 Record:** In the earlier GFX11 review, Deucher identified the
  need to disallow GFXOFF during MMIO and explicitly extended the
  concern to GFX12. Belanger proposed protecting the common caller,
  including GFX9. A GFX12 reviewer observed that active waves already
  prevent GFXOFF. This was a code-review finding. I found no measured
  bad sample, field failure, or count of affected users. [GFX11
  discussion](https://lore.kernel.org/amd-
  gfx/58a506b4-291d-4e69-9ddb-931e51ecb4ba@amd.com/) · [GFX12 reviewer
  reply](https://lore.kernel.org/amd-gfx/MN6PR12MB859093D27307262B599885
  93FBA62@MN6PR12MB8590.namprd12.prod.outlook.com/)
- **4.4 Record:** Patch 1 ports occupancy support to GFX10/10.3. The
  earlier discussion establishes a reason for patch 2 on the already-
  supported backends, independently of that enablement. [Patch
  1](https://lore.kernel.org/amd-
  gfx/20260821142526.276153-1-david.belanger@amd.com/)
- **4.5 Record:** Searches of the stable archive for occupancy and
  GFXOFF returned no matching discussion. I found no stable-specific
  objection or nomination.

### Phase 5 — Code semantics

- **5.1 Record:** `kfd_get_cu_occupancy()` is the only modified
  function.
- **5.2 Record:** Its sole direct caller is `kfd_procfs_stats_show()`,
  the sysfs statistics read handler. The affected operation runs in the
  reader’s process context. [Read dispatch](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process.c:437)
- **5.3 Record:** The helper allocates a sample array, invokes the
  hardware callback, matches sampled doorbells to the process’s queues,
  converts waves to occupied CUs, and frees the array. This tree
  registers GFX9-family, GFX11, GFX12, and GFX12.1 implementations. They
  select hardware registers and read `SPI_CSQ_WF_ACTIVE_STATUS` and per-
  queue wave counts.
- **5.4 Record:** Reading
  `/sys/class/kfd/kfd/proc/<pid>/stats_<gpuid>/cu_occupancy` reaches the
  callback when the device supplies it, the process has a queue, and
  allocation succeeds. KFD creates the attribute with mode `0444`, so an
  unprivileged reader with access to the sysfs path can invoke it.
  [Attribute creation](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process.c:577) · [File
  mode](/home/sasha/linux-cve/drivers/gpu/drm/amd/amdkfd/kfd_priv.h:55)
- **5.5 Record:** The local GFX11 register-dump path already uses the
  same GFXOFF pair around compute-queue register accesses, including
  `CP_HQD_PQ_DOORBELL_CONTROL`, which the occupancy backend also reads.
  KFD uses the pair around address-watch programming as well. [GFX11
  register dump](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c:6978) · [KFD address-watch
  code](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_debug.c:448)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile agrees. The unguarded call is present at
  [kfd_process.c:321](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_process.c:321).
- **6.2 Record:** **Clean apply.** `git apply --check` passed against
  the checkout. In a temporary checkout of the exact same `HEAD`, the
  unchanged patch compiled to `kfd_process.o` with `CONFIG_DRM_AMDGPU=y`
  and `CONFIG_HSA_AMD=y`.
- **6.3 Record:** The local history includes GFX11 and GFX12 occupancy
  support (`290e0be2abb7`, `fb1e65a80dd9`). Neither the common reader
  nor those callbacks supplies an equivalent guard. There are device-
  specific compute-idle workarounds, including one for older GFX11 MES
  firmware, but they do not cover GFX12 or all GFX11 firmware. [Compute-
  idle handling](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c:751)

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, driver-specific.** This affects the AMD
  KFD compute driver and its userspace monitoring interface.
  `CONFIG_HSA_AMD` depends on `DRM_AMDGPU`. [Kconfig](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/Kconfig:6)
- **7.2 Record:** The subsystem is actively maintained. The latest 20
  local AMDKFD commits include November fixes for queue handling,
  process teardown, and GPU reset.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users reading per-process
  occupancy on KFD devices with an occupancy callback and enabled
  GFXOFF.
- **8.2 Record:** The relevant condition is an existing queue and a
  graphics engine eligible for power-down during sampling. KFD
  increments `qpd->queue_count` when it adds a queue, independently of
  the queue’s `is_active` flag. Thus the reader passes its early check
  even for an idle queue. Trigger frequency is unmeasured. [Queue
  accounting](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c:2307)
- **8.3 Record:** **MEDIUM** for monitoring correctness. The verified
  defect is that the reader samples live registers without establishing
  the required power state. The resulting occupancy value cannot be
  relied upon across that transition. The exact hardware response,
  including any hang or reset, is unverified.
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  covers every existing backend at one call site and respects other
  callers’ power requests. The trade-off is that polling the statistic
  can wake the graphics engine and delay its return to GFXOFF. The
  ordinary re-enable delay in this tree is 100 ms. [Delay
  definition](/home/sasha/linux-
  cve/drivers/gpu/drm/amd/amdgpu/amdgpu_gfx.c:42)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the maintainer’s
  identification of the MMIO requirement, a reachable unguarded path in
  this tree, an established local pattern for the same register, and
  successful standalone application, compilation, and control-flow
  testing. The costs are the power impact of polling and the absence of
  hardware validation. Field incidence and the exact hardware symptom
  remain unresolved.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Balanced request, maintainer
review, object build, and five mocked control-flow cases. Hardware
behavior was not tested. |
| Fixes a real user-facing bug | PASS | An existing readable sysfs
statistic accesses live registers without the power guard identified in
review. |
| Important issue | PASS | Hardware-access correctness in a userspace
monitoring interface, assessed at medium severity. |
| Small and contained | PASS | Two added lines, one function, one file.
|
| No new feature or API | PASS | Uses an existing helper around an
existing operation. |
| Applies to the local tree | PASS | Exact upstream diff applies and
compiles on v7.3.6. |

- **9.3 Record:** No special exception is needed. This corrects power
  sequencing for an existing hardware operation.
- **9.4 Record:** Backport the two-line common-caller fix on its own.
  The GFX10/10.3 enablement is unnecessary for this tree to benefit.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | A path-limited subject search located
`2753320ced79623135c0cc37accbf68fc7cdad28`. `git show` confirmed its
author, message, four trailers, and the supplied diff’s blob IDs. |
| 2 | Examined the full hunk, its `--numstat`, the surrounding returns,
and both sides of `amdgpu_gfx_do_off_ctrl()`. Confirmed one balanced
pair around the hardware call. |
| 3 | Ran line-limited blame, inspected the introducing commit, checked
release ancestry, and inspected the GFX9 callback at v5.10-rc1. Path-
limited file and author histories, the two series commits, and
`MAINTAINERS` established provenance and roles. |
| 4 | Ran `b4 dig` by commit, then with `-a`, `-w`, and `-m`. Read the
three-message mbox and searched the earlier GFX11/GFX12 discussion.
Direct archive page fetches failed, but the archive’s mbox interface
returned the messages. Both the stable archive query and a stable-list-
filtered search returned no matches. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection for sysfs registration, permissions, callers, all four
callback implementations, hardware register accesses, and sibling power
guards. |
| 6 | Checked `git describe`, Makefile version fields, ancestry, local
file history, and the clean target file. `git apply --check` passed. The
first isolated build lacked a SELinux host-tool header in the sparse
checkout. After including the header, the build passed. `file`, `nm`,
and `objdump` confirmed an x86-64 object with the disable and release
calls surrounding the indirect callback. The original checkout’s target
file has no diff. |
| 7 | Read the KFD Kconfig dependencies and maintainer entries and
inspected the latest 20 path-limited AMDKFD commits. |
| 8 | Checked queue-count updates against `is_active`, the GFXOFF
documentation, firmware-specific compute-idle handling, and the delay
constant. A harness using the exact patched function passed five cases:
absent callback, zero queues, allocation failure, a queued process with
zero waves, and mixed waves with existing power requests. |
| 9 | Compared the results with `Documentation/process/stable-kernel-
rules.rst`. **Unverified:** hardware reproduction, actual erroneous
values, field frequency, hangs, and resets. The decision rests on the
verified register-access requirement. |

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index 9ab990b0a91d1..7620ca3446c24 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -318,8 +318,10 @@ static int kfd_get_cu_occupancy(struct attribute *attr, char *buffer)
 	 * XCCs in the partition.
 	 * For PM4 queues, there is no cooperative dispatch so wave_cnt stay as it is.
 	 */
+	amdgpu_gfx_off_ctrl(dev->adev, false);
 	dev->kfd2kgd->get_cu_occupancy(dev->adev, cu_occupancy,
 			&max_waves_per_cu, ffs(dev->xcc_mask) - 1);
+	amdgpu_gfx_off_ctrl(dev->adev, true);
 
 	for (i = 0; i < AMDGPU_MAX_QUEUES; i++) {
 		if (cu_occupancy[i].wave_cnt != 0 &&
-- 
2.53.0

