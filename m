Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874227;
	b=cfBEoW5HoCLR+uvzRKivsSEsirvPrvnS9qSfpPPwpD5GTfKcNK17f909z30o/I3cinpk
	 EEas3F651oAaSLErPzzXqb2VxGjmVhnFIM/2OPnLJQ0jFAHVO/7YKMiw2jdn5+zbI6LqW
	 MEPKXOce1r4ENE488OEFPn3OBIBlohxvInZjhtKJm9gpFwZzJwYZtPnsZ9ntPm7DEjNZ1
	 OyZ/xV9WCS/WEpr5ZtUHLjO1+plKcOF7TiqSxeSFTPk0Di8ewJqMRp5p2hOVyBpt87kCg
	 kHHu5p1ASXcmfoslVVx//K4153XDFzKq2x0C4z4bpeqjURq3SgkHjp1iTg2huZrFEGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874227;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0IXsqFgwZ3SvY0pURVpT4/JeGnwGsWBLxR1dc0wasAc=;
	b=eoiQrn9WVQVNM3d9mPuJv4XyY6X9wPvouUATGjE3WoBUpn16pXpj3S+U+GMfmR1fkWZk
	 aXonUm8IxI5h/TiQpBuL3w6KAtVm41ErmGQjqHmSe76UviGr7JrhBXgnC+puFPsy+aZLz
	 v7JBAZASkOYBWQP8rXOs7QtXCXmfrONNGv6JeMq9NmLkaSqNZuZItaHwzThGuIW6XNshQ
	 E3DaKPrs4ES0ofVEsUGwWxQB70Qa4Zm5rHUXuDWjYHrb/vWBJmRue82ZIJv/XyLlfGCIb
	 t4GQ8Gk5ctMQYHbss8ggb1P8fxqd6F0ksb2xu2kz0A1DMK/CqkJV8i6/L9S/AJhYBcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHA0sqAj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D775960F90EE;
	Mon, 21 Dec 2026 17:30:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JHA0sqAj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10631F00AE7;
	Mon, 21 Dec 2026 17:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874227;
	bh=0IXsqFgwZ3SvY0pURVpT4/JeGnwGsWBLxR1dc0wasAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JHA0sqAjpj+QLu82EkTdQGQGNH5kBYMPfIaNuq8+4V8AvdM/S6oAfkb8RhYOJItGI
	 D3514MaXjYn3vtrQ41HiYgdzp5FbxRSz6aUHQGoE/x6cK5B9rei1+iXDiol6bZ7ZFI
	 G3gl5Y7JAi1UdFqJmesL3gYj3tOO7MdRFP7TTMmMkF9De1oleXtZgoNYGRETH+9YDH
	 kJM7Ls9SmFVHWDBoZZ6Ux7xOh5yXa4Q4hBzQCkQMC0xQkdJemtdYqeMtRqQ70BdpX9
	 3L0z2Q1huO0Q9rosEjay/cTlwlxOsEEMNZziO1v7JVGBDM0KK7R8QlgKs83c0/L90w
	 4Iudv+mlZfCyQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alex Williamson <alex@shazbot.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] PCI: Add device-specific reset for Qualcomm WCN6855/WCN7850 WLAN
Date: Mon, 21 Dec 2026 11:57:45 -0500
Message-ID: <20261221171316.1184659-550-sashal@kernel.org>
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

From: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>

[ Upstream commit 2973773a8c011d06addebfad5f18f1288fb0fb56 ]

Qualcomm WCN6855 (17cb:1103) and WCN7850 (17cb:1107) WLAN devices lack
working reset methods for VFIO passthrough scenarios. These devices have no
FLR capability, advertise NoSoftRst+ (blocking PM reset), and have broken
bus reset.

Standard reset methods were already disabled for these devices by commit
6a4f64c3a3ad ("PCI: Avoid SBR for Qualcomm WCN6855/WCN7850 WiFi,
SDX62/SDX65 modems") because they were not working (quirk_no_bus_reset).

Resets of this device always failed prior to this commit, so VFIO on
the host could not enforce isolation between successive passthrough
users.

If a guest driver deinitialized the device, it may have been functional
if passed through to a subsequent guest, despite the lack of isolation.
Otherwise the device may have been left in an undefined state (e.g., DMA
and interrupts active) and unusable.

Add a device-specific reset method using BAR-space hardware reset
registers that exist in these devices.

WCN6855/WCN7850 WLAN devices use SoC global reset via BAR0 (sequence from
ath11k/ath12k driver: ath11k_pci_soc_global_reset(), ath11k_pci_sw_reset(),
ath11k_mhi_set_mhictrl_reset()):

  - Write/clear reset bit at offset 0x3008
  - Wait for PCIe link recovery (up to 5 seconds)
  - Clear MHI controller SYSERR status at offset 0x38

These are true hardware reset mechanisms (not power management or firmware
error recovery), providing proper device reset for VFIO scenarios.

Testing shows stable operation over 100+ VM crash/reset cycles, compared
to previous approaches that failed after ~30 cycles. Device-specific reset
is position #1 in the reset hierarchy, so these Qualcomm devices will use
hardware reset as their primary reset method.

Signed-off-by: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Acked-by: Alex Williamson <alex@shazbot.org>
Link: https://patch.msgid.link/20261005105436.83962-3-jtornosm@redhat.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `2973773a8c01` to the checked-out Linux v7.3.6 tree.** Both
WLAN devices already have secondary bus reset disabled, and neither has
a device-specific replacement. The author documented a failed
reassignment that required a host power cycle to recover. I verified
that the WLAN fix applies with a context adjustment and compiles against
this checkout. The companion modem patch is unnecessary. [Hardware
failure report](https://lore.kernel.org/all/20260618063309.9536-1-
jtornosm@redhat.com/) · [Verified v7.3.6 backport patch](/tmp/wcn-pci-
review.54ibVip9/wlan.patch)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `PCI`. Action `Add`. The commit supplies a
  hardware reset for Qualcomm WCN6855 (`17cb:1103`) and WCN7850
  (`17cb:1107`) WLAN devices.
- **1.2 Record:** `Signed-off-by: Jose Ignacio Tornos Martinez
  <jtornosm@redhat.com>` and `Signed-off-by: Bjorn Helgaas
  <bhelgaas@google.com>`. `Reviewed-by: Manivannan Sadhasivam
  <mani@kernel.org>`. `Acked-by: Alex Williamson <alex@shazbot.org>`.
  The sole `Link:` points to the v15 WLAN submission. There are no
  `Fixes:`, `Reported-by:`, `Tested-by:`, or stable `Cc:` trailers.
  [Linked submission](https://patch.msgid.link/20261005105436.83962-3-
  jtornosm@redhat.com)
- **1.3 Record:** The author reports that the devices lack FLR,
  advertise `NoSoftRst+`, and fail secondary bus reset. A clean guest
  shutdown can leave the card reusable. After an unclean shutdown, the
  host lacks a working reset to recover it or establish fresh device
  state for the next owner. The body names `6a4f64c3a3ad`, gives no
  affected release range or stack trace, and reports over 100 successful
  VM crash/reset cycles versus failure after roughly 30 with earlier
  approaches. [WLAN submission](https://lore.kernel.org/all/202610051054
  36.83962-3-jtornosm@redhat.com/)
- **1.4 Record:** This is a hardware bug fix despite the verb “Add.” The
  concrete symptom is a card that cannot be reassigned even after driver
  rebinding. The author reported that a full host power cycle recovered
  it. [Failure report](https://lore.kernel.org/all/20260618063309.9536-
  1-jtornosm@redhat.com/)

### Phase 2 — Diff

- **2.1 Record:** `drivers/pci/quirks.c` gains 75 lines and removes
  none. Three hunks add one header, four register definitions and
  `reset_qualcomm_wlan()`, and two entries in `pci_dev_reset_methods[]`.
  No existing reset function body changes.
- **2.2 Record:** The first hunk makes `read_poll_timeout()` available.
  The second adds a callback whose probe returns success without
  touching device registers. Execution requires D0, saves `PCI_COMMAND`,
  enables memory decoding, maps BAR0, and checks the first read. It
  asserts and clears the SoC reset bit at `0x3008`, with readbacks and
  delays, then polls for a valid read with a five-second timeout. On
  recovery it issues MHI reset at `0x38`. The third hunk selects this
  callback for precisely the two WLAN IDs.
- **2.3 Record:** The defect is a missing hardware workaround in the PCI
  reset path. The callback provides the host with the reset sequence
  even when VFIO owns the card and the native wireless driver cannot
  perform it. The existing secondary-bus-reset prohibition stays
  effective.
- **2.4 Record:** Mapping failure restores `PCI_COMMAND`. Initial read
  failure and timeout both unmap BAR0, restore the command word, and
  return an error. The poll establishes that MMIO responds again. The
  final MHI write gets a readback and delay, with no separate completion
  check. The callback also assumes the fixed BAR layout for these IDs, a
  point raised and answered during review. [BAR review and author respon
  se](https://lore.kernel.org/all/20261005115958.111415-1-
  jtornosm@redhat.com/)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both local no-bus-reset entries to
  `6a4f64c3a3ad`. Ancestry places that change in v7.2-rc1 and v7.2,
  after v7.1. It records a pre-existing hardware failure. The first
  affected kernel release for the hardware limitation is unverified.
  [Local quirk entries](/home/sasha/linux-cve/drivers/pci/quirks.c:3818)
- **3.2 Record:** There is no `Fixes:` target. I inspected the body’s
  cited commit instead. It documents Qualcomm bus-reset failures on the
  same adapters where a comparison card reset successfully. It is an
  ancestor of local `HEAD`.
- **3.3 Record:** The immediate upstream parent, `39e0f013dbe2`, adds a
  separate reset for SDX62/SDX65 modems. Recent local quirk history
  includes NVMe, PLX, and MSI fixes. The local Qualcomm change is the
  earlier bus-reset prohibition.
- **3.4 Record:** Tornos Martinez authored the original Qualcomm
  prohibition, the modem and WLAN reset patches, and `9f22b92259bb`, a
  MediaTek FLR quirk. `MAINTAINERS` identifies Helgaas for PCI,
  Sadhasivam for MHI, and Williamson for VFIO. [PCI
  maintainers](/home/sasha/linux-cve/MAINTAINERS:21116) · [MHI
  maintainer](/home/sasha/linux-cve/MAINTAINERS:17644) · [VFIO
  maintainer](/home/sasha/linux-cve/MAINTAINERS:28654)
- **3.5 Record:** The WLAN callback uses no modem symbol. The modem
  commit supplies adjacent text in two upstream hunks. Relocating those
  insertions preserves every added line and produces a standalone WLAN
  object in this tree.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` located **v15 2/2**. The archive traces the
  proposal from an early D3cold approach through a device-specific
  hardware reset. V13 checked the first MMIO read and adopted bounded
  polling. V14 split WLAN and modem. V15 clarified the commit message at
  Helgaas’s request. I found no later WLAN revision or maintainer NAK in
  the retrieved discussion. An automated reviewer questioned BAR length.
  The author replied that both matched devices have a fixed BAR0 large
  enough for the registers. [V13](https://lore.kernel.org/all/2026072108
  1301.205374-1-jtornosm@redhat.com/) · [V15 cover letter](https://lore.
  kernel.org/all/20261005105436.83962-1-jtornosm@redhat.com/) · [BAR res
  ponse](https://lore.kernel.org/all/20261005115958.111415-1-
  jtornosm@redhat.com/)
- **4.2 Record:** `b4 dig -w` returned v14 recipients. I checked the v15
  headers directly. Helgaas, Williamson, and Sadhasivam were addressed.
  Jeff Johnson and the PCI, wireless, ath11k, ath12k, MHI, and kernel
  lists were copied. Williamson endorsed the reset and distinguished the
  demonstrated reuse failure from uncertainty about exactly what state
  the card retains. [VFIO maintainer’s assessment](https://lore.kernel.o
  rg/all/20261002170949.59c3d47a@shazbot.org/)
- **4.3 Record:** The author reported the same reassignment failure on
  both WLAN models, supplied a failed PCI configuration readout, and
  separately reported over 100 x86 VFIO crash/reset cycles with the fix.
  An independent affected-user count and independent hardware test are
  unverified. [Failure report](https://lore.kernel.org/all/2026061806330
  9.9536-1-jtornosm@redhat.com/) · [Test report](https://lore.kernel.org
  /all/20260722112813.33153-1-jtornosm@redhat.com/)
- **4.4 Record:** V15 patch 1/2 serves modem ID `17cb:0308` through a
  different register and callback. Patch 2/2 serves WLAN. The author
  also identified guest MSI handling as a separate passthrough issue.
  This backport fixes host reset and device reuse. [Series cover](https:
  //lore.kernel.org/all/20261005105436.83962-1-jtornosm@redhat.com/) ·
  [Separate MSI discussion](https://lore.kernel.org/all/20261029163713.1
  366077-1-jtornosm@redhat.com/)
- **4.5 Record:** The stable-archive search returned discussion of the
  earlier SBR prohibition. I found no WLAN-reset-specific nomination,
  objection, or reason to withhold it in the results or v14/v15 threads
  inspected. [Stable-list discussion of the SBR quirk](https://lore.kern
  el.org/stable/20260917151546.666873639@linuxfoundation.org/)

### Phase 5 — Code semantics

- **5.1 Record:** `reset_qualcomm_wlan()` is the sole new function.
  `pci_dev_reset_methods[]` supplies its two references.
- **5.2 Record:** During PCI enumeration, `pci_init_capabilities()`
  calls `pci_init_reset_methods()` to probe supported methods. For an
  actual reset, `__pci_reset_function_locked()` calls the selected
  method with the device lock held in sleepable context.
  `pci_dev_specific_reset()` matches the IDs and dispatches through
  `__pci_dev_specific_reset()`. Device-specific reset is first in the
  default order. [Enumeration](/home/sasha/linux-
  cve/drivers/pci/probe.c:2684) · [Method order and
  execution](/home/sasha/linux-cve/drivers/pci/pci.c:5190) · [ID
  dispatch](/home/sasha/linux-cve/drivers/pci/quirks.c:4286)
- **5.3 Record:** The callback uses PCI config-word access,
  `pci_iomap()` and `pci_iounmap()`, MMIO reads and writes, `msleep()`,
  and `read_poll_timeout()`. The existing dispatch wrapper handles IOMMU
  reset preparation and completion. [Dispatch
  wrapper](/home/sasha/linux-cve/drivers/pci/quirks.c:4286) · [Polling
  semantics](/home/sasha/linux-cve/include/linux/iopoll.h:139)
- **5.4 Record:** VFIO open calls `vfio_pci_core_enable()`, which tries
  a function reset and records `reset_works`. A missing method can leave
  the device open with that flag clear. The existing reset ioctl checks
  the flag, and close attempts a function reset when supported and locks
  are available. The PCI sysfs `reset` attribute also reaches this path.
  [VFIO open](/home/sasha/linux-
  cve/drivers/vfio/pci/vfio_pci_core.c:598) · [Close](/home/sasha/linux-
  cve/drivers/vfio/pci/vfio_pci_core.c:778) · [Reset
  ioctl](/home/sasha/linux-cve/drivers/vfio/pci/vfio_pci_core.c:1301) ·
  [Sysfs](/home/sasha/linux-cve/drivers/pci/pci-sysfs.c:1556)
- **5.5 Record:** Local ath11k and ath12k both toggle the same SoC reset
  bit, flush posted writes, and follow SoC reset with MHI reset. Their
  independently present reset paths corroborate the register choices and
  sequencing. [ath11k reset sequence](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath11k/pci.c:380) · [ath12k reset
  sequence](/home/sasha/linux-
  cve/drivers/net/wireless/ath/ath12k/pci.c:302)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. Both WLAN IDs carry
  `quirk_no_bus_reset`, and the local device-specific table has no
  Qualcomm WLAN entry. Local FLR and PM code reject the capability
  conditions reported for these cards. [Local table](/home/sasha/linux-
  cve/drivers/pci/quirks.c:4268) · [FLR check](/home/sasha/linux-
  cve/drivers/pci/pci.c:4484) · [PM check](/home/sasha/linux-
  cve/drivers/pci/pci.c:4569)
- **6.2 Record:** **Minor context adjustment, verified.** The upstream
  patch fails `git apply --check`, and a file-level three-way merge
  reports two conflicts. I placed the WLAN callback immediately before
  the local reset table and the two ID entries before its sentinel. All
  75 added lines match upstream in order. The adjusted patch passes `git
  apply --check`, and the resulting `quirks.o` compiles with the
  checkout’s x86-64 configuration. `nm` confirms it contains
  `reset_qualcomm_wlan`. [Verified backport patch](/tmp/wcn-pci-
  review.54ibVip9/wlan.patch)
- **6.3 Record:** The local table, scoped history, and ancestry checks
  show the SBR prohibition and no equivalent PCI WLAN reset. The native
  wireless-driver implementations do not register a PCI reset method for
  VFIO. [Local reset table and lookup](/home/sasha/linux-
  cve/drivers/pci/quirks.c:4268)

### Phase 7 — Subsystem context

- **7.1 Record:** **CORE** PCI reset infrastructure, with hardware-
  specific reach limited by two exact vendor/device matches.
  `CONFIG_PCI_QUIRKS` controls compilation of `quirks.o`. [PCI build
  rule](/home/sasha/linux-cve/drivers/pci/Makefile:22)
- **7.2 Record:** The last 20 local `drivers/pci/` changes include
  controller, power-control, P2PDMA, sysfs, and reset-quirk fixes. The
  subsystem is active. Inspection of the local reset dispatcher and the
  object build establish compatibility here.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of these two WLAN
  devices on hosts that need PCI function reset, particularly VFIO
  passthrough hosts. The quirk is independent of whether ath11k or
  ath12k is bound on the host.
- **8.2 Record:** The documented trigger is reuse following unclean
  guest termination. Ordinary clean shutdown can mask the problem.
  VFIO’s reset path is reachable by an unprivileged process granted
  access to the relevant VFIO group. The field frequency is unverified.
  [VFIO access model](/home/sasha/linux-cve/Documentation/driver-
  api/vfio.rst:157) · [Observed trigger](https://lore.kernel.org/all/202
  60618063309.9536-1-jtornosm@redhat.com/)
- **8.3 Record:** **HIGH** severity for affected deployments. Losing a
  passed-through card until a host power cycle is a demonstrated
  availability failure. The host also lacks reset-based assurance of
  fresh device state between owners. No cross-guest disclosure, host
  corruption, or host crash was demonstrated in the evidence reviewed.
  [Failure report](https://lore.kernel.org/all/20260618063309.9536-1-
  jtornosm@redhat.com/) · [VFIO review](https://lore.kernel.org/all/2026
  1002170949.59c3d47a@shazbot.org/)
- **8.4 Record:** **High benefit, low regression risk.** The benefit is
  repeatable recovery of affected hardware. The costs are reset latency,
  a recovery timeout of up to five seconds, and reliance on the device-
  specific register layout. Exact ID matching, a bounded wait, existing
  driver precedent, and reported hardware cycling support the backport.

### Phase 9 — Synthesis

- **9.1 Record:** The case for inclusion rests on a documented recovery
  failure, affected code in this tree, hardware testing, maintainer
  review, and a compiled standalone backport. The reservations are the
  fixed BAR assumption, limited independent hardware evidence, and two
  textual conflicts. The conflicts are resolved in the verified
  backport. The exact state retained between guests remains unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Native drivers corroborate the
  sequence, the author reports over 100 cycles, and the adapted object
  compiles. |
  | Real user-affecting bug | PASS | Failed WLAN reuse required a host
  power cycle in the reported case. |
  | Important issue | PASS | High availability impact and loss of reset-
  based isolation assurance. |
  | Small and contained | PASS | One file, 75 additions, 93 source lines
  including standard diff context, two IDs. |
  | No new feature or public API | PASS | Uses the existing PCI reset
  method, VFIO ioctl, and sysfs interface. |
  | Applies to this local tree | PASS | Context-adjusted patch checked
  and compiled with all upstream additions preserved. |

- **9.3 Record:** The applicable stable exception is a **device-specific
  hardware workaround**.
- **9.4 Record:** The WLAN-only backport addresses the verified reset
  failure in v7.3.6. Its technical merit is independent of the modem
  patch.

### Verification

| Phase | Verification performed and result |
|---|---|
| 1 | Matched the exact non-merge subject, read `git show` for
`2973773a8c01`, and checked its body, trailers, and link against the
submission. |
| 2 | Inspected all three diff hunks, counted additions and context, and
traced success, mapping failure, initial-read failure, and timeout
through cleanup. |
| 3 | Ran bounded blame, file and author histories, inspected
`6a4f64c3a3ad` and the candidate’s parent, tested tag and `HEAD`
ancestry, and checked maintainer roles. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes.
Exact patch-ID lookup errored, while author/subject lookup found the
submission. Some browser and narrow archive queries failed. Direct lore
mboxes supplied the review, test reports, revision history, and v15
headers. A broader stable-list query succeeded. Compared v15 with the
commit and found only wrapping and comment formatting differences in the
additions. |
| 5 | Semcode was unavailable. Traced PCI enumeration, method selection,
VFIO open/close/ioctl, and sysfs in local source. Checked the polling
helper, BAR mapping implementation, and both wireless drivers. |
| 6 | Checked `HEAD`, Makefile version, quirk table, scoped history, and
ancestry. Tested direct and three-way application. Verified identical
added lines, checked the adjusted patch, compiled the object, inspected
its symbols, and confirmed the tracked source stayed unchanged. |
| 7 | Checked PCI Kconfig, Makefile, maintainer entries, and the latest
20 path-limited subsystem commits. |
| 8 | Cross-checked the reported failure and test scope against the VFIO
access model and the maintainer’s assessment. **Unverified locally:**
hardware behavior, field incidence, and retained cross-guest state. The
local build configuration has PCI quirks enabled and VFIO disabled, so
the local result is a compile check. |
| 9 | Compared the verified scope, impact, upstream status, and tested
backport against the checkout’s stable rules. The demonstrated recovery
failure is sufficient for inclusion. |

**YES**

 drivers/pci/quirks.c | 75 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 740ae8f6ca3bb..e4debf9b436eb 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -22,6 +22,7 @@
 #include <linux/isa-dma.h> /* isa_dma_bridge_buggy */
 #include <linux/init.h>
 #include <linux/iommu.h>
+#include <linux/iopoll.h>
 #include <linux/delay.h>
 #include <linux/acpi.h>
 #include <linux/dmi.h>
@@ -4265,6 +4266,78 @@ static int reset_hinic_vf_dev(struct pci_dev *pdev, bool probe)
 	return 0;
 }
 
+#define QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET	0x3008
+#define QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET_V	BIT(0)
+#define QUALCOMM_WLAN_MHICTRL			0x38
+#define QUALCOMM_WLAN_MHICTRL_RESET_MASK	0x2
+
+/*
+ * Qualcomm WLAN device-specific reset using SoC global reset via BAR0
+ * registers.
+ */
+static int reset_qualcomm_wlan(struct pci_dev *pdev, bool probe)
+{
+	void __iomem *bar;
+	u32 val;
+	u16 cmd;
+	int ret;
+
+	if (probe)
+		return 0;
+
+	if (pdev->current_state != PCI_D0)
+		return -EINVAL;
+
+	pci_read_config_word(pdev, PCI_COMMAND, &cmd);
+	pci_write_config_word(pdev, PCI_COMMAND, cmd | PCI_COMMAND_MEMORY);
+
+	bar = pci_iomap(pdev, 0, 0);
+	if (!bar) {
+		pci_write_config_word(pdev, PCI_COMMAND, cmd);
+		return -ENODEV;
+	}
+
+	val = ioread32(bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+	if (PCI_POSSIBLE_ERROR(val)) {
+		ret = -ENODEV;
+		goto out_restore;
+	}
+	val |= QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET_V;
+	iowrite32(val, bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+	ioread32(bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+
+	msleep(10);
+
+	val &= ~QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET_V;
+	iowrite32(val, bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+	ioread32(bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+
+	msleep(10);
+
+	ret = read_poll_timeout(ioread32, val, !PCI_POSSIBLE_ERROR(val),
+				20 * USEC_PER_MSEC, 5 * USEC_PER_SEC, false,
+				bar + QUALCOMM_WLAN_PCIE_SOC_GLOBAL_RESET);
+	if (ret) {
+		pci_err(pdev, "PCIe link failed to recover after reset\n");
+		goto out_restore;
+	}
+
+	/*
+	 * After SOC_GLOBAL_RESET, MHISTATUS may still have SYSERR bit set
+	 * and thus need to set MHICTRL_RESET to clear SYSERR.
+	 */
+	iowrite32(QUALCOMM_WLAN_MHICTRL_RESET_MASK, bar + QUALCOMM_WLAN_MHICTRL);
+	ioread32(bar + QUALCOMM_WLAN_MHICTRL);
+
+	msleep(10);
+
+out_restore:
+	pci_iounmap(pdev, bar);
+	pci_write_config_word(pdev, PCI_COMMAND, cmd);
+
+	return ret;
+}
+
 #define MHI_SOC_RESET_REQ_OFFSET		0xb0
 #define MHI_SOC_RESET_REQ			BIT(0)
 
@@ -4320,6 +4393,8 @@ static const struct pci_dev_reset_methods pci_dev_reset_methods[] = {
 	{ PCI_VENDOR_ID_HUAWEI, PCI_DEVICE_ID_HINIC_VF,
 		reset_hinic_vf_dev },
 	{ PCI_VENDOR_ID_QCOM, 0x0308, reset_qualcomm_modem }, /* SDX62/SDX65 modems */
+	{ PCI_VENDOR_ID_QCOM, 0x1103, reset_qualcomm_wlan },  /* WCN6855 WLAN */
+	{ PCI_VENDOR_ID_QCOM, 0x1107, reset_qualcomm_wlan },  /* WCN7850 WLAN */
 	{ 0 }
 };
 
-- 
2.53.0

