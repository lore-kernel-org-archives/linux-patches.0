Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874372;
	b=FUCOBJekb/p+zlfZ0jD/vCx3BRH8VbtvZ9/Btibcrm8+QGzRvE/H9r91/jmdSWLrj3lb
	 FP1bdYk9KH+U8XIADrhw+HBqqoadiP8LZ6XNK/KFl5w+j14vjROTVPHalWYuYqyCJR4Pf
	 ka3aP1YhVbRSgIdNwqILfwWx8J5j14y6E+WrT5G9DcHkKcxoLFP29dbUMAUO9YPjCvZc/
	 f2r/yBTlJcmWSs7jDmm5tcZuGvYJi/eoU8LnmOPWiNZC7r1c0aw/MurIgelVU18dpyXSB
	 HxmStpSRO+R0Q55UlSuKmaja91YjWJyFbyZpD928l6xZXD1M9JC//Ep0Z+39NlL5wPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9yVyykNG8vS9+8mvZVzi9W8qjYYdDVN6Y4ZAWRD4BsI=;
	b=eGG1zriv+bV5aby7ezYq4WaQAOk5UcsJfK1nCIlV5+ld8JNjDVZmVcemSlp4ugTPov1B
	 5zD1kLEjbMRw7qjsBgmEddiSPzk7Bhsy1xCB+ivYuW63yD73Xsnyf322/JpvFmdNg07LA
	 Ze4zYULyA4KtO/SbD2CcF1CvFI9kXShrp8ldaNktNiFkBDRYYjC4tT0Iy0Dji2gDFmglu
	 sRo2Tbvl6F58eoUnkPvY2qqZotZzpmn3ngy7Ay0tSwZ/anJZccYanzA1+VlKb5mTdmzSr
	 pBE+TzI+OWHJdSLa10BE4s2DE4xR6zl3+4jk6u5YTfh6dTSjw5EEY5iAFVU+96bOfzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSfUa9+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49769607BABF;
	Mon, 21 Dec 2026 17:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSfUa9+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 145681F000DC;
	Mon, 21 Dec 2026 17:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874372;
	bh=9yVyykNG8vS9+8mvZVzi9W8qjYYdDVN6Y4ZAWRD4BsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bSfUa9+RpRh52LIPForzpRyTC8kbnRWb6BlFnUuDv7cyfKJwMrhuvd6LKK7OcC1I7
	 AmSwatC2DZn5elaRHbWKGgwdAEFjgo4pvxQ68d9q+LZcjN61S5lJ08t/MFsfn3F/U6
	 P1soRhvboW4u5MsdRoWKDO30TxT3Ie7yXDXv2N7X08OVYzQL46G97tT69fnaqCWzM+
	 ORetJX9tvNqIcLC3DdJ4vql6I1wYimEZamw/XKhEs5UytYhmJSvX8mJZLH2HjEB1fE
	 gJdkmklsMFBBZQ5a9HRgVsgsUnnDsU92KZG+mFjmGG0prHl2wEsevvLvMng+QjHYql
	 jMf8S7IAwnwEg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: sun wenhan <sun.wenhan@zte.com.cn>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	paul.walmsley@sifive.com,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] riscv: align pcie bus assign logic with ARM64
Date: Mon, 21 Dec 2026 11:59:01 -0500
Message-ID: <20261221171316.1184659-626-sashal@kernel.org>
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

From: sun wenhan <sun.wenhan@zte.com.cn>

[ Upstream commit 5e15d0342d3cfb15d5527d8eefa58c2f72d5d541 ]

RISC-V currently relies on the asm-generic default of
pcibios_assign_all_busses() returning 1, so the kernel always
re-assigns all PCI bus numbers and ignores the bus numbers already
set up by the firmware. This has two downsides.

As UEFI 2.8 has brought mature firmware support to RISC-V servers,
the OS can trust and inherit the PCI bus enumeration done by the
BIOS, skipping a redundant re-enumeration at boot and improving the
boot time.

The unconditional re-assignment also causes bus numbering conflicts
during PCI rescan. When a root port that is not the last one in the
hierarchy is removed and the bus is rescanned, the kernel fails
with:

    pci_bus 0000:01: busn_res: can not insert [bus 01-ff] under
    [bus 00-ff] (conflicts with (null) [bus 02])

Define pcibios_assign_all_busses() the same way as ARM64, so that
RISC-V also preserves the bus numbers assigned by the firmware by
default instead of always re-assigning them. This keeps RISC-V
consistent with the other major architectures.

Signed-off-by: sun wenhan <sun.wenhan@zte.com.cn>
Link: https://patch.msgid.link/20260929173053186td0a5D4tn7cNBN-R8JyEp@zte.com.cn
[pjw@kernel.org: fixed submitter name to align with the S-o-b]
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `5e15d0342d3c` to the checked-out **Linux v7.3.6** tree. In a
focused test using this tree’s PCI scanner, removing and rediscovering
the middle of three root ports caused two ports to exchange bus numbers
and left their child-bus links incorrect. With the candidate applied and
`PCI_REASSIGN_ALL_BUS` clear, all three ports retained the correct
buses. The patch applies cleanly, and both affected PCI objects cross-
compile for RV64.

The benefit depends on the host. A driver that explicitly requests
reassignment still takes the old path. That includes the normal `pci-
host-generic` configuration used in an independent QEMU report. The
reason to backport is the verified fix for hosts that leave the flag
clear. [Local host-controller policy](/home/sasha/linux-
cve/drivers/pci/controller/pci-host-common.c:227) · [Independent RISC-V
report](https://lkml.rescloud.iu.edu/2609.3/00117.html)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `riscv`, action `align`. The stated intent
  is to make PCI bus reassignment follow the existing ARM64 policy.
- **1.2 Record:** The trailers are `Signed-off-by: sun wenhan
  <sun.wenhan@zte.com.cn>`, the September 29 `Link:`, and `Signed-off-
  by: Paul Walmsley <pjw@kernel.org>`. Paul also recorded that he
  corrected the submitter name. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers.
  [Linked submission](https://patch.msgid.link/20260929173053186td0a5D4t
  n7cNBN-R8JyEp@zte.com.cn)
- **1.3 Record:** The author describes a rescan after removal of a non-
  last root port. The attempted reservation of buses `01–ff` overlaps
  the surviving reservation for bus `02`. The message also claims a
  boot-time benefit and mentions UEFI 2.8. It gives neither a timing
  measurement nor an affected kernel release. [Original thread](https://
  lore.kernel.org/all/20260929173053186td0a5D4tn7cNBN-
  R8JyEp@zte.com.cn/)
- **1.4 Record:** The neutral subject understates a correctness fix. The
  local scanner can select a surviving sibling’s bus by number after
  rediscovery changes bridge iteration order. Phase 8 gives the before-
  and-after result.

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/riscv/include/asm/pci.h`, **+5/−0**.
  One hunk adds a comment, one macro definition, and a blank line. No
  function body changes.
- **2.2 Record:** Previously, RISC-V inherited a constant `1`. The new
  macro tests `PCI_REASSIGN_ALL_BUS`. With the flag clear, the scanner
  processes a valid configured bridge using its existing secondary and
  subordinate numbers in pass zero. An unconfigured or detectably
  invalid bridge still goes through reassignment. Device discovery still
  runs. [Generic default](/home/sasha/linux-cve/include/asm-
  generic/pci.h:14) · [Bridge scan](/home/sasha/linux-
  cve/drivers/pci/probe.c:1452)
- **2.3 Record:** This is a bus-number allocation and lookup bug. Forced
  reassignment clears bridge numbers in pass zero. In pass one, absent
  fixed Enhanced Allocation bus numbers, the scanner selects `max + 1`
  and looks up any existing bus with that number. A rediscovered bridge
  is appended to the device list, so scan order can differ from the
  order that produced the existing numbers. [Reassignment
  path](/home/sasha/linux-cve/drivers/pci/probe.c:1492) · [Device-list
  insertion](/home/sasha/linux-cve/drivers/pci/probe.c:2764)
- **2.4 Record:** The expression matches ARM64 and reuses the PCI core’s
  two existing scan paths. The material regression risk is at boot.
  Firmware and Linux can choose different valid bus numbers, so a stable
  update can change a device address used in configuration. [ARM64
  definition](/home/sasha/linux-cve/arch/arm64/include/asm/pci.h:14) ·
  [Documented address-based PCI options](/home/sasha/linux-
  cve/Documentation/admin-guide/kernel-parameters.txt:5040)

### Phase 3 — History and prerequisites

- **3.1 Record:** `6d60b6ee0c97` introduced the explicit RISC-V constant
  `1`. It first appeared in v4.15, with ancestry verified against v4.14
  and v4.15-rc1. `a2912b45b082` moved the same policy into `asm-
  generic/pci.h` for v6.0. Both commits are ancestors of this checkout.
- **3.2 Record:** The candidate has no `Fixes:` target. Blame and the
  original diffs establish the history above.
- **3.3 Record:** The target header’s local history contains the
  generic-header conversion, NUMA support, and minimum I/O and memory
  address changes. A relevant PCI change elsewhere is `fda8749ba736`,
  which explicitly requests reassignment in `pci_host_common_init()`
  outside probe-only mode. It is present in v7.3.6. [Local
  implementation](/home/sasha/linux-cve/drivers/pci/controller/pci-host-
  common.c:213)
- **3.4 Record:** An author-email search under `arch/riscv` found only
  this candidate in the inspected upstream history. Paul Walmsley is a
  listed RISC-V maintainer. The author is not listed in that entry.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:23495)
- **3.5 Record:** The candidate is standalone. `PCI_REASSIGN_ALL_BUS`,
  `pci_has_flag()`, and the configured-bridge scan path all exist
  locally. No prerequisite patch or adaptation is needed. [Flag
  definition](/home/sasha/linux-cve/include/linux/pci.h:1167) · [Flag
  accessor](/home/sasha/linux-cve/include/linux/pci.h:1192)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` found September 22 and September 29
  submissions, both labeled `[PATCH]`. Paul reported that the first did
  not apply and that its cited commit `bd8cbe66c01d` could not be found
  in mainline. The resend removed that reference. His final feedback
  concerned revision labeling and sender identity. The September 29 diff
  produces the exact committed header. I found no later revision,
  technical objection to the resend, or stable nomination in the thread.
  [First review](https://lists.openwall.net/linux-
  kernel/2026/09/25/2379) · [Final review](https://lore.kernel.org/all/f
  d6c0052-5592-45b0-809c-83ea2cf8af64@kernel.org/)
- **4.2 Record:** `b4 dig -w` showed Paul Walmsley, Palmer Dabbelt,
  Albert Ou, Alexandre Ghiti, `linux-riscv`, `linux-kernel`, and Jianjun
  Wang among the recipients. Paul replied. Neither PCI maintainer Bjorn
  Helgaas nor `linux-pci` appeared on the candidate’s recipient list.
  [Submission and
  replies](https://patchew.org/linux/202609220934.68M9Y2eC015972%40mse-
  db.zte.com.cn/)
- **4.3 Record:** The first submission attributed the diagnostic to
  earlier work. It does not establish an independent hardware test by
  the submitter. A separate report from Jianjun Wang documents swapped
  subtrees and an NVMe probe failure on a RISC-V QEMU guest. Wang tested
  a different PCI-core patch on a `pci-host-generic` guest. The number
  of affected users is unknown. [First
  submission](https://lists.openwall.net/linux-kernel/2026/09/22/1240) ·
  [Wang’s report and test
  results](https://lkml.rescloud.iu.edu/2609.3/00117.html)
- **4.4 Record:** Both submissions were single patches. Wang’s proposal
  changes the forced-reassignment path in `drivers/pci/probe.c`. This
  candidate independently fixes the flag-clear case by selecting the
  configured-bridge path. [Related PCI-core proposal](https://lore.kerne
  l.org/all/20260924054115.75574-1-jianjun.wang@linux.alibaba.com/)
- **4.5 Record:** The stable archive returned no matches for the exact
  subject or the recent RISC-V/function query. A broader symptom search
  returned unrelated release mail. I found no stable-specific nomination
  or objection.

### Phase 5 — Code semantics

- **5.1 Record:** The only modified interface is the architecture macro
  `pcibios_assign_all_busses()`.
- **5.2 Record:** The local PCI core has two uses in
  `pci_scan_bridge_extend()` and one in
  `pci_cardbus_scan_bridge_extend()`. The former controls bridge
  scanning. The latter affects reserved CardBus numbers when walking
  ancestor ranges. [PCI bridge](/home/sasha/linux-
  cve/drivers/pci/probe.c:1452) · [CardBus](/home/sasha/linux-
  cve/drivers/pci/setup-cardbus.c:272)
- **5.3 Record:** The macro reads the global `pci_flags`. The relevant
  scanner operations are config-space reads and writes,
  `pci_find_bus()`, `pci_add_new_bus()`, and
  `pci_bus_insert_busn_res()`. The last function logs the reported
  conflict. Its caller continues and later attempts to shrink and
  reinsert the range, so the log alone cannot establish device loss.
  [Bus lookup](/home/sasha/linux-cve/drivers/pci/search.c:143) ·
  [Resource insertion and retry](/home/sasha/linux-
  cve/drivers/pci/probe.c:3313)
- **5.4 Record:** The global sysfs path is `rescan_store()` →
  `pci_rescan_bus()` → `pci_scan_child_bus()` →
  `pci_scan_child_bus_extend()` → `pci_scan_bridge_extend()`. Root-bus
  enumeration also reaches the scanner at boot, including through the
  RISC-V ACPI path. [Sysfs entry](/home/sasha/linux-cve/drivers/pci/pci-
  sysfs.c:463) · [Rescan](/home/sasha/linux-
  cve/drivers/pci/probe.c:3501) · [ACPI root scan](/home/sasha/linux-
  cve/drivers/acpi/pci_root.c:1097)
- **5.5 Record:** ARM64, ARM, and PowerPC use the same reassignment
  flag. The generic host driver provides the important local
  qualification. Outside probe-only mode it explicitly sets that flag
  before invoking `pci_host_probe()`. [Host-driver flag
  setting](/home/sasha/linux-cve/drivers/pci/controller/pci-host-
  common.c:227)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`. The Makefile agrees. The checked-out RISC-V header
  includes the generic header without overriding the constant-true
  policy. [Makefile](/home/sasha/linux-cve/Makefile:2) · [RISC-V
  header](/home/sasha/linux-cve/arch/riscv/include/asm/pci.h:30)
- **6.2 Record:** The entire target header matches the candidate
  parent’s blob. `git apply --check --index` passed. Both
  `drivers/pci/probe.o` and `drivers/pci/setup-cardbus.o` built for RV64
  with the patch.
- **6.3 Record:** The checked-out scanner still uses `max + 1` in the
  affected branch. The local host-common change controls when
  reassignment is required, but the constant-true RISC-V macro also
  forces it when the flag is clear. No equivalent fix was found in this
  tree. [Local scanner](/home/sasha/linux-cve/drivers/pci/probe.c:1514)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, platform-specific.** This is RISC-V PCI
  enumeration policy. The change is confined to the RISC-V header and is
  consumed by the shared PCI scanner.
- **7.2 Record:** The last 20 `arch/riscv` commits show active
  architecture maintenance, including KVM, MM, BPF, and device-tree
  fixes. The target header itself had last changed in 2022.

### Phase 8 — Impact and risk

- **8.1 Record:** The benefiting population is RISC-V PCI systems where
  `PCI_REASSIGN_ALL_BUS` is clear. The flag is global. The ACPI root-
  scanning path can leave it clear, and the generic host driver skips
  setting it in probe-only mode. [Global flag](/home/sasha/linux-
  cve/drivers/pci/setup-bus.c:38) · [ACPI host path](/home/sasha/linux-
  cve/drivers/pci/pci-acpi.c:1656)
- **8.2 Record:** The verified trigger is software removal and
  rediscovery of a non-last root port while sibling buses remain
  registered. The global sysfs rescan attribute has mode `0200`. This is
  an administrative operation under default permissions. It does not
  require a timing race. [Sysfs handlers](/home/sasha/linux-
  cve/drivers/pci/pci-sysfs.c:463) · [Write-only attribute
  mode](/home/sasha/linux-cve/include/linux/sysfs.h:266)
- **8.3 Record:** **High functional impact when a device fails to
  probe.** The focused test used the local scan functions, three modeled
  root ports, and simulated PCI configuration and resource operations.
  With the flag clear, the old header produced bus order `1/3/2`, one
  range conflict, and incorrect bridge-to-child links. The patched
  header produced `1/2/3`, zero conflicts, and correct links. With
  reassignment explicitly set, both headers produced the old result.
  Wang’s separate guest test establishes the NVMe consequence of the
  underlying bug. [Independent NVMe
  result](https://lkml.rescloud.iu.edu/2609.3/00117.html)
- **8.4 Record:** **Favorable benefit-to-risk ratio.** The benefit is
  correct device topology after rescan on eligible hosts. The principal
  risk is visible at boot. In the focused test, firmware numbering
  starting at `8` became `1` under the old policy and stayed `8` after
  the patch. Initially unnumbered bridges still received numbers.
  Address-dependent configurations deserve weight in the decision. [PCI
  device naming](/home/sasha/linux-cve/drivers/pci/probe.c:2063)

### Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes the verified
  topology error and correction, longstanding local exposure, clean
  application, and successful RV64 compilation. Evidence against
  includes the change to boot-time PCI addresses and incomplete coverage
  of forced-reassignment hosts. Physical-board behavior, deployment
  prevalence, and boot-time improvement remain unverified. The verdict
  relies on the rescan result.
- **9.2 Record:** The six requested criteria are assessed below against
  the local rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Existing ARM64 policy, focused
before-and-after test, RV64 cross-build |
| Fixes a real user-affecting bug | PASS | Incorrect bridge-to-child
links after an administrative rescan |
| Important issue | PASS | Incorrect device topology can prevent an
endpoint from probing |
| Small and contained | PASS | Five added lines in one architecture
header |
| No new feature or API | PASS | Uses the existing PCI flag and scan
paths |
| Applies to this tree | PASS | Identical parent header, clean apply
check, successful compilation |

- **9.3 Record:** No exception category is needed. This is a runtime
  enumeration fix.
- **9.4 Record:** For v7.3.6, preventing incorrect bridge ownership on
  flag-clear hosts justifies the change in boot numbering policy.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by path and subject on `origin/master`. Read
its full message and trailers with `git log` and `git show`. |
| 2 | Inspected the complete diff, `--numstat`, and local scan branches.
Confirmed one hunk, +5/−0, and the exact ARM64 flag expression. |
| 3 | Blamed both headers, inspected both historical commits, and
checked release and `HEAD` ancestry with `git merge-base --is-ancestor`.
Searched path-limited file, author, and function history and checked
`MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. The exact
patch-ID lookup failed. Author/subject matching recovered the thread,
and applying the archived resend produced the exact committed blob. Read
both revisions and maintainer replies. Direct web and some archive GET
requests failed, so I retrieved the lore thread mbox and used archive
POST searches for related and stable mail. The reference `bd8cbe66c01d`
did not resolve locally. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace PCI and CardBus callers, boot and sysfs entry
points, device-list order, bus lookup, conflict handling, and retry.
Confirmed the RISC-V ACPI path in shared PCI/ACPI code. |
| 6 | Checked `git describe`, the Makefile, header blob identity, path
history, and clean application. Built both RV64 objects against the
patched header and checked their dependencies and `pci_flags`
references. An initial explicit CardBus-object build used a
configuration with CardBus disabled. Enabling `PCCARD` and `CARDBUS` in
the temporary build configuration resolved it. |
| 7 | Read the RISC-V and PCI maintainer entries and compared the latest
20 architecture commits with the header history. |
| 8 | Ran eight focused cases across the original and patched headers,
covering a clear or set flag, firmware numbering starting at `1` or `8`,
and initially unnumbered bridges. Checked the resulting bus numbers,
range conflicts, and child links. This was a host-side scanner test. I
did not boot the patched kernel on a RISC-V guest or physical board. |
| 9 | Compared the verified scope, functional result, boot-address risk,
and local applicability with `Documentation/process/stable-kernel-
rules.rst`. |

**YES**

 arch/riscv/include/asm/pci.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/riscv/include/asm/pci.h b/arch/riscv/include/asm/pci.h
index cc2a184cfc2e1..b2f91abebd612 100644
--- a/arch/riscv/include/asm/pci.h
+++ b/arch/riscv/include/asm/pci.h
@@ -15,6 +15,11 @@
 #define PCIBIOS_MIN_IO		4
 #define PCIBIOS_MIN_MEM		16
 
+/*
+ * Set to 1 if the kernel should re-assign all PCI bus numbers
+ */
+#define pcibios_assign_all_busses() (pci_has_flag(PCI_REASSIGN_ALL_BUS))
+
 #if defined(CONFIG_PCI) && defined(CONFIG_NUMA)
 static inline int pcibus_to_node(struct pci_bus *bus)
 {
-- 
2.53.0

