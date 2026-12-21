Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875060;
	b=PpFHMMM919qTW44ybm9QmhzyEY2fb8r8kWzaMCIXdsrT2iQBg+uQ68OmB7I/n7uHTm04
	 iTYoc5hzfJhhlN7SvcxQ91zIs4EUgc48cSEe9QrG4SUlHOrCsx/USkSxNmK/e4MgGtbfM
	 dYI+UDlc5K4Gnl3m3Ssp1Y/wJN2/HGeSF6Gn4krHfHKEbjWHbhWSdJX9Cqt16nJyTrnP+
	 NlwWL19GRTQbE5NViNBkAhXRQMI1XuuB3C60r9wZRL0nZJxa+M+OcRh/mQkqucFjFk3KR
	 BTyQp7GaGJblIswmSr3tUT+zc19MYqvKHbLSrt2iUNEZANpYyaP89TpheuRHEzZG+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Fbunt3akyoduqX9nNWYLCKsFTWwYMtHhKdnVVPjFOQI=;
	b=CTlGcPGoKVlJu3/tmYqqs6uL6X6bm/mHG4M4mUWQMO4ZYAWAaOr54KgWuz8wXLIFITjV
	 UcXGoODHjQsfKB7tf5AhwYQrw8/wIdrYqbYjRBW/wZbeHERCtMP7FdCrfhwUpYYwvvQG/
	 k//rNikxHlaGpJ/Yb/gK6hOOmkiOAPLcGCoYGataWsdPavXKy4B7LDVjNO8KvSGXNkzV7
	 6kKvtmztZhg1G/+f3FCnJ97A9SXOJfFWsfc/nfT0lU5O/TGectGI3H5jt+ygmyEbNhvqE
	 dN/bWkBO7PoIoyh33mW8R9e7ei50BpJGNeZXY/NhhgnAgvdgyBycr856NezIRR4pg3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXxMXhwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFAC6073B55;
	Mon, 21 Dec 2026 17:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXxMXhwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92121F000D9;
	Mon, 21 Dec 2026 17:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875060;
	bh=Fbunt3akyoduqX9nNWYLCKsFTWwYMtHhKdnVVPjFOQI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mXxMXhwpV68ScP3HC6zkHoWRFo5FeApnsJroVn/5p7QV+iVVtaUiMSkoQmLP7WeCj
	 7Jz3j+GApJ8mOwzF9GGvFWiLwq1ZP3qrQeBi98dqexajArotxq4VPN8DVQ1hqbnE2/
	 O/t4X5fgcvNr6JszmJnMgIz1NNYXs6xAEG0WO3sNMWil9IjRBA1pZHRU6usmiDP9DK
	 GhUgexLVUcK6nE0/vhQJfmv8XJsyrVDKSxGDQ0oeWlf+2Z33yijckcWQgDmqOjJ69Y
	 OEp8He2d6iPqNfzS84/Px2XVHx8Ejo1ch/fd4BHzTpxeEwyfchfux4Y5TiObhvI8+t
	 nT28UwahkBRKQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Junjie Cao <junjie.cao@intel.com>,
	Li Ming <ming.li@zohomail.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	alison.schofield@intel.com,
	vishal.l.verma@intel.com,
	ira.weiny@intel.com,
	bwidawsk@kernel.org,
	dan.j.williams@intel.com,
	linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] cxl/regs: Reject register blocks in an unassigned BAR
Date: Mon, 21 Dec 2026 12:05:33 -0500
Message-ID: <20261221171316.1184659-1018-sashal@kernel.org>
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

From: Junjie Cao <junjie.cao@intel.com>

[ Upstream commit dc96f35358a14c75f1e931b1c2cb743187735f8b ]

cxl_decode_regblock() only checks that the Register Locator offset fits
pci_resource_len().  A BAR the PCI core could not place is reset to zero
start, end and flags while config space keeps the firmware value, so a
zero offset passes and the block is mapped at physical address 0.  On
x86 ioremap() of the reserved low megabyte succeeds, the component
register header does not match, and a switch port fails with "HDM
decoder capability not found", pointing at the HDM decoders rather than
at the BAR.

Reject a BAR with no length or still unassigned, next to the existing size
check.  Skip empty Register Locator entries first: they decode as BAR0
offset 0 and would trip the check, and nothing looks them up.

Seen with edk2-stable202602 (f6489621b8ae, reverted in stable202605),
which places 64-bit non-prefetchable BARs behind a bridge in the
prefetchable window.  Linux refuses to claim them and the switch
upstream and downstream port BAR0s find no room in the 32-bit window.
QEMU q35 with a CXL switch, Fedora 43 edk2-ovmf-20260213, before:

pci 0000:0d:00.0: BAR 0 [mem size 0x00010000 64bit]: can't assign; no space
cxl_port port2: HDM decoder capability not found

after:

pcieport 0000:0d:00.0: BAR0: not assigned (type: 1)
cxl_port port2: No component registers mapped
cxl_port port2: Failed to map HDM decoder capability

Link: https://github.com/tianocore/edk2/issues/13104
Signed-off-by: Junjie Cao <junjie.cao@intel.com>
Reviewed-by: Li Ming <ming.li@zohomail.com>
Reviewed-by: Dave Jiang <dave.jiang@intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Link: https://patch.msgid.link/20260910093858.535969-1-junjie.cao@intel.com
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `dc96f35358a1` to the checked-out **Linux v7.3.6** tree. A
failed PCI BAR assignment can make this tree probe 64 KiB at physical
address zero as CXL component registers. The patch prevents that access
and identifies the unassigned BAR. The switch still needs a valid BAR to
operate. The patch applies cleanly, the patched file compiles, and all
six local decoder checks passed.

### Phase 1 — Commit message

| Step | Record: finding |
|---|---|
| 1.1 | **`cxl/regs` · Reject.** Reject Register Locator entries that
refer to an unassigned PCI BAR. |
| 1.2 | **Signed-off-by** Junjie Cao `<junjie.cao@intel.com>` and Dave
Jiang `<dave.jiang@intel.com>`. **Reviewed-by** Li Ming
`<ming.li@zohomail.com>`, Dave Jiang `<dave.jiang@intel.com>`, and
Jonathan Cameron `<jonathan.cameron@oss.qualcomm.com>`. Both **Link**
trailers are present. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailers. [Firmware
report](https://github.com/tianocore/edk2/issues/13104) · [Patch submiss
ion](https://patch.msgid.link/20260910093858.535969-1-
junjie.cao@intel.com) |
| 1.3 | The author reports that Fedora 43’s February 2026 OVMF placed
non-prefetchable BARs in a prefetchable bridge window. Linux could not
reassign the switch BARs. On QEMU q35, the CXL driver then reported a
missing HDM decoder. After the patch, the first CXL-related diagnostic
identifies BAR0 as unassigned. The linked report identifies the test
kernel as `v7.2-rc3` and records successful enumeration with the May
firmware revert. [Firmware results and kernel
logs](https://github.com/tianocore/edk2/issues/13104) |
| 1.4 | This is an explicit resource-validation fix. Its material effect
is that the driver stops before probing an address PCI did not assign to
the device. |

### Phase 2 — Diff

| Step | Record: finding |
|---|---|
| 2.1 | One file, `drivers/cxl/core/regs.c`, one hunk, **14 insertions
and zero deletions**. Only `cxl_decode_regblock()` changes. |
| 2.2 | Previously, the decoder rejected `offset > pci_resource_len()`.
Zero offset therefore passed for a zero-length BAR. The new hunk first
skips an empty locator silently, then warns and rejects a nonempty
locator if the BAR has zero length or carries `IORESOURCE_UNSET`. An
assigned BAR continues through the existing offset check and address
calculation. |
| 2.3 | **PCI resource-validation error.** The local PCI core clears the
start, end, and flags of a failed ordinary BAR. `pci_resource_len()`
returns zero when the end is zero. Checking length catches this cleared
state. Checking `IORESOURCE_UNSET` also catches an unassigned resource
that retains a size. [PCI resource reset](/home/sasha/linux-
cve/drivers/pci/setup-bus.c:394) · [PCI length
definition](/home/sasha/linux-cve/include/linux/pci.h:2337) |
| 2.4 | The decoder already returns a Boolean, and its caller already
skips rejected entries. The fix uses that existing path before
publishing an address. The regression risk is low. One deliberate
behavior change is that an inaccessible component block can no longer be
mistaken for a readable block lacking HDM capability, a distinction that
matters to the single-downstream-port fallback. [Locator
loop](/home/sasha/linux-cve/drivers/cxl/core/regs.c:331) · [HDM
fallback](/home/sasha/linux-cve/drivers/cxl/core/hdm.c:1266) |

### Phase 3 — Git history

| Step | Record: finding |
|---|---|
| 3.1 | Blame identifies `6c7f4f1e51c2` as introducing the current
comparison and address calculation in `cxl_decode_regblock()`, first
released in v6.2. The underlying assumption is older. `303ebc1b1741`
introduced a helper that added the locator offset to the BAR start, and
`2703c16c75ae` used it for switch-port enumeration in v5.18. Ancestry
checks confirm the switch path and current comparison are in this
checkout. |
| 3.2 | No `Fixes` trailer to follow. The attribution above comes from
blame, the introducing diffs, and release-tag ancestry. |
| 3.3 | File history shows related changes to the warning’s register
type (`5c88a9ccd4c4`), instance counting (`448a60e85ae2`), DVSEC
definitions (`6612bd9ff0b1`), and Type 2 mapping (`2c599da8231f`). The
candidate is a standalone patch. |
| 3.4 | The path-limited author search found this candidate as Junjie
Cao’s only commit under `drivers/cxl/` through the inspected
`origin/master`. Local `MAINTAINERS` lists Jiang and Cameron as CXL
maintainers and Li Ming as a designated reviewer. [CXL
maintainers](/home/sasha/linux-cve/MAINTAINERS:6563) |
| 3.5 | All prerequisites exist locally, including
`CXL_REGLOC_RBI_EMPTY`, `pci_resource_len()`, `pci_resource_flags()`,
and `IORESOURCE_UNSET`. The local file is byte-identical to the upstream
preimage. No prerequisite cherry-pick or adjustment is needed. |

### Phase 4 — Mailing list and external report

| Step | Record: finding |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. Its revision search found
one standalone v1. The six-message thread contains three human reviews
and no human objection or stable nomination. An automated reviewer
raised separate, pre-existing concerns about BAR type/index and
capability bounds. The thread did not establish a crash or corruption
from this reported incident. [Original
discussion](https://lore.kernel.org/linux-
cxl/20260910093858.535969-1-junjie.cao@intel.com/) |
| 4.2 | `b4 dig -w` confirmed that the CXL maintainers and reviewers,
`linux-cxl`, and `linux-kernel` were included. The saved replies confirm
the three `Reviewed-by` trailers. |
| 4.3 | The firmware reporter held QEMU and the guest kernel constant
and varied OVMF. The affected firmware left BAR0 unassigned on the
upstream port and four downstream ports, and no endpoint appeared below
the switch. The reporter rated the firmware issue low urgency. This
verifies one CXL report. The separate vGPU report cited there concerns
firmware allocation and does not establish a second CXL incident.
[Firmware comparison](https://github.com/tianocore/edk2/issues/13104) |
| 4.4 | The revision and author/subject searches found the same single-
patch thread. No companion patch was identified. |
| 4.5 | No stable-specific nomination or objection was verified. Direct
stable-archive queries returned HTTP 403, and targeted `b4` stable
queries returned 404. A stable-list control query succeeded. The verdict
does not depend on an inference from those search results. |

### Phase 5 — Code semantics

| Step | Record: finding |
|---|---|
| 5.1 | The only modified function is `cxl_decode_regblock()`. |
| 5.2 | Its sole direct caller is `__cxl_find_regblock_instance()`, used
by first-match lookup, indexed lookup, and instance counting. Consumers
include port component-register discovery, PCI device-register setup,
and PMU enumeration. The SFC Type 2 driver also uses the PCI component-
register setup helper. [Locator lookup](/home/sasha/linux-
cve/drivers/cxl/core/regs.c:302) · [SFC caller](/home/sasha/linux-
cve/drivers/net/ethernet/sfc/efx_cxl.c:49) |
| 5.3 | The decoder extracts the locator fields, consults PCI resource
metadata, and fills `reg_type`, `resource`, and `max_size`. Mapping
happens later. When no matching entry survives, lookup sets `resource`
to `CXL_RESOURCE_NONE`, which is distinct from physical zero. [Lookup
result](/home/sasha/linux-cve/drivers/cxl/core/regs.c:341) · [Sentinel
definition](/home/sasha/linux-cve/drivers/cxl/cxl.h:250) |
| 5.4 | `cxl_mem_probe()` starts port enumeration.
`find_component_registers()` carries the decoded **address alone** into
switch-port creation. When the first downstream port is added,
`cxl_setup_comp_regs()` supplies a fresh **64 KiB** size and calls
register setup, which invokes `ioremap()`. This explains how the driver
can read a component header even though the original BAR length was
zero. With the fix, the missing-resource sentinel causes setup to skip
that mapping. This is a device-enumeration path. No direct unprivileged
trigger was established. [Address handoff](/home/sasha/linux-
cve/drivers/cxl/core/port.c:1600) · [Fixed-size
setup](/home/sasha/linux-cve/drivers/cxl/core/port.c:765) · [First
downstream port](/home/sasha/linux-cve/drivers/cxl/port.c:242) ·
[Mapping](/home/sasha/linux-cve/drivers/cxl/core/regs.c:421) |
| 5.5 | Generic PCI mapping code likewise checks resource validity
before mapping. `__pci_ioremap_resource()` rejects `IORESOURCE_UNSET`,
and `pci_iomap_range()` rejects a range whose length does not extend
past the offset. No inspected CXL lookup requests the empty locator
type. [PCI BAR mapping](/home/sasha/linux-cve/drivers/pci/pci.c:217) ·
[PCI range mapping](/home/sasha/linux-cve/drivers/pci/iomap.c:29) |

### Phase 6 — Local applicability

| Step | Record: finding |
|---|---|
| 6.1 | `git describe HEAD` returned **`v7.3.6`**. `make -s
kernelversion` returned **`7.3.6`**. HEAD is `1a0388846138`. The
vulnerable comparison and address calculation are present. [Checked-out
decoder](/home/sasha/linux-cve/drivers/cxl/core/regs.c:272) |
| 6.2 | **Clean apply.** `git apply --check --verbose` succeeded on the
upstream diff. Both HEAD’s file and the upstream preimage resolve to
blob `20c2d9fbcfe7d`. The patched translation unit compiled with the
checkout’s x86-64 kernel headers. |
| 6.3 | The local file history and source show no equivalent validation.
The candidate is not an ancestor of HEAD. |

### Phase 7 — Subsystem context

| Step | Record: finding |
|---|---|
| 7.1 | **IMPORTANT, hardware-specific.** This is register discovery
shared by CXL drivers. The demonstrated impact is on a PCI-attached CXL
switch and the endpoints below it. [CXL
configuration](/home/sasha/linux-cve/drivers/cxl/Kconfig:2) |
| 7.2 | The last 20 local `drivers/cxl/` commits show active
maintenance, including port lifetime, decoder setup, PMU initialization,
and error-path fixes. The faulty address calculation itself is long-
standing. |

### Phase 8 — Impact and risk

| Step | Record: finding |
|---|---|
| 8.1 | Affected users are those enumerating PCI CXL register blocks
backed by an unassigned BAR. The documented configuration is a QEMU CXL
switch using Fedora’s February 2026 OVMF. |
| 8.2 | The demonstrated trigger is a nonempty locator at offset zero
after PCI fails to place the BAR. It occurred during enumeration with
the reported firmware and topology. It requires no timing race.
Population frequency and an unprivileged trigger are unverified. |
| 8.3 | **MEDIUM for the demonstrated kernel failure.** The driver
probes the wrong physical range and reports a missing decoder. The
switch remains unusable while its BAR is unassigned. The evidence
establishes neither a kernel crash nor data corruption. |
| 8.4 | **Meaningful benefit, low regression risk.** Stable users avoid
an actual wrong-address probe and get a diagnostic naming the failed
BAR. The validation is confined to discovery, skips empty entries
quietly, and preserves the tested assigned-BAR cases. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the observed failure,
the verified 64 KiB mapping path in this checkout, the exact preimage
match, and the narrow fix. The limits are that firmware or PCI
allocation must still supply a usable BAR, only one CXL incident was
verified, and I did not independently boot the QEMU configuration. The
local tests exercised decoder decisions and did not perform MMIO.

**9.2 Record:** The six requested criteria, evaluated against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8), are:

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Author’s before/after QEMU
logs, three reviews, local compile, six decoder checks. |
| Fixes a real user-visible bug | **PASS** | Failed assignment leads to
a wrong-address probe and a misleading HDM failure. |
| Important issue | **PASS** | Probing physical memory outside an
assigned device resource is a concrete driver correctness issue. The
observed severity is medium. |
| Small and contained | **PASS** | 14 added lines, one hunk, one
function. |
| No new feature or API | **PASS** | The change uses the existing
rejection and lookup paths. |
| Applies to this tree | **PASS** | Identical preimage, successful dry
run, and successful object compilation. |

**9.3 Record:** No exception is needed. This is a resource-validation
bug fix.

**9.4 Record:** The technical evidence supports backporting the upstream
patch unchanged to `v7.3.6`.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the worktree and HEAD. The matching project directory
had no memory index. Path-limited subject searches located the upstream
commit on `origin/master`. `git show` verified its author, body, and
trailers. |
| 2 | Inspected the commit diff, blob diff, and `--numstat`. Read the
local PCI reset, assignment, length, and flag definitions. Confirmed one
hunk and both rejected resource states. |
| 3 | Ran line-scoped blame, inspected the introducing and predecessor
diffs, and checked ancestry against release tags and HEAD. Reviewed the
last 20 file commits, path-limited author and function-history searches,
and `MAINTAINERS`. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then read all six
saved messages. Read the linked firmware report. Direct lore web access
failed, including the stable-query retry. After initializing the `b4`
library, the targeted CXL search recovered the thread. A broader search
returned 503. Separate stable discussion remains unverified. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace lookup, port creation, first-downstream-port setup, mapping,
header reads, and HDM error handling. Verified the x86 zero-size check
and the switch path’s separate 64 KiB size. Located the generic PCI
comparison in `drivers/pci/iomap.c` after an initial obsolete-path
lookup. |
| 6 | Checked the version with two commands, compared blob IDs, tested
candidate ancestry, inspected recent local file history, and dry-ran the
exact diff. Built the patched `regs.o` in a temporary directory and
verified the x86-64 object and CXL symbols. |
| 7 | Read CXL Kconfig and maintainership entries and inspected the last
20 subsystem commits. |
| 8 | Compared the reported topology and firmware results with the local
control flow. Ran the patched decoder with local kernel headers,
synthetic PCI resources, and a counted warning stub. All six cases
passed: empty entry, cleared BAR, sized-but-unset BAR, assigned BAR at
offset zero, valid nonzero offset, and excessive offset. |
| 9 | Checked the six criteria against the local stable rules. The
verdict uses the verified wrong-address probe, clean applicability, and
test evidence. Broader deployment frequency, independent local hardware
reproduction, and security consequences remain unverified. |

**YES**

 drivers/cxl/core/regs.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/cxl/core/regs.c b/drivers/cxl/core/regs.c
index 20c2d9fbcfe7d..41416fa2ce4a4 100644
--- a/drivers/cxl/core/regs.c
+++ b/drivers/cxl/core/regs.c
@@ -277,6 +277,20 @@ static bool cxl_decode_regblock(struct pci_dev *pdev, u32 reg_lo, u32 reg_hi,
 	u64 offset = ((u64)reg_hi << 32) |
 		     (reg_lo & PCI_DVSEC_CXL_REG_LOCATOR_BLOCK_OFF_LOW);
 
+	if (reg_type == CXL_REGLOC_RBI_EMPTY)
+		return false;
+
+	/*
+	 * A BAR the PCI core could not place is reset to zero; decoding it
+	 * would map the block at physical address 0.
+	 */
+	if (!pci_resource_len(pdev, bar) ||
+	    (pci_resource_flags(pdev, bar) & IORESOURCE_UNSET)) {
+		dev_warn(&pdev->dev, "BAR%d: not assigned (type: %d)\n", bar,
+			 reg_type);
+		return false;
+	}
+
 	if (offset > pci_resource_len(pdev, bar)) {
 		dev_warn(&pdev->dev,
 			 "BAR%d: %pr: too small (offset: %pa, type: %d)\n", bar,
-- 
2.53.0

