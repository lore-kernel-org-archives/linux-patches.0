Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874321;
	b=cWdRu42poykC0L9DHYFPIKk8QvKmlGcy8mx2ntPqu9ECP3AoR5tPa85C7WM36XFQzBLx
	 pfNCssSf8EK0HRGtykpo1DCWMkYrn0bxGuYFkJHin+54pYvSXDElPkpgqMyI7wiC6Nz6Z
	 JF8j3k/15WVPtWB7zA+RuHEjLHaNC89ogn4htLoPwwM/t4g0cw/g0OwQD6tCHLUevNcw4
	 hYsf88Y1WS38oBz3SdMLLzhqCuM05WZILdMjlAtDXHxaD9O2PEOmtbuj91ITdfZ1Knhrn
	 Hjlcpu+btUeqUdAiADOqCDYb6pCBPcXvnkiSfKUHYPH6rOTrhkdDM4PwIHu7fd2YHFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pAEB3kN+1Ai9+aWaC29mDRrmLhBfjqVV/9zCHfrbLtw=;
	b=PN/Gw+tVerm5/C6aJhHYcb1DMu+2SGTP34b7Egt0mw6evXSlay86pvR88ZB0PdmAgwV4
	 0zYl0e1e0R0rQS0mmf0pSVA2e6FfUl02L4hQxdqeefloIAseoKK2xCk+PeQv9t4CIQic6
	 x5USXERrAVEA1wq0haxJA9lk4rUmdpvjyLXrVXxSn/2VXKwQxBtbCsgeqEhDB9XNSMoko
	 AcXzyhdbZTnVrL4YEWEGDI/TdHlafbZBvMhUC7T5qdUNGXuNq3VHtm9cIdxue+nz3XHwq
	 WW5wlCUHKwGW9iBCmuwXmunVjgV8cRNQ0Dwz6VxhIDIdJFfcWm3jJykikk/8EWS20og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWZ8Tn2w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7956107F09;
	Mon, 21 Dec 2026 17:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWZ8Tn2w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAA4E1F000DA;
	Mon, 21 Dec 2026 17:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874321;
	bh=pAEB3kN+1Ai9+aWaC29mDRrmLhBfjqVV/9zCHfrbLtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HWZ8Tn2wIRmZuwZiH+1RA0cic9SA3m6oNe4VLYOZSd6wh5a1PuZQWQhhE/u6dHmEA
	 17vSPDEBNG3Stf5O81BwR046ZXHYZFNol0oHC5OOTt8z+ugPc8OjBrP7wbt+NhYSpS
	 jhKbQJw+j622hAfxpdPq9o459kmo0ZHmy2jx0P1O+b91A02c5MbWb0wsFKfKg5Qu3E
	 V+KiTU6kZglhY/F6nVsoVE/B2bWGniLPqa2S+S8DysnLG3J6rZuz5dCb57+xX8GF7L
	 xl0dR29WYIJZ/kz7QK8om5iaPM2/x6F6EeCQ2+vsQBeVYU+5gNy93qJZyAg4NhWG4W
	 f+OPDgBWbvKDQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Andrew Jones <andrew.jones@oss.qualcomm.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Joerg Roedel <joerg.roedel@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	joro@8bytes.org,
	will@kernel.org,
	paul.walmsley@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	iommu@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] iommu/riscv: Report cache coherency capability
Date: Mon, 21 Dec 2026 11:58:34 -0500
Message-ID: <20261221171316.1184659-599-sashal@kernel.org>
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

From: Andrew Jones <andrew.jones@oss.qualcomm.com>

[ Upstream commit 3069e8f3e1e9bdf007316eadae4d1777065e7b78 ]

VFIO and iommufd require IOMMU_CAP_CACHE_COHERENCY because they use
IOMMU_CACHE mappings and have no userspace cache-maintenance path.

RISC-V page tables preserve physical memory attributes for IOMMU_CACHE
mappings. Svpbmt marks mappings without IOMMU_CACHE as non-cacheable,
but preserving physical attributes cannot make a noncoherent device
path coherent.

Report the capability only for devices marked DMA coherent. This limits
userspace assignment to paths that can honor cacheable mappings.

Signed-off-by: Andrew Jones <andrew.jones@oss.qualcomm.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

On the checked-out **Linux v7.3.6** tree, commit `3069e8f3e1e9` corrects
a user-visible failure. The RISC-V IOMMU driver omits its capability
callback, so VFIO rejects even a DMA-coherent device with `-EINVAL`
before registering it. iommufd independently rejects the same capability
result during bind. The patch applies unchanged. I cross-built the
patched driver for RISC-V and ran four checks against its compiled
callback under QEMU. Physical device assignment was not tested.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `iommu/riscv`, action `Report`. The stated
  intent is to report cache coherency for devices whose DMA path
  supports it.
- **1.2 Record:** The complete trailers are `Signed-off-by: Andrew Jones
  <andrew.jones@oss.qualcomm.com>`, `Reviewed-by: Jason Gunthorpe
  <jgg@nvidia.com>`, and `Signed-off-by: Joerg Roedel
  <joerg.roedel@amd.com>`. There is no `Fixes`, `Reported-by`, `Tested-
  by`, `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author explains that VFIO and iommufd use
  cacheable mappings and provide no userspace cache-maintenance
  mechanism. An ordinary RISC-V cacheable mapping preserves the physical
  memory attributes, so the answer depends on the endpoint’s DMA
  coherency. The message gives no affected version, crash trace, or
  reproducer. [Original submission](https://lore.kernel.org/r/2026082111
  2100.572037-1-andrew.jones@oss.qualcomm.com/)
- **1.4 Record:** “Report” describes a correctness fix. The missing
  callback gives a false negative that consumers turn into a
  registration or bind failure.

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/iommu/riscv/iommu.c`, with **12
  additions and zero deletions**. The patch adds one function,
  `riscv_iommu_capable()`, and wires it into `riscv_iommu_ops`.
- **2.2 Record:** Hunk one includes `<linux/dma-map-ops.h>`. Hunk two
  answers `IOMMU_CAP_CACHE_COHERENCY` with `dev_is_dma_coherent(dev)`
  and returns false for other requests. Hunk three installs `.capable`,
  allowing normal capability queries to reach the function.
- **2.3 Record:** The bug is an incorrect capability result.
  `device_iommu_capable()` returns false when `.capable` is absent. For
  ordinary RAM, the RISC-V PTE encoder leaves the memory type at its
  physical default for `IOMMU_CACHE`. With Svpbmt, it explicitly selects
  non-cacheable memory when that flag is absent. [IOMMU
  core](/home/sasha/linux-cve/drivers/iommu/iommu.c:2007) · [RISC-V PTE
  encoder](/home/sasha/linux-
  cve/drivers/iommu/generic_pt/fmt/riscv.h:229)
- **2.4 Record:** The change is narrow and uses the DMA subsystem’s
  existing definition of coherency. Builds with noncoherent DMA support
  read the device flag. Coherent-only builds use the helper’s constant-
  true result. This makes the accuracy of the platform’s DMA description
  the relevant risk. The callback adds no locking, allocation, or PTE
  changes. [DMA helper](/home/sasha/linux-cve/include/linux/dma-map-
  ops.h:223) · [RISC-V DMA setup](/home/sasha/linux-
  cve/arch/riscv/mm/dma-noncoherent.c:143)

### Phase 3 — Git history

- **3.1 Record:** Blame and inspection of `822e8bc68505` show that the
  original RISC-V ops table omitted `.capable`. Commit `488ffbf18171`
  added paging domains. Both first appeared in the v6.13 development
  cycle and are ancestors of this checkout.
- **3.2 Record:** No `Fixes` trailer was supplied. The introduction was
  established directly from the original ops table and release-tag
  ancestry.
- **3.3 Record:** Recent local driver history includes command-queue
  fixes, NAPOT invalidation, and Svpbmt support. The queue changes are
  already reflected in the exact preimage. The local PTE encoding and
  feature advertisement are present in `6c21eb174c6c` and
  `f196a8668797`.
- **3.4 Record:** Andrew Jones previously contributed RISC-V IOMMU
  platform MSI support (`d5f88acdd6ff`) and an IOMMU DMA locking fix
  (`5a9e89ea34e0`). The local `MAINTAINERS` file lists Tomasz Jeznach
  for RISC-V IOMMU, Jason Gunthorpe for iommufd, and Joerg Roedel for
  the IOMMU subsystem. [RISC-V IOMMU](/home/sasha/linux-
  cve/MAINTAINERS:23510) · [iommufd](/home/sasha/linux-
  cve/MAINTAINERS:13713) · [IOMMU subsystem](/home/sasha/linux-
  cve/MAINTAINERS:13699)
- **3.5 Record:** The callback, capability enum, and DMA helper
  interfaces it needs exist locally. It calls no MSI-remapping or
  series-specific function. Its standalone application and cross-build
  both succeeded.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the August 21 standalone submission
  by patch ID. The earlier v3 patch answered true unconditionally. V4
  restricted the answer to DMA-coherent devices. Gunthorpe reviewed that
  version and explicitly requested a separate submission. V4, the
  standalone posting, the later v5 posting, and the committed diff share
  the same patch ID. I found no outstanding objection to that predicate.
  [V3 patch](https://lore.kernel.org/r/20260807181713.228535-16-
  andrew.jones@oss.qualcomm.com/) · [Reviewer’s request](https://lore.ke
  rnel.org/r/20260820214730.GC244917@nvidia.com/) · [V5 posting](https:/
  /lore.kernel.org/r/20260831145943.313726-10-
  andrew.jones@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed that the IOMMU, Linux RISC-V,
  and LKML lists received the patch. Recipients included Jeznach,
  Gunthorpe, Roedel, Will Deacon, and Robin Murphy. Gunthorpe supplied
  the review, and Roedel acknowledged application upstream. [Standalone
  thread](https://lore.kernel.org/r/20260821112100.572037-1-
  andrew.jones@oss.qualcomm.com/)
- **4.3 Record:** There is no linked bug report. I found no field
  reproducer, affected-user count, or callback-specific hardware test in
  the reviewed messages. The failure is independently verifiable from
  the local error paths.
- **4.4 Record:** This was patch 17/21 in the v4 MSI-remapping and VFIO
  series and 09/17 in v5. The series also addressed legacy VFIO type1,
  KVM, and interrupt handling. Those changes matter to broader
  passthrough support. They are unnecessary for this callback to return
  the correct result during registration. [Series cover letter](https://
  lore.kernel.org/r/20260820214150.545737-1-
  andrew.jones@oss.qualcomm.com/)
- **4.5 Record:** Stable-list searches for the subject and upstream hash
  returned no matches. A broader RISC-V/coherency query returned older
  release mail. I found no stable-specific nomination or objection for
  this change.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `riscv_iommu_capable()` is the only new function. The
  existing functions named in the diff hunk headers supply surrounding
  context.
- **5.2 Record:** The direct caller is `device_iommu_capable()` through
  `ops->capable`. For VFIO PCI registration, the path is
  `vfio_pci_probe()` → `vfio_pci_core_register_device()` →
  `vfio_register_group_dev()` → `__vfio_register_dev()`. The final
  function returns `-EINVAL` for an IOMMU-backed device that fails the
  check, before `vfio_device_add()`. [PCI
  registration](/home/sasha/linux-
  cve/drivers/vfio/pci/vfio_pci_core.c:2281) · [VFIO
  rejection](/home/sasha/linux-cve/drivers/vfio/vfio_main.c:375)
- **5.3 Record:** The callback’s only callee is
  `dev_is_dma_coherent(dev)`. It queries the endpoint passed by the
  consumer. It does not advertise `IOMMU_CAP_ENFORCE_CACHE_COHERENCY`,
  which iommufd queries separately. [iommufd bind
  checks](/home/sasha/linux-cve/drivers/iommu/iommufd/device.c:229)
- **5.4 Record:** The userspace `VFIO_DEVICE_BIND_IOMMUFD` ioctl reaches
  the physical-device bind operation through VFIO’s first-open path.
  `vfio_iommufd_physical_bind()` calls `iommufd_device_bind()`, whose
  IOMMU-backed path also returns `-EINVAL` on the missing capability.
  For vfio-pci, the earlier registration failure already prevents
  opening the device. [Ioctl dispatch](/home/sasha/linux-
  cve/drivers/vfio/vfio_main.c:1370) · [Physical
  bind](/home/sasha/linux-cve/drivers/vfio/iommufd.c:121) · [iommufd
  rejection](/home/sasha/linux-cve/drivers/iommu/iommufd/device.c:236)
- **5.5 Record:** Arm SMMU also implements a hardware-dependent answer
  to this capability. Another consumer, vhost-vDPA, rejects its generic
  IOMMU-domain allocation with `-ENOTSUPP` on a false result. I did not
  establish an affected physical vDPA configuration. [Arm SMMU
  predicate](/home/sasha/linux-cve/drivers/iommu/arm/arm-smmu/arm-
  smmu.c:1405) · [vhost-vDPA check](/home/sasha/linux-
  cve/drivers/vhost/vdpa.c:1384)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The checked-out ops table lacks `.capable`, and its
  driver blob exactly matches the candidate’s preimage, `fe8e6d0f8a23b`.
  [Local ops table](/home/sasha/linux-
  cve/drivers/iommu/riscv/iommu.c:1506)
- **6.2 Record:** `git apply --check --verbose` succeeded unchanged. An
  isolated RISC-V build of the patched driver object also succeeded with
  `CONFIG_RISCV_IOMMU`, `CONFIG_RISCV_DMA_NONCOHERENT`,
  `CONFIG_VFIO_PCI`, `CONFIG_VFIO_DEVICE_CDEV`, and `CONFIG_IOMMUFD`
  enabled.
- **6.3 Record:** The candidate is not an ancestor of `HEAD`. Path-
  limited history and direct inspection found no equivalent callback or
  alternate handling of the missing capability.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, with platform-specific reach. The
  change is confined to the RISC-V IOMMU driver. Its observable effect
  is at existing consumers of that driver’s capability results.
- **7.2 Record:** The last 20 local RISC-V IOMMU changes show active
  maintenance, including queue error handling, invalidation, and page-
  table work. Blame independently dates this omission to the original
  ops table.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of DMA-coherent
  endpoints behind this IOMMU who need an interface that checks cache
  coherency. The local Kconfig permits the tested VFIO cdev/iommufd
  configuration. Its legacy VFIO container does not select type1 on
  RISC-V. [VFIO Kconfig](/home/sasha/linux-cve/drivers/vfio/Kconfig:19)
  · [Legacy type1 selection](/home/sasha/linux-
  cve/drivers/vfio/Kconfig:41)
- **8.2 Record:** The failure is deterministic whenever an otherwise
  eligible device reaches the check. VFIO registration happens during
  driver probe. The bind ioctl is available to users granted access to
  the device node. Deployment frequency is unknown. [VFIO device-access
  documentation](/home/sasha/linux-cve/Documentation/driver-
  api/vfio.rst:317)
- **8.3 Record:** **HIGH functional impact for the affected
  configuration.** VFIO refuses to register the device, making it
  unavailable through that interface. I found no evidence of a crash,
  corruption, or security incident.
- **8.4 Record:** **High benefit for affected users, low backport
  risk.** The fix removes a deterministic false rejection, follows the
  established DMA attribute, and leaves iommufd’s independent interrupt-
  isolation check in force. Passing the coherency check alone does not
  establish end-to-end passthrough on a particular board. [Independent
  MSI check](/home/sasha/linux-cve/drivers/iommu/iommufd/device.c:245)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the two concrete
  `-EINVAL` paths, the local PTE semantics, the reviewer-requested
  standalone submission, an exact preimage, a successful cross-build,
  and four passing callback checks. The limiting evidence is the absence
  of a field report or physical assignment test and the separate
  interrupt requirements for full passthrough.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The predicate matches the DMA
and PTE semantics. The compiled callback passed coherent, noncoherent,
enforce-coherency, and no-execute checks. |
| Fixes a real user-visible bug | PASS | Existing VFIO registration and
iommufd bind paths reject coherent devices. |
| Important issue | PASS | An affected device is entirely unavailable
through VFIO. |
| Small and contained | PASS | One driver file, 12 additions, one
callback. |
| No new feature or API | PASS | Corrects the result of an existing
kernel query used by existing interfaces. |
| Applies to the local tree | PASS | Exact preimage, clean application
check, successful RISC-V object build. |

- **9.3 Record:** No exception category is needed. This is a driver
  correctness fix.
- **9.4 Record:** Backport the standalone commit to the checked-out
  v7.3.6 tree.

### Verification

- **Phase 1:** Read the supplied message and matched it to the upstream
  Git object by subject, author, full message, and trailers.
- **Phase 2:** Compared the preimage and postimage blobs, checked `git
  show --numstat`, and read all three hunks, the core fallback, DMA
  helper, and RISC-V PTE encoder.
- **Phase 3:** Ran line-limited `git blame`, inspected the introducing
  commits, checked ancestry against release tags and `HEAD`, and
  searched path-limited driver and author history. Checked the reviewer
  and maintainer roles in `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig`, `-a`, `-w`, and `-m`. Direct archive GETs
  and an initial search-helper lookup failed. The b4 mbox and archive
  POST searches succeeded. Read the v3 predicate, v4 review, standalone
  replies, and v5 posting. Compared `git patch-id --stable` results and
  searched the stable archive by subject, SHA, and capability.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  source reads to trace the ops dispatch, VFIO probe, ioctl and bind
  paths, mapping flags, and neighboring driver patterns.
- **Phase 6:** Verified the version by tag and Makefile, compared blob
  IDs, checked ancestry and alternate-fix history, ran `git apply
  --check`, and cross-built the patched object. Initial sandbox commands
  failed because `/tmp` had exhausted its inodes. The checks succeeded
  with an isolated temporary build directory, which was removed.
- **Phase 7:** Read the driver Kconfig and maintainer entries and
  inspected the last 20 commits under `drivers/iommu/riscv`.
- **Phase 8:** Checked the exact error returns, VFIO access
  documentation, and independent MSI gate. Under RISC-V user-mode QEMU,
  the compiled callback returned false for a noncoherent endpoint, true
  for a coherent endpoint, and false for both
  `IOMMU_CAP_ENFORCE_CACHE_COHERENCY` and `IOMMU_CAP_NOEXEC`.
- **Phase 9:** Compared the findings with the checked-out stable rules.
  **Unverified:** physical VFIO assignment, affected deployment count,
  and platform firmware accuracy. The verdict rests on the verified
  capability result and its registration consequence.

**YES**

 drivers/iommu/riscv/iommu.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/iommu/riscv/iommu.c b/drivers/iommu/riscv/iommu.c
index fe8e6d0f8a23b..fbdca69c436e1 100644
--- a/drivers/iommu/riscv/iommu.c
+++ b/drivers/iommu/riscv/iommu.c
@@ -16,6 +16,7 @@
 #include <linux/acpi_rimt.h>
 #include <linux/compiler.h>
 #include <linux/crash_dump.h>
+#include <linux/dma-map-ops.h>
 #include <linux/init.h>
 #include <linux/iommu.h>
 #include <linux/iopoll.h>
@@ -1444,6 +1445,16 @@ static struct iommu_group *riscv_iommu_device_group(struct device *dev)
 	return generic_device_group(dev);
 }
 
+static bool riscv_iommu_capable(struct device *dev, enum iommu_cap cap)
+{
+	switch (cap) {
+	case IOMMU_CAP_CACHE_COHERENCY:
+		return dev_is_dma_coherent(dev);
+	default:
+		return false;
+	}
+}
+
 static int riscv_iommu_of_xlate(struct device *dev, const struct of_phandle_args *args)
 {
 	return iommu_fwspec_add_ids(dev, args->args, 1);
@@ -1505,6 +1516,7 @@ static void riscv_iommu_release_device(struct device *dev)
 
 static const struct iommu_ops riscv_iommu_ops = {
 	.of_xlate = riscv_iommu_of_xlate,
+	.capable = riscv_iommu_capable,
 	.identity_domain = &riscv_iommu_identity_domain,
 	.blocked_domain = &riscv_iommu_blocking_domain,
 	.release_domain = &riscv_iommu_blocking_domain,
-- 
2.53.0

