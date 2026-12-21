Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874359;
	b=BXcbdjm6wegbMgSEkfqoJAVy7sG74v3lkzo5xMj/cnX2DmkR6mvqhwPR8CsOXGIe5RG0
	 TWj50gdEB9ivn/XiZ9XoLzhOZ2yj0b3ql4C9chdGI1EgwGLupXxZEbrQ5bYiM9OUV7ksh
	 2itDJa3vfnuGbm2oSsHJ7smYuU7BQch5PmtXbSE+LesnWuC3wZ8ioPftlD+51ihFwAyFz
	 +d7aBMKKKPFTN75XINwmLPQkGPUBN0aNYIg8q76rkwX54NaSpFRUkfE/K4Rrq0ziDoSil
	 OhEiWsFJig94JcYo8xS66Obfq3pYmTnDviQ5Yw/ywsakKqCPs+PF2Oz4fCafvaoGzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2GiS0CR5Hzak1flFd2tlQ1ljbnHbEjSbMw6AhR1n/24=;
	b=FCLRom3TR8KzWzxClsJt9BRksmed2YPeguHBEhN9m/Y9/A1ce7IFlrFX+DIC/um1UN89
	 QuM9yUgfs0cqUBJzver4FjY0vJge5jNcM0iepAhsFCD6TweFaCKrGi2SY9Ae29MHHLRQZ
	 XwRHGcYH0dwxL+PzoZvV1l0j1WglPn5/Pb/NIRU5qCLLKvx0+njF57jw1s+XGItQ33n31
	 AdM959mVBlDRrnFo/iPqvyTwsFF6xuW0nuP5i58aAXM0vjy4dyhzOMvXZqloXFGtlJ+Fe
	 OHDtgbLLtS6FY6Uwnq5JPWSNYAVArSbQVGm96rNo1QAEN9j4R4eGNJhVqMeWzUMu+cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0tWTZGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBBF607BA99;
	Mon, 21 Dec 2026 17:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0tWTZGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111891F000DD;
	Mon, 21 Dec 2026 17:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874359;
	bh=2GiS0CR5Hzak1flFd2tlQ1ljbnHbEjSbMw6AhR1n/24=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0tWTZGshCmf4gKQV5Vxa5unG/vaF842tEchzA1EEuTTggQXuHS878KeYpeZwgU5Q
	 0liq3JWwY6Crrkr3RXye1b3MptvyhuF7coJdkBnLU8EK1rrDx9L5pqFVTJUnjQy1X0
	 M7ulSazlXD3D+nXUaqiwRJpVisdHouNduBjWTFJA6g8/FVnqZJe/xUBNjtTILNtX47
	 by97tm8fCARHW6Qxqn3UCWE6zPpF27gcEq4NSFJxQ/xByKh4QM0gYMvObTfExpPpIq
	 LfnKztaQMBfsE5wAhBGQPyYVbaAlk4cuktEJYYSSDSV5uSxjVobsdrWGz7JbeCrKb+
	 vx6urH6u18HDA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Bean Huo <beanhuo@micron.com>,
	Gaurav Sinha <gsinha@micron.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] nvme-pci: add NVME_QUIRK_APST_BUF_512 for Micron 2100AI/AT
Date: Mon, 21 Dec 2026 11:58:54 -0500
Message-ID: <20261221171316.1184659-619-sashal@kernel.org>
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

From: Bean Huo <beanhuo@micron.com>

[ Upstream commit 0a2aa9e35308577f38dda20e123592a6354b0eb8 ]

The APST table is 256 bytes and nvme_configure_apst() allocates exactly
that much, so the table can be the last 256 bytes of a page.

The Micron 2100AI/AT (PCI 1344:6001) reads the data for this command
in one 512 byte unit. When the table ends a page, the read reaches into
the next page, and with an IOMMU enabled this can be reported as a
fault. The command itself still completes.

Add NVME_QUIRK_APST_BUF_512 for this device. With the quirk, allocate
and map 512 zeroed bytes. kmalloc aligns a power-of-two size to that
size, so the buffer never crosses a page. PRPs carry no length, so the
command is unchanged.

The table format and the APST policy do not change. While here, use
the product name in the comment of this PCI entry.

Signed-off-by: Bean Huo <beanhuo@micron.com>
Signed-off-by: Gaurav Sinha <gsinha@micron.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Micron 2100AI/AT quirk fixes a real IOMMU fault on hardware this
7.3.6 tree already supports. It should be backported.

This tree is Linux 7.3.6 (`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL =
6`; `git describe` is `v7.3.6-9106-gd1461b6bd0c5b` on `autosel`).
Upstream `0a2aa9e35308577f38dda20e123592a6354b0eb8` is not an ancestor
of `v7.3.6`. The buggy APST allocation and PCI ID `1344:6001` are both
in that release.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [nvme-pci] [add] [NVME_QUIRK_APST_BUF_512 for
Micron 2100AI/AT]. The verb is “add”, and the object is a device quirk,
not a new feature.

**Step 1.2:** Record: No `Fixes:` tag. No `Reported-by:`. No `Tested-
by:`. No `Cc: stable`. `Reviewed-by: Christoph Hellwig <hch@lst.de>`.
`Signed-off-by: Bean Huo <beanhuo@micron.com>`, `Gaurav Sinha
<gsinha@micron.com>`, `Keith Busch <kbusch@kernel.org>`. No syzbot or
bugzilla link. The author and the second sign-off are Micron; Hellwig
and Busch are the NVMe maintainers.

**Step 1.3:** Record: The APST table is 256 bytes and
`nvme_configure_apst()` allocates exactly that. The Micron 2100AI/AT
(`1344:6001`) fetches the Set Features data in one 512-byte unit. If the
buffer is the last 256 bytes of a page, that read crosses into the next
page and an IOMMU reports a fault. The command still completes. The fix
allocates and maps 512 zeroed bytes for this device only. The table
contents and APST policy stay the same. No affected-version range is
stated.

**Step 1.4:** Record: This is a hardware quirk, not a hidden bug fix.
The failure mode (IOMMU fault on a DMA read past the mapped buffer) is
explicit.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/nvme/host/core.c` (+12/−2),
`drivers/nvme/host/nvme.h` (+7), `drivers/nvme/host/pci.c` (+3/−2).
Upstream stat is 22 insertions, 4 deletions. Functions touched:
`nvme_configure_apst()`, `nvme_quirk_name()`, and the PCI ID table.
Single-subsystem, surgical.

**Step 2.2:** Record:
- `nvme_configure_apst()` previously did `kzalloc_obj(*table)` and
  passed `sizeof(*table)` to `nvme_set_features()`. After the change,
  `len` starts at `sizeof(*table)` and becomes 512 only when
  `NVME_QUIRK_APST_BUF_512` is set. The same `len` is allocated with
  `kzalloc(len, GFP_KERNEL)` and passed as the DMA length. Non-quirked
  controllers still use 256 bytes.
- `nvme.h` adds `NVME_QUIRK_APST_BUF_512 = (1 << 25)` and the name
  `"apst_buf_512"`.
- The existing `1344:6001` entry keeps `NVME_QUIRK_BOGUS_NID` and ORs in
  the new quirk. The comment changes from “Micron Nitro NVMe” to “Micron
  2100AI/AT NVMe SSD”.

**Step 2.3:** Record: Hardware workaround / DMA overrun. `struct
nvme_feat_auto_pst` is `__le64 entries[32]` (256 bytes) in
`include/linux/nvme.h`. `nvme_set_features()` maps `buflen` through
`__nvme_submit_sync_cmd()` → `blk_rq_map_kern()`. PRPs carry no length,
so the device still issues its 512-byte read; the host must map a
512-byte, page-contained buffer. `mm/slab_common.c` documents that a
power-of-two kmalloc size is aligned to that size, so a 512-byte buffer
does not cross a page. `kzalloc_obj(*table)` expands to
`kzalloc(sizeof(*table), GFP_KERNEL)` via `default_gfp()` (`GFP_KERNEL`
when no flags are passed), so the non-quirk path is the same allocation
as before.

**Step 2.4:** Record: The change is obvious and limited to one device’s
quirk bit. Other controllers keep a 256-byte zeroed buffer and the same
Set Features length. No new API, no lock, no policy change. Regression
risk is low. The only backport friction is enum context (Phase 6).

## Phase 3: Git history

**Step 3.1:** Record: On `v7.3.6`, `nvme_configure_apst()` still does
`table = kzalloc_obj(*table)` and `nvme_set_features(...,
sizeof(*table), ...)`. That allocation pattern comes from APST support
added by Andy Lutomirski in `c5552fde102fcc` (2017). PCI `1344:6001` was
added by Bean Huo in `d5ceb4d1c50786` (2022-11-14, “Micron Nitro NVMe”,
`NVME_QUIRK_BOGUS_NID` only). `git merge-base --is-ancestor
d5ceb4d1c50786 v7.3.6` succeeds. The highest quirk bit in `v7.3.6` is
`NVME_QUIRK_ADMIN_PAGE_ALIGN = (1 << 23)`.

**Step 3.2:** Record: No `Fixes:` tag. The bug is the interaction of the
long-standing 256-byte APST buffer with this controller’s 512-byte
fetch, not a single recent regression commit.

**Step 3.3:** Record: `git log --grep='APST_BUF' -- drivers/nvme` shows
only this change. It is a single v1 patch, not part of a series.
`core.c`’s APST function and the `6001` PCI entry are unchanged between
`v7.3.6` and the parent of the quirk diff. `NVME_QUIRK_NO_FUA` (`1 <<
24`) appears only in a later commit, `4469610badb6c`, which is not an
ancestor of `v7.3.6`.

**Step 3.4:** Record: Bean Huo works on Micron NVMe quirks (he also
added `1344:6001` and the Micron 4100AT `DMAPOOL_ALIGN_512` entry that
is already in `v7.3.6`). Hellwig reviewed the patch; Busch applied it.

**Step 3.5:** Record: No functional prerequisite. `1161be71d1ec` (“nvme:
reject passthrough of driver-managed Set Features”, 2026-08-11) is
already in `v7.3.6`, which matches the patch note that userspace cannot
issue this Set Features command. The quirk bit does not depend on
`NVME_QUIRK_NO_FUA`. Bit 25 is free on `v7.3.6`. The patch can stand
alone.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` found one revision, v1, at
https://patch.msgid.link/20261127133538.3032289-1-beanhuo@iokpp.de
(2026-11-27). Christoph Hellwig replied on 2026-11-30: “I guess we have
to live with this” and gave `Reviewed-by:`. No NAK, no requested
rewrite. Keith Busch applied it to `nvme-7.4` as `0a2aa9e35308` on
2026-11-30. Below the `---` the author noted the change covers only
`nvme_configure_apst()`, not `nvmet` passthrough. The committed diff
matches v1.

**Step 4.2:** Record: Recipients were Keith Busch, Jens Axboe, Christoph
Hellwig, Sagi Grimberg, and `linux-nvme@lists.infradead.org`, plus Bean
Huo and Gaurav Sinha. The subsystem maintainers were on the patch;
Hellwig reviewed it and Busch took it.

**Step 4.3:** Record: No external bug tracker. The report is from the
device vendor. The symptom is an IOMMU fault when the 256-byte APST
buffer ends a page. No user count beyond that report.

**Step 4.4:** Record: Standalone patch. `b4 dig -a` shows only v1. No
companion patches are required.

**Step 4.5:** Record: The original thread has no stable nomination and
no discussion of withholding it. A lore stable-list search returned HTTP
403, so a separate stable thread was not confirmed.

## Phase 5: Code semantics

**Step 5.1:** Record: `nvme_configure_apst()`, `nvme_quirk_name()`, PCI
ID `1344:6001`.

**Step 5.2:** Record: `nvme_configure_apst()` is called from
`nvme_init_ctrl_finish()` and from `nvme_set_latency_tolerance()` when
the controller is live. `nvme_init_ctrl_finish()` runs from PCI probe
(`nvme_pci_alloc_dev` path, `pci.c` probe) and from `nvme_reset_work()`
(reset and resume). The same helper is also used by TCP, RDMA, FC, Apple
NVMe, and the loop target, but the quirk bit is set only from the PCI ID
table, so only this PCI device takes the 512-byte path.

**Step 5.3:** Record: The function builds the APST table and calls
`nvme_set_features()` → `nvme_features()` → `__nvme_submit_sync_cmd()` →
`blk_rq_map_kern()` with the buffer length. Quirks are copied from
`id->driver_data` in `nvme_pci_alloc_dev()` into `ctrl->quirks`
(`unsigned long`).

**Step 5.4:** Record: Reachable on every probe and reset of this SSD
when the controller reports APST support (`ctrl->apsta`).
`nvme_init_identify()` sets `apst_enabled` from `id->apsta` unless
`NVME_QUIRK_NO_APST` is set; this ID does not have that quirk. The
disable path still falls through to `nvme_set_features()` with the
buffer, so the DMA happens even when the table is programmed off. An
unprivileged user does not need to do anything; boot and resume are
enough. Whether the fault fires depends on kmalloc placement (a 256-byte
slot at the end of a page).

**Step 5.5:** Record: The same tree already carries the same class of
workaround: `NVME_QUIRK_DMAPOOL_ALIGN_512` and
`NVME_QUIRK_ADMIN_PAGE_ALIGN`, including Micron 4100AT (`1344:6004`).
`quirks_show()` walks every set bit, so bit 25 still prints. The module-
parameter parser in `nvme_parse_quirk_names()` stops at the first bit
whose name is `"unknown"`. On a tree that has bit 25 and no bit 24,
`nvme.quirks=...:apst_buf_512` would not match by name. The PCI ID path
does not use that parser.

## Phase 6: This tree

**Step 6.1:** Record: The bug is in this tree. At `v7.3.6`,
`nvme_configure_apst()` allocates and maps 256 bytes, and `1344:6001` is
present with only `NVME_QUIRK_BOGUS_NID`. Upstream `0a2aa9e35308` is not
contained in `v7.3.6`. The device ID has been present since 2022; the
short APST buffer has been present since 2017.

**Step 6.2:** Record: `core.c` and `pci.c` match the patch context on
`v7.3.6` (`git diff v7.3.6 <parent>` has no APST or `6001` changes).
`nvme.h` does not apply cleanly: the hunk context is `NVME_QUIRK_NO_FUA
= (1 << 24)`, and that enumerator is absent from `v7.3.6`. Bit 25 is
free. The adjustment is to add the new flag after bit 23. That is a
context fix, not a logic change.

**Step 6.3:** Record: No other APST buffer-size fix is in `v7.3.6`. `git
log --grep='APST_BUF' -- drivers/nvme` finds only this patch.

## Phase 7: Subsystem

**Step 7.1:** Record: NVMe PCI host driver (`drivers/nvme/host/`).
Criticality: IMPORTANT. It affects users of this SSD, not every system.

**Step 7.2:** Record: The NVMe PCI quirk table is actively maintained.
`v7.3.6` already contains several 2026 quirk entries (Micron 4100AT,
Kioxia XG10d). This is a new entry on a mature driver, not a new
subsystem.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Systems with a Micron 2100AI/AT
(`1344:6001`) and an IOMMU enabled. The device has had an in-tree PCI ID
since 2022.

**Step 8.2:** Record: Trigger is controller init and reset/resume
whenever the drive reports APST, which is the default. The fault occurs
when the 256-byte allocation sits at the end of a page. No special user
action. Not a userspace-triggered security bug; it is a device DMA over-
read of the host buffer.

**Step 8.3:** Record: IOMMU fault on an out-of-bounds device read. The
vendor says the Set Features command still completes. Severity is HIGH
for the affected machines (fault on probe/resume, DMA past the mapped
buffer) rather than a universal panic. With the IOMMU off, the extra 256
bytes are a read of the next page. The fix maps zeros instead.

**Step 8.4:** Record: Benefit is high for owners of this drive: it stops
a real IOMMU fault on a normal boot/resume path, same class as quirks
already shipped in this tree. Risk is low: about 20 lines, one PCI ID,
maintainer-reviewed, and the non-quirk allocation is unchanged. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: Vendor-written quirk for a DMA over-read that faults the IOMMU;
  device ID already in 7.3.6 since 2022; reviewed by Hellwig and applied
  by Busch; small; no behavior change for other drives; sister alignment
  quirks already in this tree; APST setup runs on every probe and reset.
- Against: The fault is probabilistic and the command still completes.
  `nvme.h` needs a trivial context adjustment because bit 24 is unused
  on `v7.3.6`. No `Cc: stable` and no separate bug report (absence of
  that tag is expected). `nvmet` passthrough is intentionally unchanged.
- Unresolved: The stable mailing list search was refused with HTTP 403.
  Nothing in the original review thread argues against a backport.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. The allocation/mapping change
   matches the described 512-byte fetch; kmalloc alignment for 512 is
   documented in `mm/slab_common.c`; Hellwig reviewed it and Busch
   applied it. The vendor authors are the ones describing the device
   behavior.
2. Fixes a real bug that affects users? PASS. IOMMU fault on
   probe/resume for a drive the kernel already claims to support.
3. Important issue? PASS. Hardware quirk and DMA past the mapped buffer.
   Stable rules list hardware quirks explicitly. Severity is an IOMMU
   fault, not a speculative cleanup.
4. Small and contained? PASS. 22 insertions, 4 deletions, three files in
   one driver.
5. No new features or APIs? PASS. One quirk bit on an existing PCI ID.
   APST policy and the table format stay the same. The quirk name is
   consumed by the existing `nvme.quirks` parameter and sysfs, the same
   way every other quirk bit is.
6. Can apply to this tree? PASS, with a trivial `nvme.h` context edit.
   `core.c` and `pci.c` match `v7.3.6`. Bit 25 is free. No missing
   helper or structure.

**Step 9.3:** Record: Hardware quirk for an existing device ID. That is
an explicit stable exception.

**Step 9.4:** The 7.3.6 driver programs a 256-byte APST buffer. This
controller reads 512 bytes and faults the IOMMU when that buffer ends a
page. The patch gives only that PCI ID a 512-byte, page-contained zeroed
buffer and maps that length. It is small, reviewed, and confined to
hardware that this tree already supports.

## Verification

- [Phase 1] Parsed the supplied message: quirk addition, vendor sign-
  offs, `Reviewed-by: Christoph Hellwig`, `Signed-off-by: Keith Busch`.
  No `Fixes:`, `Reported-by`, `Tested-by`, or `Cc: stable`.
- [Phase 2] Upstream diff `0a2aa9e35308` is 3 files, +22/−4. Local
  `v7.3.6` code uses `kzalloc_obj(*table)` and `sizeof(*table)`. `struct
  nvme_feat_auto_pst` is 32 `__le64`s (256 bytes).
- [Phase 2] `kzalloc_obj` → `__alloc_objs(kzalloc, default_gfp(), ...)`;
  `default_gfp()` with no flags is `GFP_KERNEL`
  (`include/linux/gfp_types.h`).
- [Phase 2] `nvme_set_features()` passes `buflen` to
  `__nvme_submit_sync_cmd()`, which maps it with `blk_rq_map_kern()`.
- [Phase 2] `mm/slab_common.c` states power-of-two kmalloc sizes are
  aligned to that size.
- [Phase 3] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`. Makefile
  is 7.3.6. `v7.3.6` tag is `1a0388846138e`, 2026-11-23.
- [Phase 3] `git merge-base --is-ancestor 0a2aa9e35308 v7.3.6` is false.
  `d5ceb4d1c50786` (PCI `6001`, 2022-11-14) and `1161be71d1ec` are
  ancestors of `v7.3.6`. `4469610badb6c` (`NVME_QUIRK_NO_FUA`) is not.
- [Phase 3] `git diff v7.3.6 <quirk-parent>` shows no APST or `6001`
  changes; the only `nvme.h` quirk delta is `NO_FUA` at bit 24.
- [Phase 3] `git log --grep='APST_BUF' -- drivers/nvme` returns only
  this patch.
- [Phase 4] `b4 dig -c 0a2aa9e35308` →
  https://patch.msgid.link/20261127133538.3032289-1-beanhuo@iokpp.de.
  `b4 dig -a` shows only v1. `b4 dig -w` lists Busch, Axboe, Hellwig,
  Grimberg, and linux-nvme.
- [Phase 4] Thread mbox: Hellwig `Reviewed-by` with no change request;
  Busch “applied to nvme-7.4” as `0a2aa9e35308`. Author note below `---`
  limits the fix to `nvme_configure_apst()`.
- [Phase 4] lore.kernel.org stable search returned HTTP 403. UNVERIFIED:
  no separate stable-list thread could be read.
- [Phase 5] Callers: `nvme_init_ctrl_finish()` from PCI probe and
  `nvme_reset_work()`, plus `nvme_set_latency_tolerance()`. PCI quirks
  come from `id->driver_data` in `nvme_pci_alloc_dev()`.
- [Phase 5] `quirks_show()` prints every set bit.
  `nvme_parse_quirk_names()` stops at the first unnamed bit (relevant
  only if bit 24 stays empty).
- [Phase 6] `v7.3.6` `nvme.h` quirk enum ends at bit 23. `v7.3.6`
  `pci.c` has `1344:6001` with only `NVME_QUIRK_BOGUS_NID`.
- [Phase 8] `ctrl->apsta = id->apsta` and, without `NVME_QUIRK_NO_APST`,
  `apst_enabled = id->apsta`. The done path still calls
  `nvme_set_features()` with the buffer.

**YES**

 drivers/nvme/host/core.c | 14 ++++++++++++--
 drivers/nvme/host/nvme.h |  7 +++++++
 drivers/nvme/host/pci.c  |  5 +++--
 3 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 8b15ec0604c12..f81c08de42f83 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2971,6 +2971,7 @@ static bool nvme_apst_get_transition_time(u64 total_latency,
 static int nvme_configure_apst(struct nvme_ctrl *ctrl)
 {
 	struct nvme_feat_auto_pst *table;
+	size_t len = sizeof(*table);
 	unsigned apste = 0;
 	u64 max_lat_us = 0;
 	__le64 target = 0;
@@ -2991,7 +2992,16 @@ static int nvme_configure_apst(struct nvme_ctrl *ctrl)
 		return 0;
 	}
 
-	table = kzalloc_obj(*table);
+	/*
+	 * Some controllers fetch 512 bytes for the 256 byte table.  Give them
+	 * a zeroed 512 byte buffer.  kmalloc aligns a power-of-two size to
+	 * that size, so the buffer never crosses a page and the extra fetch
+	 * stays inside it.
+	 */
+	if (ctrl->quirks & NVME_QUIRK_APST_BUF_512)
+		len = 512;
+
+	table = kzalloc(len, GFP_KERNEL);
 	if (!table)
 		return 0;
 
@@ -3066,7 +3076,7 @@ static int nvme_configure_apst(struct nvme_ctrl *ctrl)
 
 done:
 	ret = nvme_set_features(ctrl, NVME_FEAT_AUTO_PST, apste,
-				table, sizeof(*table), NULL);
+				table, len, NULL);
 	if (ret)
 		dev_err(ctrl->device, "failed to set APST feature (%d)\n", ret);
 	kfree(table);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 0b353cb7cb089..94bb6fddb3eea 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -198,6 +198,11 @@ enum nvme_quirks {
 	 * do not advertise FUA so the block layer emulates it.
 	 */
 	NVME_QUIRK_NO_FUA			= (1 << 24),
+
+	/*
+	 * The controller fetches 512 bytes for the 256 byte APST table
+	 */
+	NVME_QUIRK_APST_BUF_512			= (1 << 25),
 };
 
 static inline char *nvme_quirk_name(enum nvme_quirks q)
@@ -253,6 +258,8 @@ static inline char *nvme_quirk_name(enum nvme_quirks q)
 		return "admin_page_align";
 	case NVME_QUIRK_NO_FUA:
 		return "no_fua";
+	case NVME_QUIRK_APST_BUF_512:
+		return "apst_buf_512";
 	}
 
 	return "unknown";
diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 422fa787decc3..6f02294bf77ed 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4242,8 +4242,9 @@ static const struct pci_device_id nvme_id_table[] = {
 				NVME_QUIRK_IGNORE_DEV_SUBNQN, },
 	 { PCI_DEVICE(0x1344, 0x5407), /* Micron Technology Inc NVMe SSD */
 		.driver_data = NVME_QUIRK_IGNORE_DEV_SUBNQN },
-	 { PCI_DEVICE(0x1344, 0x6001),   /* Micron Nitro NVMe */
-		 .driver_data = NVME_QUIRK_BOGUS_NID, },
+	 { PCI_DEVICE(0x1344, 0x6001),   /* Micron 2100AI/AT NVMe SSD */
+		 .driver_data = NVME_QUIRK_BOGUS_NID |
+				NVME_QUIRK_APST_BUF_512, },
 	{ PCI_DEVICE(0x1344, 0x6004),	/* Micron 4100AT */
 		.driver_data = NVME_QUIRK_DMAPOOL_ALIGN_512, },
 	{ PCI_DEVICE(0x1e0f, 0x0032),	/* KIOXIA XG10d */
-- 
2.53.0

