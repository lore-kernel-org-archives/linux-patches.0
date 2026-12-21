Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874125;
	b=L1UcXkNT3ezPYb+K/njQNDBXbq4k7CqGDt+W8aAsnkuFvSqve0LvK6AOqISoT3paug6M
	 4TW+SUVet+nmoC51L8H0WF7N6qZZixcVdhA57EUEshlzhKKn3aymxD3FqKmBY7GYrUEAG
	 pVVeFoakQWGcfFgN2otQXyZ9R2XzKlCXmrbmuTfNtO6ZJJ+3g5GOR7VbYiFQTIz9EcNRT
	 njnIkFaI8Z/9z+ImWpU/o1xPfboeNNmZ76QLAuP6NZOYVcn3FtIkteo/zrFfPF7Hj3uzW
	 4l35Ozseo22ANa86C5MxHN81POVmOazPrgp6zC8ogBCC+um7yc9ukvgWg43Uo+IcDFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KifoKo9unq7BT0NBVYXoRmpc9epSzzrPD6cMF6LDvhg=;
	b=AySM3y79ktD7omcxhSQuf1xLDisbTAUZQfNnpGrdoBsCfD58bm9OdltdnOzQ7Qa3oWvv
	 MlvWSIkiK23ucngoSeVVIIT8YB/DOFUelOYADTYLVkbT9tiljYTKRZiEdcUdhoDtkpQ0C
	 Kb1BJQIMP0oIz5e1TcP7eVEJ66zOUKWvCNaU//5lUVSmMuP6qyz/9g7SN3nu7iYXTQErM
	 ZfQRtIqmpi5UAZswd9Wy4lCnQjRPbgFbU5A7Z645JN2dtP0PdzyCVdyYQZ1CRCT1D3H9O
	 9JbfvCVVmY/EQY7dz7MnJk2K79E6pE15NwD3BZJRYWsGmeFpFIR2d/wyGerkUzaKKaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByHI6T3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDBD60E8D2B;
	Mon, 21 Dec 2026 17:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ByHI6T3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66B1B1F000E8;
	Mon, 21 Dec 2026 17:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874124;
	bh=KifoKo9unq7BT0NBVYXoRmpc9epSzzrPD6cMF6LDvhg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ByHI6T3hy3MgDSx57w+FjXl3naJXXsWd8bM9IJWob0N59VfK+uu8LI1p20wbmdsfP
	 G+MwDbh9TstmstdSINxpA49OqBASYq/lkac+i5oAZg85PNsMxs55ous/4eFN5HECbv
	 IsZr6INC5eYDAT9ie3I3IbRhzYIKnzcsXHauT2Vvh/yXMhsnm+0Q29O0J9iO6ZmLH6
	 YIMB8S45p+Bcw2zPJ6xJaIPt2YLXontBVw5Aj5yZRMwVq6kMTGp52dkFNEyvkbZioS
	 tG0MRaQYfg6hLMNpQ39gxnPZdWPUgzhvbp3qcz/xMuQnbLigekSdmdaB12I8wx3yJO
	 393qxdJWE+OLQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
	Felix Kuehling <Felix.Kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] drm/amdkfd: Don't use DEVICE_COHERENT on GFX12.1
Date: Mon, 21 Dec 2026 11:56:48 -0500
Message-ID: <20261221171316.1184659-493-sashal@kernel.org>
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

From: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>

[ Upstream commit da352ff193187e6e09a9bd98b61307486fc20a88 ]

NICs attached to remote GPUs are unable to access VRAM coherently.
Hence, use DEVICE_PRIVATE for GFX12.1

v2: Squash in Fix migrate_vma DEVICE_COHERENT setting

Signed-off-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>
Reviewed-by: Felix Kuehling <Felix.Kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is v7.3.6, and this GFX12.1 change is a small hardware
workaround that belongs in it. VRAM on that GPU is registered as
coherent memory even though NICs on remote GPUs cannot access it
coherently, so those transfers see the wrong data.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdkfd] [Don't use] [DEVICE_COHERENT on
GFX12.1]. The subject is a hardware restriction, not a feature.

**Step 1.2.** Tags present:
- Signed-off-by: Harish Kasiviswanathan (author)
- Reviewed-by: Felix Kuehling (amdkfd maintainer)
- Signed-off-by: Alex Deucher (amdgpu maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That
  absence is expected for this review.
- Changelog line: `v2: Squash in Fix migrate_vma DEVICE_COHERENT
  setting`. The migration-flag change was found necessary and folded
  into the same commit.

**Step 1.3.** Record: On GFX12.1, NICs attached to remote GPUs cannot
access VRAM coherently. The driver still classifies that VRAM as
`MEMORY_DEVICE_COHERENT` whenever `xgmi.connected_to_cpu` is set, so
those NIC accesses are wrong. The fix registers GFX12.1 VRAM as
`MEMORY_DEVICE_PRIVATE` and makes VRAM-to-RAM migration select pages by
the type that was actually registered. No kernel version, stack trace,
or reproducer is in the message.

**Step 1.4.** Record: This is a bug fix stated as a restriction. The v2
line is the matching migration-flag fix; without it, migration would
look for coherent pages after the zone was registered as private.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`drivers/gpu/drm/amd/amdkfd/kfd_migrate.c`. The posted diff is 3
insertions and 2 deletions. Functions: `svm_migrate_vma_to_ram` and
`kgd2kfd_init_zone_device`. Scope: single-file, surgical.

**Step 2.2.**
- `kgd2kfd_init_zone_device`: before, any `connected_to_cpu` GPU maps
  the real HBM aperture and sets `pgmap->type = MEMORY_DEVICE_COHERENT`.
  After, that path is taken only when the GC IP is not `IP_VERSION(12,
  1, 0)`. GFX12.1 falls through to `devm_request_free_mem_region()` and
  `MEMORY_DEVICE_PRIVATE`, which is the existing discrete-GPU path. This
  runs at device init.
- `svm_migrate_vma_to_ram`: before, `MIGRATE_VMA_SELECT_DEVICE_COHERENT`
  vs `MIGRATE_VMA_SELECT_DEVICE_PRIVATE` follows `connected_to_cpu`.
  After, it follows `adev->kfd.pgmap.type == MEMORY_DEVICE_COHERENT`.
  This is the runtime migration path.

**Step 2.3.** Record: Hardware workaround plus a logic fix.
`mm/migrate_device.c` skips a zone-device page unless the migrate flag
matches its pgmap type (`MIGRATE_VMA_SELECT_DEVICE_PRIVATE` around the
private-page check, `MIGRATE_VMA_SELECT_DEVICE_COHERENT` around the
coherent-page check). Registering GFX12.1 as private while still
selecting coherent pages would collect nothing. For every other ASIC,
`pgmap.type` is still set from `connected_to_cpu`, so the flag change
does not change their behavior.

**Step 2.4.** Record: The fix is small and matches the types it
registers. `adev->kfd.pgmap` is `struct dev_pagemap` (`struct
amdgpu_kfd_dev` in `amdgpu_amdkfd.h`), and `type` is `enum memory_type`.
Regression surface is GFX12.1 with `connected_to_cpu` set: CPU access to
that VRAM goes through HMM migration instead of a coherent mapping of
the HBM aperture. That is the intended workaround. If
`devm_request_free_mem_region()` fails, zone init returns an error and
SVM stays off (`pgmap.type` remains 0). The caller in `amdgpu_device.c`
already ignores that return.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` attributes both sites to
`c83dee9b639469` ("drm/amdkfd: add SPM support for SVM", Alex Sierra,
2022-07-17). That commit registers xGMI-to-CPU VRAM as
`MEMORY_DEVICE_COHERENT` and selects the coherent migrate flag. It is an
ancestor of HEAD. GFX12.1 support arrived later, in `ad5f1ee0a9b03`
("drm/amdgpu: Add initial support for gfx v12_1", 2025-12-08), also an
ancestor. GFX12.1 inherited the 2022 heuristic.

**Step 3.2.** Record: No Fixes: tag. The introducing commit is
`c83dee9b639469`, and it is in this tree. The bug becomes reachable once
GFX12.1 sets `connected_to_cpu`, which `gmc_v12_0_early_init` does via
`smuio.funcs->is_host_gpu_xgmi_supported`. SMUIO 15.0.8, used with this
generation, implements that callback.

**Step 3.3.** Record: Recent `kfd_migrate.c` history is unrelated SVM,
GART, and TTM work. Nothing in this tree already special-cases GFX12.1
in these two functions. The only `MEMORY_DEVICE_COHERENT` /
`MIGRATE_VMA_SELECT_DEVICE_COHERENT` sites under amdgpu/amdkfd are these
two.

**Step 3.4.** Record: Harish Kasiviswanathan has a run of GFX12.1 fixes
already in this tree (MTYPE, XNACK limits, DMA mask, SDMA debugfs).
Felix Kuehling reviewed the patch. Alex Deucher sent it.

**Step 3.5.** Record: No prerequisite commit. `amdgpu_ip_version()`,
`IP_VERSION(12, 1, 0)`, `adev->kfd.pgmap.type`, and both memory-type
enums already exist here. The patch stands alone.

## Phase 4: Mailing list

**Step 4.1.** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` had no hash to resolve. Lore search found the submission:
https://lore.kernel.org/amd-
gfx/20260821160541.752029-3-alexander.deucher@amd.com/ (21 Aug 2026),
subject `[PATCH 3/7] drm/amdkfd: Don't use DEVICE_COHERENT on GFX12.1`.
The mailed diff is the v2 text, including both hunks. The thread
contains the seven patches and no review replies, NAKs, or stable
nomination. It was pulled for 7.4 in https://lore.kernel.org/amd-
gfx/20260910213040.826425-1-alexander.deucher@amd.com/ (10 Sep 2026),
listed under Harish Kasiviswanathan.

**Step 4.2.** Record: To: amd-gfx. Cc: Harish Kasiviswanathan, Felix
Kuehling, Alex Deucher. Felix's Reviewed-by is on the patch.

**Step 4.3.** Record: No Reported-by, bugzilla, or syzbot link. The
failure mode is the author's hardware statement, corroborated by the
code path below. No separate user report was found.

**Step 4.4.** Record: Numbered 3/7, but the siblings are independent
GFX12.1 partition / XCC / XGMI fixes (`GFX_IMU_PARTITION_SWITCH`,
compute-partition validation, shadow register, skip xgmi ops,
`master_xcc_ids[]`). They do not touch `kfd_migrate.c` and are not
required for this diff.

**Step 4.5.** Record: No stable-list discussion found. Lore's stable
archive query returned 404.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: `kgd2kfd_init_zone_device`,
`svm_migrate_vma_to_ram`.

**Step 5.2.** Record:
- `kgd2kfd_init_zone_device` is called from `amdgpu_device_init`
  (`amdgpu_device.c`) during probe, and from `amdgpu_reset.c` after
  reset. Then `kfd_update_svm_support_properties` publishes
  `HSA_CAP_SVMAPI_SUPPORTED` only if `kfd.pgmap.type != 0`.
- `svm_migrate_vma_to_ram` is called only from
  `svm_migrate_vram_to_ram`. Callers of that are the CPU-fault callback
  `svm_migrate_to_ram` (`svm_migrate_pgmap_ops.migrate_to_ram`), GPU-
  fault handling in `kfd_svm.c`, and `svm_migrate_vram_to_vram`.

**Step 5.3.** Record: Init calls `devm_memremap_pages` on either the
real aperture (coherent) or a `DEVICE_PRIVATE` hole. Migration calls
`migrate_vma_setup`, which filters by the select flag, then
`svm_migrate_copy_to_ram`.

**Step 5.4.** Record: Reachable from KFD SVM users (ROCm page faults,
prefetch, GPU-to-GPU migration) and from CPU faults on those VMAs.
`MEMORY_DEVICE_COHERENT` pages sit at the real HBM physical addresses
(`aper_base`/`aper_size`, which `gmc_v12_0_mc_init` sets from the
framebuffer offset when `connected_to_cpu` is set). A remote NIC that
DMAs to that aperture does not get coherent data on GFX12.1.
`MEMORY_DEVICE_PRIVATE` pages are not CPU-addressable; access migrates
them to system RAM first. GUP already refuses to long-term pin coherent
device folios and migrates them (`mm/gup.c`,
`migrate_device_coherent_folio`).

**Step 5.5.** Record: No second copy of this check in the AMD driver.
`include/linux/memremap.h` documents `MEMORY_DEVICE_COHERENT` as cache-
coherent from both CPU and device. Using it on hardware that is not
coherent for remote NICs is the bug.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`; `make
kernelversion` is `7.3.6`. Both buggy sites are present and match the
pre-patch code (`kfd_migrate.c` lines 732–735 and 1066–1069). GFX12.1
support is in this tree. The fix itself is not (`git log --grep` on this
file finds only the 2022 introduction).

**Step 6.2.** Record: Clean apply. The surrounding lines,
`adev->kfd.pgmap`, `amdgpu_ip_version()`, and `IP_VERSION(12, 1, 0)` all
match what the patch edits. No backport edit is required.

**Step 6.3.** Record: No other fix for this condition is in the file.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/gpu/drm/amd/amdkfd`, AMD KFD SVM/HMM
migration. Criticality: IMPORTANT for users of that GPU and ROCm SVM,
peripheral for everyone else.

**Step 7.2.** Record: The file and the GFX12.1 driver are actively
changing in this tree. The bad heuristic is old (2022); the hardware it
mis-handles has been supported here since December 2025.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and config-specific. Affected
machines are GFX12.1 GPUs with host xGMI (`connected_to_cpu`) using KFD
SVM, particularly when a NIC on a remote GPU DMAs to that VRAM. Other
GPUs keep the previous type and migrate flag.

**Step 8.2.** Record: Trigger is using VRAM that was registered
coherent, then accessing it from a NIC on a remote GPU. KFD device
access is required. It is not a timing race.

**Step 8.3.** Record: Incoherent NIC reads/writes of VRAM: wrong data on
the wire. Severity HIGH (data corruption on that path). Leaving the
migrate flag tied to `connected_to_cpu` after the type change would also
make VRAM-to-RAM migration collect zero pages, so CPU faults and SVM
migration would not move the data.

**Step 8.4.** Record: Benefit is high for GFX12.1 xGMI systems this tree
already drives. Risk is low: five lines, one file, IP-gated, reviewed by
the KFD maintainer. The behavior change on that ASIC (migration instead
of a coherent HBM mapping) is the workaround.

## Phase 9: Synthesis

**Step 9.1.** For: real coherence bug on hardware this tree supports;
data corruption for remote-NIC access; migration flag kept consistent
with the registered type; tiny diff; clean apply; maintainer review; no
dependency on the rest of the 7-patch posting. Against: no public bug
report beyond the commit text; the population is one ASIC with xGMI-to-
CPU; GFX12.1 SVM init can fail the private-memory reservation the same
way discrete GPUs already can, which disables SVM rather than crashing.
Unresolved: no stable-list thread, and no separate test report beyond
Felix's Reviewed-by.

**Step 9.2.**
1. Obviously correct and tested? PASS. The type check and the migrate
   flag describe the same condition; Felix Kuehling reviewed it; it
   shipped toward 7.4.
2. Fixes a real bug that affects users? PASS. GFX12.1 with
   `connected_to_cpu` is mis-labeled coherent, and this tree exposes
   that path.
3. Important? PASS. Incoherent NIC access to VRAM is data corruption,
   and the flag mismatch would break migration.
4. Small and contained? PASS. One file, about five lines, two functions.
5. No new features or APIs? PASS. It selects an existing zone-device
   type.
6. Applies to this tree? PASS. Pre-image matches v7.3.6.

**Step 9.3.** Record: Hardware workaround for GFX12.1. It also corrects
the migrate-flag logic so it follows the type that was registered.

**Step 9.4.** Backport it. v7.3.6 has the GFX12.1 driver and the wrong
`connected_to_cpu` → `DEVICE_COHERENT` path. The patch stops advertising
coherent VRAM on hardware whose remote NICs cannot use it that way, and
it keeps page migration selecting the type that was actually registered.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: Harish
  author, Felix Reviewed-by, Alex Deucher SOB, v2 squash note; no
  Fixes/Reported-by/Cc stable.
- [Phase 2] Diff is two hunks in `kfd_migrate.c`: IP check in
  `kgd2kfd_init_zone_device`, `pgmap.type` check in
  `svm_migrate_vma_to_ram`.
- [Phase 2] `mm/migrate_device.c` skips private pages unless
  `MIGRATE_VMA_SELECT_DEVICE_PRIVATE`, and coherent pages unless
  `MIGRATE_VMA_SELECT_DEVICE_COHERENT`.
- [Phase 2] `struct amdgpu_kfd_dev` contains `struct dev_pagemap pgmap`;
  `MEMORY_DEVICE_COHERENT` is in `include/linux/memremap.h`.
- [Phase 3] `git blame`: both sites from `c83dee9b639469` (2022-07-17).
  `git merge-base --is-ancestor` of that commit and of `ad5f1ee0a9b03`
  against HEAD both succeeded.
- [Phase 3] `git log --oneline -30 --
  drivers/gpu/drm/amd/amdkfd/kfd_migrate.c`: this subject is not
  present. `git log --grep=DEVICE_COHERENT --` that file shows only the
  2022 commit.
- [Phase 3] `git log --author=Harish` shows prior GFX12.1 fixes in this
  tree.
- [Phase 4] Lore: patch 3/7 at https://lore.kernel.org/amd-
  gfx/20260821160541.752029-3-alexander.deucher@amd.com/ ; thread is
  seven independent patches, no replies. Listed in the 7.4 pull
  https://lore.kernel.org/amd-
  gfx/20260910213040.826425-1-alexander.deucher@amd.com/.
- [Phase 4] `b4 dig -c` not run against this commit: it is not in the
  checkout and no SHA was available. Stable-list query returned 404.
- [Phase 5] Callers: `amdgpu_device.c:4178`, `amdgpu_reset.c`,
  `svm_migrate_vram_to_ram`, `kfd_svm.c` GPU-fault path,
  `svm_migrate_to_ram`.
- [Phase 5] `gmc_v12_0_early_init` sets `connected_to_cpu` from
  `is_host_gpu_xgmi_supported`; `smuio_v15_0_8` provides that and is
  selected for SMUIO 15.0.8.
- [Phase 6] `git describe HEAD` = v7.3.6; `make kernelversion` = 7.3.6.
  Current lines 732–735 and 1066–1069 match the pre-patch text.
- [Phase 8] Failure mode taken from the commit text plus the coherent-
  vs-private pgmap placement in `kgd2kfd_init_zone_device` and the GUP
  coherent-folio migration in `mm/gup.c`. No separate user report was
  found.
- UNVERIFIED: No independent test log or bugzilla beyond the maintainer
  Reviewed-by.

**YES**

 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 44c5ab87bc243..090ca315fd137 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -749,7 +749,7 @@ svm_migrate_vma_to_ram(struct kfd_node *node, struct svm_range *prange,
 	migrate.start = start;
 	migrate.end = end;
 	migrate.pgmap_owner = SVM_ADEV_PGMAP_OWNER(adev);
-	if (adev->gmc.xgmi.connected_to_cpu)
+	if (adev->kfd.pgmap.type == MEMORY_DEVICE_COHERENT)
 		migrate.flags = MIGRATE_VMA_SELECT_DEVICE_COHERENT;
 	else
 		migrate.flags = MIGRATE_VMA_SELECT_DEVICE_PRIVATE;
@@ -1084,7 +1084,8 @@ int kgd2kfd_init_zone_device(struct amdgpu_device *adev)
 	 * should remove reserved size
 	 */
 	size = ALIGN(adev->gmc.real_vram_size, 2ULL << 20);
-	if (adev->gmc.xgmi.connected_to_cpu) {
+	if (adev->gmc.xgmi.connected_to_cpu &&
+	    amdgpu_ip_version(adev, GC_HWIP, 0) != IP_VERSION(12, 1, 0)) {
 		pgmap->range.start = adev->gmc.aper_base;
 		pgmap->range.end = adev->gmc.aper_base + adev->gmc.aper_size - 1;
 		pgmap->type = MEMORY_DEVICE_COHERENT;
-- 
2.53.0

