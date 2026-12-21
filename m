Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873592;
	b=g6k0vhOBHxlYAVIEMAyVtTQiSzBL8DM45LO7Oi4lmfTnrRgw/hLdruGosSU0b2q06T2s
	 vTIFJ3YKzh+fZ36ro4/NEK0NgCPLEOGqeM/69vZXMAN6IHPA+K4xilPi5Uvc1YsihHCrz
	 plcVJOvhio54xvYvBL7rqDIdiZr+o4WaTTsdmz32LTp86dT/2M0inAQv+oJSpDsE/CVG3
	 d6THphAgdSu//GxkcBsqDN+aiTNsWX3bHVdwETc2ccPQMG3Pwg84tDm5jKCAvEBtcrIo+
	 WCwKY1pgc9IjIGp6VRA9tD3vMy+bI/nMFkSkLb26QHSqNviABEclocTsEYUo0ni+Fhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yRTUCyUDen8dk8WYu71XR3vmIBeEl66yjjIRIdGFy4Y=;
	b=ivM1L4g91D7K9TpkYbLYfxceHFvlTQrYLGkUHM2DBmgp6k64ZPPyYmZD2HIKhwMeC8aH
	 o4a9VZc3G/vMFv+cQjO3SaVMaqRoG2q8t+npGpaxJbFazViQq6VxvFII9ONFAq6eoZk7m
	 k2D3wSjwlJ6c4qxKvcWYjQuEAQvrihtF/ujj+Z03AIByG0RlLoy4YxCWTly2OOTLOWeyY
	 UInigqc7Agw7mCNgBfnkVy/zreA81jk3GgfldhEZydVjZWw86gXc3upeCOXmpNCVpMhM7
	 Y2G0RIcUShnAa1ebloFoSGoOJgi2kfIqkk2V4G3jbm9bEhKgyzWwD5TlyXo1aLEbAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+ICSJ3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A225606DA66;
	Mon, 21 Dec 2026 17:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+ICSJ3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA8351F000D9;
	Mon, 21 Dec 2026 17:19:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873591;
	bh=yRTUCyUDen8dk8WYu71XR3vmIBeEl66yjjIRIdGFy4Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T+ICSJ3lEXL4l/fOtn9uKD3ayu5H6N34NJmsUccnvVTDu2V8c31BcVcyi4bO8zplb
	 rJrmfnQanPJ/ZXChkmMG5YDVJU1Chg11pHAdxk0DFLP1tS/FsjP2XoLoNmgmqvSLAL
	 1Ga+p9d5E35aF+03YjZC3FGdXszjIFtuwwSpMsrIxrtKish/Lp1L1DIRvHhCQalfG7
	 kx5koBUeB/V4FKMKhpouk1ceHEO+ihmcZjkVhkCX7kShX9cxPG750GnUlu/ha4DXCd
	 G6kfzqKDuRSyg3/yg2VIK0eMGOe3fpaPGnORUgauINzVpRk7H+7n1OXLVEGebA0WUi
	 JYwtzdT6veXag==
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
Subject: [PATCH AUTOSEL 7.3-6.1] PCI: Add device-specific reset for Qualcomm SDX62/SDX65 modems
Date: Mon, 21 Dec 2026 11:52:07 -0500
Message-ID: <20261221171316.1184659-212-sashal@kernel.org>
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

[ Upstream commit 39e0f013dbe2a3267fda037cd84f8ae344282803 ]

Qualcomm SDX62/SDX65 5G modems (17cb:0308) lack working reset methods for
VFIO passthrough scenarios. These devices have no FLR capability, advertise
NoSoftRst+ (blocking PM reset), and have broken bus reset.

Standard reset methods were already disabled for these devices by commit
6a4f64c3a3ad ("PCI: Avoid SBR for Qualcomm WCN6855/WCN7850 WiFi,
SDX62/SDX65 modems") because they were not working (quirk_no_bus_reset).

VFIO attempts to reset devices on every reassignment. Without a proper
reset capability, these devices never successfully initialize even on first
VM assignment.

Add a device-specific reset method using BAR-space hardware reset registers
that exist in these devices.

SDX62/SDX65 modem devices use MHI SoC reset via BAR0 (sequence from MHI
driver: mhi_soc_reset(), mhi_pci_reset_prepare()):

  - Write reset request to offset 0xb0
  - Wait 2 seconds for reset completion

These are true hardware reset mechanisms (not power management or firmware
error recovery), providing proper device reset for VFIO scenarios, allowing
to enforce isolation between successive passthrough users.

Testing shows stable operation over 109 VM crash/reset cycles. Device-
specific reset is position #1 in the reset hierarchy, so these Qualcomm
devices will use hardware reset as their primary reset method.

Signed-off-by: Jose Ignacio Tornos Martinez <jtornosm@redhat.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Acked-by: Alex Williamson <alex@shazbot.org>
Link: https://patch.msgid.link/20261005105436.83962-2-jtornosm@redhat.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `39e0f013dbe2` to the checked-out **v7.3.6** tree. This tree
disables the broken secondary bus reset for Qualcomm `17cb:0308` and has
no device-specific replacement. The author reports that the modem fails
to initialize even on first VM assignment and that the hardware reset
worked across **109 VM crash/reset cycles**. Both patch hunks apply
without edits, and I compiled the patched PCI quirks object against this
checkout. [Modem patch and test report](https://lore.kernel.org/all/2026
1005105436.83962-2-jtornosm@redhat.com/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `PCI`, action `Add`. The claimed intent is
  to restore working reset for SDX62/SDX65 modems used with VFIO
  passthrough.
- **1.2 Record:** `Signed-off-by: Jose Ignacio Tornos Martinez
  <jtornosm@redhat.com>`, `Signed-off-by: Bjorn Helgaas
  <bhelgaas@google.com>`, `Reviewed-by: Manivannan Sadhasivam
  <mani@kernel.org>`, `Acked-by: Alex Williamson <alex@shazbot.org>`,
  and the `Link` below. There are no `Fixes`, `Reported-by`, `Tested-
  by`, or stable `Cc` trailers. The test result appears in the body.
  [Commit’s Link trailer](https://patch.msgid.link/20261005105436.83962-
  2-jtornosm@redhat.com)
- **1.3 Record:** The author identifies three hardware constraints. The
  modem lacks PCIe Function Level Reset (FLR), advertises `NoSoftRst+`,
  and fails secondary bus reset (SBR). The reported symptom is failed
  **guest modem initialization**. The message names the earlier SBR
  quirk, gives no first affected kernel version, and reports no host
  crash or stack trace.
- **1.4 Record:** Despite the verb “Add,” this fixes an observed failure
  on supported hardware. The host gains a way to reset the modem without
  a bound MHI driver. [Author’s explanation of the first-assignment fail
  ure](https://lore.kernel.org/all/20260917065918.13357-1-
  jtornosm@redhat.com/)

### Phase 2 — Diff

- **2.1 Record:** `drivers/pci/quirks.c` is the sole file, with **40
  insertions and zero deletions**. The first hunk adds two constants and
  `reset_qualcomm_modem()`. The second adds one reset-table entry.
  `reset_hinic_vf_dev()` appears only as surrounding context.
- **2.2 Record:** In the first hunk, a capability probe returns success
  without touching the modem. An actual reset requires D0, saves
  `PCI_COMMAND`, enables memory decoding, and maps BAR0. Mapping failure
  restores the command word and returns `-ENODEV`. Success writes bit 0
  at offset `0xb0`, reads the register to flush the posted write, waits
  two seconds, unmaps BAR0, and restores the command word. The second
  hunk routes only `17cb:0308` to this callback.
- **2.3 Record:** This is a hardware reset quirk. It makes the modem’s
  existing MHI SoC reset available through the PCI reset framework. The
  local MHI code corroborates the register, bit, readback, and delay.
  [MHI register definitions](/home/sasha/linux-
  cve/drivers/bus/mhi/host/internal.h:15) · [MHI reset
  implementation](/home/sasha/linux-cve/drivers/bus/mhi/host/main.c:171)
  · [MHI reset preparation](/home/sasha/linux-
  cve/drivers/bus/mhi/host/pci_generic.c:1518)
- **2.4 Record:** The change is contained and balances the mapping and
  command-register changes. Its main limitation is that the readback
  flushes the write and the delay allows completion, but the callback
  does not independently verify completion. An actual reset adds a two-
  second wait for the matching device.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the local `0x0308` SBR prohibition to
  `6a4f64c3a3ad`, first present in v7.2-rc1. That commit documented an
  existing hardware failure. The modem’s MHI ID goes back to
  `49d38ebb6faa`, first present in v5.13-rc1. Neither date establishes
  the first failed VFIO assignment. [Local SBR quirk](/home/sasha/linux-
  cve/drivers/pci/quirks.c:3820)
- **3.2 Record:** There is no `Fixes` target. I followed the body’s
  reference instead. `6a4f64c3a3ad` is an ancestor of local `HEAD`; its
  entire modem change was to disable SBR. The intervening local file
  history contains no replacement modem reset.
- **3.3 Record:** The companion commit `2973773a8c01` adds a separate
  WLAN reset and has the modem commit as its parent. Recent local quirks
  changes concern other devices, including an NVMe MMIO fix. The modem
  patch stands alone.
- **3.4 Record:** Jose Ignacio Tornos Martinez also authored the
  Qualcomm SBR quirk and the MediaTek MT7925 FLR quirk. Local
  `MAINTAINERS` identifies Bjorn Helgaas as PCI maintainer, Manivannan
  Sadhasivam as MHI maintainer, and Alex Williamson as VFIO maintainer.
  [PCI](/home/sasha/linux-cve/MAINTAINERS:21116) ·
  [MHI](/home/sasha/linux-cve/MAINTAINERS:17644) ·
  [VFIO](/home/sasha/linux-cve/MAINTAINERS:28654)
- **3.5 Record:** The reset table, callback signature, IOMMU
  prepare/done wrapper, and MMIO helpers exist locally. The candidate
  calls no MHI driver symbol and needs neither the WLAN patch nor the
  general D3cold infrastructure proposed in earlier revisions. [Local
  reset dispatcher](/home/sasha/linux-cve/drivers/pci/quirks.c:4286)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched v15 patch 1/2 by patch ID. `b4 dig
  -a` found v5–v9, v11–v13, and v15. Direct archive research located the
  earlier proposals, v10, and v14. V14 split modem and WLAN support. V15
  clarified the earlier SBR quirk and isolation rationale. The v14 and
  v15 modem diffs have identical patch IDs. V15 was the latest revision
  found. No final NAK appeared in the reviewed thread. [V14 cover](https
  ://lore.kernel.org/all/20260917071651.14174-1-jtornosm@redhat.com/) ·
  [V15 cover](https://lore.kernel.org/all/20261005105436.83962-1-
  jtornosm@redhat.com/)
- **4.2 Record:** `b4 dig -w` confirmed the PCI, MHI, and VFIO
  maintainers were included, alongside the PCI, MHI, wireless, ath11k,
  ath12k, and kernel lists. Williamson acknowledged the patch and
  distinguished the demonstrated repeatability from the hardware
  assurance needed for isolation. An automated reviewer questioned
  whether restoring `PCI_COMMAND` could enable decoding with cleared
  BARs. The author explained that this internal reset preserves PCI
  configuration, and the MHI maintainer confirmed that the PCIe link
  remains available during SoC reset. [VFIO review](https://lore.kernel.
  org/all/20261002170949.59c3d47a@shazbot.org/) · [Author’s BAR response
  ](https://lore.kernel.org/all/20261005120059.111630-1-
  jtornosm@redhat.com/) · [MHI maintainer’s explanation](https://lore.ke
  rnel.org/all/d35ftvppjovbyb3va5ok3yy2l5ng2jliqidqa4szp7hrgalrf4@rbhj2e
  hrff3l/)
- **4.3 Record:** The linked submission and earlier author reply
  document the first-assignment failure. The author reports 109
  successful cycles with the fix. I found no independent reporter,
  affected-user count, or separate modem-specific test log. [Failure rep
  ort](https://lore.kernel.org/all/20260917065918.13357-1-
  jtornosm@redhat.com/) · [Test report](https://lore.kernel.org/all/2026
  1005105436.83962-2-jtornosm@redhat.com/)
- **4.4 Record:** Patch 2/2 covers WLAN IDs `17cb:1103` and `17cb:1107`
  with a different register sequence. It supplies no prerequisite for
  the modem. [Companion patch](https://lore.kernel.org/all/2026100510543
  6.83962-3-jtornosm@redhat.com/)
- **4.5 Record:** The stable archive returned discussion of the earlier
  SBR quirk. Searches for the modem-reset subject and for `17cb:0308`
  with VFIO found no separate stable nomination or objection for this
  candidate. [Earlier SBR quirk on the stable list](https://lore.kernel.
  org/stable/20260930152438.805769021@linuxfoundation.org/)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `reset_qualcomm_modem()` is the only new function. The
  other change registers it in `pci_dev_reset_methods[]`.
- **5.2 Record:** During enumeration, `pci_init_reset_methods()` probes
  the available methods. `device_specific` is first in the default
  order. Actual function resets use `__pci_reset_function_locked()`,
  which asserts the device lock and permits sleeping.
  `pci_dev_specific_reset()` matches the vendor/device pair, then its
  wrapper invokes the callback. [Reset ordering and
  execution](/home/sasha/linux-cve/drivers/pci/pci.c:5190) ·
  [Enumeration](/home/sasha/linux-cve/drivers/pci/probe.c:2684)
- **5.3 Record:** The callback uses PCI config reads/writes,
  `pci_iomap()`, `iowrite32()`, `ioread32()`, `msleep()`, and
  `pci_iounmap()`. Only the actual reset performs MMIO or sleeps. The
  existing PCI wrapper handles IOMMU preparation and completion.
- **5.4 Record:** VFIO device open reaches `vfio_pci_core_enable()` and
  `pci_try_reset_function()`. An unsupported reset leaves `reset_works`
  false and open can continue, explaining why guest initialization is
  the relevant symptom. `VFIO_DEVICE_RESET` checks `reset_works`; close
  also attempts function reset when supported and locking succeeds. PCI
  sysfs `reset` is another caller. [VFIO open](/home/sasha/linux-
  cve/drivers/vfio/pci/vfio_pci_core.c:598) · [VFIO reset
  ioctl](/home/sasha/linux-cve/drivers/vfio/pci/vfio_pci_core.c:1301) ·
  [VFIO close](/home/sasha/linux-
  cve/drivers/vfio/pci/vfio_pci_core.c:778) · [PCI
  sysfs](/home/sasha/linux-cve/drivers/pci/pci-sysfs.c:1556)
- **5.5 Record:** The native MHI reset is the closest analogue. The NVMe
  quirk also temporarily enables memory decoding, and the HiNIC quirk
  maps BAR0. One consequence outside VFIO is visible in the call chain:
  with the native MHI driver bound, a PCI reset that invokes its
  `reset_prepare` callback can run the MHI reset and delay there, then
  again in the new quirk. That is additional reset latency on this
  device. [PCI reset preparation](/home/sasha/linux-
  cve/drivers/pci/pci.c:5134) · [MHI callback
  registration](/home/sasha/linux-
  cve/drivers/bus/mhi/host/pci_generic.c:1623)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6** at
  `1a0388846138`. The Makefile agrees. This checkout contains the modem
  ID and SBR prohibition, and its device-specific reset table has no
  Qualcomm modem entry. Its PCI code rejects FLR without the capability
  and rejects PM reset when `PCI_PM_CTRL_NO_SOFT_RESET` is set. [Local
  reset table](/home/sasha/linux-cve/drivers/pci/quirks.c:4268) · [FLR
  check](/home/sasha/linux-cve/drivers/pci/pci.c:4484) · [PM
  check](/home/sasha/linux-cve/drivers/pci/pci.c:4569)
- **6.2 Record:** `git apply --check --verbose` accepted both hunks with
  a 35-line offset and no edits. I applied the diff to a temporary copy
  of the exact `HEAD` file and compiled it against the checkout’s
  configured x86-64 headers. `nm` confirmed `reset_qualcomm_modem` in
  the object.
- **6.3 Record:** The local table, matching-ID search, and path-limited
  history show no equivalent PCI reset. The native MHI helper requires
  an MHI controller and does not register a PCI reset method for VFIO.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** for affected users. The code lives in
  PCI core quirks, but the callback matches one vendor/device pair.
  `CONFIG_PCI_QUIRKS` builds it and defaults on. [PCI
  Kconfig](/home/sasha/linux-cve/drivers/pci/Kconfig:62) · [PCI
  Makefile](/home/sasha/linux-cve/drivers/pci/Makefile:22)
- **7.2 Record:** PCI is actively maintained. The latest 20 local PCI
  commits include controller, endpoint, sysfs, power-control, and
  device-quirk fixes. The device-specific dispatch table itself dates to
  2009.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated impact is on VFIO passthrough users
  of SDX62/SDX65 modems with ID `17cb:0308`. Other callers of PCI
  function reset on that same ID also gain the method.
- **8.2 Record:** First assignment is sufficient in the author’s tests.
  A VM crash and a timing race are unnecessary. An unprivileged process
  can reach the VFIO path when granted access to the relevant group or
  device. [VFIO access model](/home/sasha/linux-
  cve/Documentation/driver-api/vfio.rst:159)
- **8.3 Record:** **HIGH** for affected users: the guest cannot
  initialize its assigned modem. A working host-initiated reset also
  matters for reuse between guests. Cross-guest disclosure, host
  corruption, and host panic were not demonstrated and do not drive the
  verdict.
- **8.4 Record:** **High benefit, low regression risk.** The fix
  restores an otherwise unusable passthrough configuration with a
  narrowly matched, hardware-tested sequence. The concrete costs are
  reset latency and reliance on a fixed delay. The 109-cycle report
  supports repeatability; it does not independently establish complete
  erasure of device state.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the first-assignment
  failure, the local reset gap, the matching native MHI sequence, the
  hardware test report, maintainer review, clean application, and
  successful object compilation. The main reservations are the fixed
  delay and possible duplicate reset with native MHI bound. Independent
  hardware testing, affected-user count, and complete isolation remain
  unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local rules explicitly recognize hardware quirks. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matches the existing MHI
sequence. Author reports 109 cycles. Patched object compiles locally. |
| Fixes a real user-visible bug | PASS | The modem fails to initialize
on first VM assignment. |
| Important issue | PASS | Complete loss of modem functionality in the
affected passthrough configuration. |
| Small and contained | PASS | One file, 40 added lines, one device ID.
Standard diff is 58 lines including headers and context. |
| No new feature or API | PASS | Supplies a hardware quirk through the
existing PCI reset interface. |
| Applies to this tree | PASS | Both hunks apply without edits to
v7.3.6. |

- **9.3 Record:** The applicable exception is a **device-specific
  hardware workaround**.
- **9.4 Record:** The demonstrated functional failure and tested,
  standalone fix justify backporting to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Used `git describe HEAD`, `git rev-parse`, and the Makefile to
establish the target. Located the non-merge candidate by exact subject
and file path, then checked its body, author, and every trailer against
the supplied message. |
| 2 | Inspected the full patch, zero-context hunks, and `--numstat`.
Verified both error exits, register restoration, MMIO sequence, table
match, and line count. |
| 3 | Blamed the SBR entry and reset table. Traced the MHI ID through
its table reorder and file move to its original addition. Used `git
show`, release-tag ancestry tests, path-limited file and author
histories, and the WLAN commit’s parent to verify provenance and
dependencies. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The web fetcher could not
open the thread and HTML archive searches returned HTTP 403. Direct lore
mboxes and public-inbox searches succeeded. `b4 -m` matched v14; direct
comparison confirmed v14 and v15 share patch ID `645719810def`. Read the
author, reviewer, and maintainer replies. Exact stable-list searches
returned no match; the broader search found the SBR quirk. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
reads to trace enumeration, VFIO open/ioctl/close, sysfs reset, PCI
dispatch, the native MHI callbacks, and analogous quirks. |
| 6 | Checked local file history, candidate ancestry, the unmodified
target file, both apply-check offsets, and compilation of the temporary
patched source. Verified the callback symbol with `nm` and confirmed the
checkout’s `quirks.c` still matches `HEAD`. |
| 7 | Checked `MAINTAINERS`, PCI Kconfig and Makefile, reset-table
blame, and the latest 20 path-limited PCI commits. |
| 8 | Checked the VFIO permission documentation and actual reset/error
paths against the author’s hardware report. The local host exposed no
matching modem, and the local build configuration has VFIO disabled.
Runtime behavior and isolation were therefore not independently tested
here. |
| 9 | Read the checkout’s stable rules, counted the diff with context,
and verified the candidate is in mainline history. The recommendation
rests on the functional failure and local applicability. |

**YES**

 drivers/pci/quirks.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 3affed5caa370..740ae8f6ca3bb 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -4265,6 +4265,45 @@ static int reset_hinic_vf_dev(struct pci_dev *pdev, bool probe)
 	return 0;
 }
 
+#define MHI_SOC_RESET_REQ_OFFSET		0xb0
+#define MHI_SOC_RESET_REQ			BIT(0)
+
+/*
+ * Qualcomm modem device-specific reset using MHI SoC reset via BAR0
+ * register.
+ */
+static int reset_qualcomm_modem(struct pci_dev *pdev, bool probe)
+{
+	void __iomem *bar;
+	u16 cmd;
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
+	iowrite32(MHI_SOC_RESET_REQ, bar + MHI_SOC_RESET_REQ_OFFSET);
+	ioread32(bar + MHI_SOC_RESET_REQ_OFFSET);
+
+	/* Be sure device reset has been executed */
+	msleep(2000);
+
+	pci_iounmap(pdev, bar);
+	pci_write_config_word(pdev, PCI_COMMAND, cmd);
+
+	return 0;
+}
+
 static const struct pci_dev_reset_methods pci_dev_reset_methods[] = {
 	{ PCI_VENDOR_ID_INTEL, PCI_DEVICE_ID_INTEL_82599_SFP_VF,
 		 reset_intel_82599_sfp_virtfn },
@@ -4280,6 +4319,7 @@ static const struct pci_dev_reset_methods pci_dev_reset_methods[] = {
 		reset_chelsio_generic_dev },
 	{ PCI_VENDOR_ID_HUAWEI, PCI_DEVICE_ID_HINIC_VF,
 		reset_hinic_vf_dev },
+	{ PCI_VENDOR_ID_QCOM, 0x0308, reset_qualcomm_modem }, /* SDX62/SDX65 modems */
 	{ 0 }
 };
 
-- 
2.53.0

