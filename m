Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875423;
	b=b7ZK1sDnZ+y7l2A7kBAsjklOGpN/3Su8gejITf9kd1vAHb61rRrRQO/3af/RA40poj+B
	 jgJE61fAhIhc2O6KQdyyg/FvPi0iL4SLtCABTKRdphRS0FC+T3RmEIBrrCkxFnRLlhRuF
	 u81y8zplWjmCdmzQt/kgdcjc3m7yTDL1BevRKAwlr4yBLlEvAfiOzzqWxX5w7je9D7wwp
	 oukAUnrTQnpsHFauJm6ETtK2pGyOZ2VtACF7zWeKSCUhK5NEuJM9O7AgI1g5uA3de20Nc
	 7qO8pI0StCduyrWvdWn5JtdeX1yz/cgf2zBjvmXm7aGW5lv3EJdHpbSGUahlrSadReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3opSYVCPWdDJJ9mr04Dr2mORc4sDlRunSgYtAdPDad0=;
	b=Vfno5tB8K0TrPeoMb+5xpsNuVxOuhuZm38qpUHAdIi31ZPRmcI8m0pmrAzhV+DfjJtXw
	 FzXMz77wZl5fgXqRC7Q1fyEXVTJLSkD0vJKM1oC3oUAYkp+KtYokQ6+LSQ13MQOSZQG9G
	 aWdWnPTnOpyI7lGzSrFj/yDklJBjMXPlrFm4GkTMlLY67LVLcAw2G2fiJqKxJzDu/8zdg
	 9t18yxiBCPPjJ5dcQSTdPI/ai+R8+2fB+3LHrPtqhX6sg95fnkXrEPhwKpqxkH+eKR2En
	 /NkFBjgYGwA8rI44vKMjKIclGA5J5JEihTcunYO/ULiJ4OBuCCUfdAE+jVY2aRyKuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmyGupoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE49D606BA72;
	Mon, 21 Dec 2026 17:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmyGupoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 545A51F000D9;
	Mon, 21 Dec 2026 17:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875423;
	bh=3opSYVCPWdDJJ9mr04Dr2mORc4sDlRunSgYtAdPDad0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HmyGupoahfgn5EO1E75je/mqRkdYjM6BdyZljXXvBa2VXy6g+XhVHOdVbJVio+Q0/
	 z7b27iIxWjGs8hXH7Dqxp8rFoJxEipAcCPwbVmAkCrrz06v/LJnaHIZw5hCo+cCp0E
	 Lw3XNQzVv8+iIuqaS6RqI/VaybFiKffsJKOmILZ7QZNWXOa52q7sjw4LSdoZzpjTy+
	 plBSFC+HXfyUgkOWW8tWsTse0argTEAtFRDfHyY/xWTz+dlCY1+f1rsf+/evSJuFFM
	 w4/P5OVv0Qy4iUfZfs5hT2mIA0hRjlIJ43xWAwJO5S1uIPXNMt0WwmIzFpuGzOseDW
	 p1OqHlGNl1D3w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ashish Kalra <ashish.kalra@amd.com>,
	Thomas Lendacky <thomas.lendacky@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] x86/sev: Disable CPU hotplug while SNP is active
Date: Mon, 21 Dec 2026 12:08:47 -0500
Message-ID: <20261221171316.1184659-1212-sashal@kernel.org>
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

From: Ashish Kalra <ashish.kalra@amd.com>

[ Upstream commit 674bb17a32c7eab539a92c654c2971a8afaccbb4 ]

While SNP is active, every memory write is checked against the RMP to
protect SNP guest memory.  A core performs these RMP checks only once
SNP has been initialized via SNP_INIT and the SNP-enable bit in SYSCFG is
set on that core; the firmware requires the SNP-enable bit to be set on
every present CPU before SNP initialization.

A core that is not SNP-enabled and not SNP-initialized performs no RMP
checks at all, so there is no valid configuration with SNP active and any
CPU exempt from RMP checks.

The firmware determines which CPUs are present from the processor and the
BIOS/UEFI configuration (e.g. SMT disabled in the BIOS) and enumerates
them at SNP init; it is not aware of the OS bringing CPUs online or
offline afterwards.

SNP_INIT fails unless SnpEn is set on all CPUs, so a CPU that is offline
when SNP_INIT is issued, does not have SnpEn set, SNP_INIT fails, and
there can be no SNP guest memory.  OS CPU hotplug can thus diverge from
the firmware's expectations and break SNP.

Tie CPU hotplug to the SNP-enable bit: disable it in snp_prepare() before
SNP is enabled, and re-enable it in snp_shutdown() once the firmware has
disabled SNP.

If snp_prepare() fails before enabling SNP it re-enables hotplug itself;
once SNP is enabled hotplug stays disabled, including across a failed
SNP_INIT and across the legacy SNP_SHUTDOWN_EX path, both of which leave
SNP enabled.

A kexec target that boots with SNP already enabled, disables hotplug once
in snp_rmptable_init(), since snp_prepare() bails when SNP is already
enabled.

With CPU hotplug now disabled while SNP is active, the online CPU mask is
stable, so the cpus_read_lock() previously taken in snp_prepare() to
iterate it is redundant.  Drop cpus_read_lock()/cpus_read_unlock() here.

Suggested-by: Thomas Lendacky <thomas.lendacky@amd.com>
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Tom Lendacky <thomas.lendacky@amd.com>
Link: https://patch.msgid.link/cd6962a88d691a020c2bf40fe77a6a3f3852fdfc.1789594774.git.ashish.kalra@amd.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `674bb17a32c7` to the checked-out v7.3.6 tree.** This tree
checks that every present CPU is online while preparing SEV-SNP, then
releases the CPU lock **before** the CCP driver issues `SNP_INIT` or
`SNP_INIT_EX`. Later host CPU hotplug can therefore change the CPU set
behind firmware’s back. The patch closes that gap, applies without
adjustment, and compiles with host SNP enabled. The main operational
cost is that CPU hotplug can remain unavailable after a failed
initialization or legacy shutdown while the hardware enable bit remains
set. [Local preparation path](/home/sasha/linux-
cve/arch/x86/virt/svm/sev.c:514) · [CCP firmware
command](/home/sasha/linux-cve/drivers/crypto/ccp/sev-dev.c:1614) ·
[Upstream patch](https://lore.kernel.org/all/cd6962a88d691a020c2bf40fe77
a6a3f3852fdfc.1789594774.git.ashish.kalra@amd.com/)

### Phase 1 · Commit message

- **1.1 Record:** `x86/sev` · `Disable` · Prevent host CPU
  online/offline operations while the per-CPU SNP-enable bit, `SnpEn`,
  is set.
- **1.2 Record:** The complete trailers are below. The suggestion and
  review came from the same AMD maintainer, at the same address. There
  is no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc`
  trailer.

  | Trailer | Value |
  |---|---|
  | `Suggested-by` | Thomas Lendacky `<thomas.lendacky@amd.com>` |
  | `Signed-off-by` | Ashish Kalra `<ashish.kalra@amd.com>` |
  | `Signed-off-by` | Borislav Petkov (AMD) `<bp@alien8.de>` |
  | `Reviewed-by` | Tom Lendacky `<thomas.lendacky@amd.com>` |
  | `Link` | [Original submission](https://patch.msgid.link/cd6962a88d69
  1a020c2bf40fe77a6a3f3852fdfc.1789594774.git.ashish.kalra@amd.com) |

- **1.3 Record:** Firmware enumerates CPUs from the processor and BIOS
  configuration. It requires `SnpEn` on every present CPU at
  initialization and does not track subsequent Linux hotplug. A missing
  required bit causes initialization to fail. The message explains why
  all participating CPUs must enforce reverse-map table (RMP) checks. It
  supplies no crash trace, observed corruption, reproducer, or affected
  release number. [Firmware discussion](https://lore.kernel.org/all/0891
  8aa1-13ba-43d3-a06c-b01135eeb24c@amd.com/)
- **1.4 Record:** This is an explicit correctness fix. The author
  confirmed during review that firmware’s CPU-set constraint applies
  independently of the RMPOPT optimization developed in the surrounding
  series. [Author’s explanation](https://lore.kernel.org/all/aaf08f03-
  ada1-4e2a-88ae-2e900e1f5c89@amd.com/)

### Phase 2 · Diff

- **2.1 Record:** One file, `arch/x86/virt/svm/sev.c`, with **26
  additions and 10 deletions** across `snp_prepare()`, `snp_shutdown()`,
  and `snp_rmptable_init()`.
- **2.2 Record:** In `snp_prepare()`, the first hunk removes `ret`. The
  second disables hotplug before comparing CPU masks and balances that
  disable on mismatch before returning `-EOPNOTSUPP`. The third removes
  the common unlock and leaves hotplug disabled after successful per-CPU
  setup. The shutdown hunk re-enables hotplug after RMP and per-CPU
  cleanup, provided `SnpEn` is clear. The two boot-init hunks add an MSR
  read and acquire the hotplug disable once if a kexec kernel inherits
  `SnpEn`.
- **2.3 Record:** The bug is a synchronization lifetime error. The local
  read lock covers the mask comparison and setup IPIs. The hardware
  constraint continues through firmware initialization and subsequent
  SNP operation. The existing hotplug-disable counter covers that longer
  interval without holding a mutex throughout. [CPU hotplug
  implementation](/home/sasha/linux-cve/kernel/cpu.c:561)
- **2.4 Record:** The counter transitions match the hardware state on
  the supported paths inspected. An already-set bit makes repeated
  preparation return before taking another count. A full shutdown
  releases the count after the last per-CPU operation. One minor
  diagnostic detail is that a mask-mismatch warning now prints after
  hotplug is re-enabled, so its masks can change between comparison and
  printing. [Patch and review](https://lore.kernel.org/all/cd6962a88d691
  a020c2bf40fe77a6a3f3852fdfc.1789594774.git.ashish.kalra@amd.com/)

### Phase 3 · Git history

- **3.1 Record:** `959d3f756535` removed the SNP CPU-online callback.
  `ca2ca373ec85` introduced the short read lock in `snp_prepare()`. Both
  entered mainline by v7.1-rc1. `39f1de2fffb3` added the online/present
  mask check by v7.2-rc1. These are verified milestones for the current
  code shape. The earliest release with any form of the underlying
  firmware mismatch is unverified.
- **3.2 Record:** There is no `Fixes` target. I checked the relevant
  commits independently with `git show` and ancestry tests. All three
  above are ancestors of this checkout.
- **3.3 Record:** Local history also contains `b65546b14d27` creating
  `snp_shutdown()`, `299933b118d1` moving initialization into CCP, and
  `4c2509f3b797` restoring the cache flush. The candidate preserves that
  flush and the existing missing-CPU rejection.
- **3.4 Record:** Ashish Kalra and Tom Lendacky are listed maintainers
  of CCP SEV support. Kalra’s local history includes `409f45387c93`,
  fixing SNP initialization with built-in KVM, and `400fea4b9651`,
  handling RMP fixups for kexec. Borislav Petkov is a listed x86
  maintainer. [CCP SEV maintainers](/home/sasha/linux-
  cve/MAINTAINERS:1086) · [x86 maintainers](/home/sasha/linux-
  cve/MAINTAINERS:29553)
- **3.5 Record:** The preceding series commit, `1ee97d0f7b20`, defines
  the RMPOPT CPU feature. It is absent from local ancestry, but the
  candidate references none of its definitions. The standalone local
  build confirms it is unnecessary.

### Phase 4 · Mailing list

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v16, patch
  2/5**. The revision search found series v1, v2, v4–v7, and v10–v16.
  The cover letter records that the hotplug patch appeared in v8, moved
  the disable before setting `SnpEn` in v10, and moved re-enable after
  shutdown cleanup in v12. V16 was the latest revision found. Thomas
  Gleixner recommended the existing hotplug-disable API. [Series changel
  og](https://lore.kernel.org/all/cover.1789594774.git.ashish.kalra@amd.
  com/) · [Gleixner’s
  review](https://lore.kernel.org/all/87fr2gmav6.ffs@fw13/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Lendacky,
  Petkov, Gleixner, the x86 maintainers, KVM, linux-crypto, linux-coco,
  and LKML. Lendacky reviewed the patch. An automated reviewer
  questioned an early kexec setup failure. Petkov and Kalra pointed out
  that the IOMMU caller clears host SNP capability on that path, which
  the local code confirms. An earlier suspend/resume concern was
  answered by Kalra, who identified S3/S4 as unsupported for SNP hosts.
  [Kexec review](https://lore.kernel.org/all/20260917021937.GEaqtOOfbceT
  zNy0um@fat_crate.local/) · [Suspend discussion](https://lore.kernel.or
  g/all/760fed23-d799-49c4-af0b-3af688bfde3c@amd.com/) · [Local IOMMU
  fallback](/home/sasha/linux-cve/drivers/iommu/amd/init.c:3487)
- **4.3 Record:** The linked message is a patch submission. I found no
  independent incident report, affected-user count, hardware test result
  for this patch, or demonstrated guest-memory violation. The firmware
  constraint is documented directly by the AMD developers. [Hardware dis
  cussion](https://lore.kernel.org/all/8e4af4f3-da52-40a0-9916-
  072952551295@amd.com/)
- **4.4 Record:** Patch 1 adds feature detection. Patches 3–5 implement
  RMPOPT configuration, asynchronous optimization, and guest-shutdown
  handling. Those later changes benefit from a stable CPU set. Patch 2
  independently fixes the existing host SNP lifecycle. [Series cover let
  ter](https://lore.kernel.org/all/cover.1789594774.git.ashish.kalra@amd
  .com/)
- **4.5 Record:** The stable-list search returned unrelated release
  announcements. I found no stable-specific nomination, objection, or
  technical reason to exclude this change.

### Phase 5 · Code semantics

- **5.1 Record:** The three modified functions are host SNP preparation,
  host SNP shutdown, and boot-time RMP initialization. Their signatures
  and exports are unchanged. [Local definitions](/home/sasha/linux-
  cve/arch/x86/virt/svm/sev.c:514)
- **5.2 Record:** CCP’s `__sev_snp_init_locked()` calls `snp_prepare()`.
  `__sev_snp_shutdown_locked()` calls `snp_shutdown()` after successful
  full x86 firmware shutdown outside panic context. Legacy shutdown
  skips that helper. AMD IOMMU’s boot-time `iommu_snp_enable()` calls
  `snp_rmptable_init()`. [CCP init](/home/sasha/linux-
  cve/drivers/crypto/ccp/sev-dev.c:1531) · [CCP
  shutdown](/home/sasha/linux-cve/drivers/crypto/ccp/sev-dev.c:2242) ·
  [IOMMU init](/home/sasha/linux-cve/drivers/iommu/amd/init.c:3487)
- **5.3 Record:** Preparation flushes caches and uses `on_each_cpu()`
  for MFDM configuration, SNP enable, and HSAVE clearing. The shutdown
  helper checks the MSR, clears the RMP, and resets MFDM. Boot
  initialization sets up the RMP before checking for inherited SNP
  state. [Per-CPU MSR helpers](/home/sasha/linux-
  cve/arch/x86/virt/svm/sev.c:135) · [Patched functions](https://lore.ke
  rnel.org/all/cd6962a88d691a020c2bf40fe77a6a3f3852fdfc.1789594774.git.a
  shish.kalra@amd.com/)
- **5.4 Record:** Both KVM hardware setup and guest initialization reach
  `sev_platform_init()`. The latter is reachable through
  `KVM_MEMORY_ENCRYPT_OP` and `KVM_SEV_INIT2`. Separately, the host CPU
  `online` sysfs attribute reaches `cpu_device_up()` or
  `cpu_device_down()`. These are concrete control paths on this
  checkout. [KVM ioctl dispatch](/home/sasha/linux-
  cve/arch/x86/kvm/svm/sev.c:2697) · [Platform init](/home/sasha/linux-
  cve/drivers/crypto/ccp/sev-dev.c:1801) · [Host CPU
  callbacks](/home/sasha/linux-cve/drivers/base/cpu.c:48)
- **5.5 Record:** I found no equivalent lifetime guard in the local SNP
  or CCP code. The CPU core already implements the needed exclusion
  under `cpu_add_remove_lock` and checks its counter on ordinary up and
  down requests. [CPU core](/home/sasha/linux-cve/kernel/cpu.c:466)

### Phase 6 · Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The affected file contains the short read lock, the
  already-enabled early return, and the shutdown and boot paths
  described above. [Local source](/home/sasha/linux-
  cve/arch/x86/virt/svm/sev.c:514)
- **6.2 Record:** **Clean apply.** The local file and upstream parent
  have the identical Git blob `cff285d8ad8e3`. `git apply --check`
  passed. Applying the patch in an isolated build produced the exact
  upstream result blob `558f7924a3f85` and a compiled `sev.o` with
  `CONFIG_KVM_AMD_SEV=y` and `CONFIG_HOTPLUG_CPU=y`.
- **6.3 Record:** The existing missing-CPU check catches an incomplete
  CPU set **at preparation time**. The CCP command runs after
  preparation returns, and there is no continuing hotplug guard. Local
  file history and the live code show no equivalent fix. [Mask check and
  unlock](/home/sasha/linux-cve/arch/x86/virt/svm/sev.c:529) · [Firmware
  call](/home/sasha/linux-cve/drivers/crypto/ccp/sev-dev.c:1614)

### Phase 7 · Subsystem

- **7.1 Record:** **IMPORTANT** — x86 virtualization and AMD
  confidential-computing host support. The patch changes the SNP host
  implementation in one file. [Build selection](/home/sasha/linux-
  cve/arch/x86/virt/svm/Makefile:3)
- **7.2 Record:** The path is actively maintained. Its recent local
  history includes the CCP init move, missing-CPU check, HSAVE setup
  move, and cache-flush correction. Those changes are present in the
  exact file used for the apply and build checks.

### Phase 8 · Impact and risk

- **8.1 Record:** Affected users run AMD x86-64 SNP hosts with the
  relevant KVM, PSP, and IOMMU support. The operational impact falls on
  hosts that also need runtime CPU online/offline operations.
  [Kconfig](/home/sasha/linux-cve/arch/x86/kvm/Kconfig:156) · [IOMMU
  capability check](/home/sasha/linux-cve/drivers/iommu/amd/init.c:3449)
- **8.2 Record:** The relevant trigger is a host CPU topology change
  after SNP preparation or during its enabled lifetime. It need not
  coincide with a narrow initialization race. The normal sysfs control
  is owner-writable, mode `0644`. I found no default unprivileged
  hotplug trigger or evidence establishing how frequently operators
  encounter this. [Sysfs handler](/home/sasha/linux-
  cve/drivers/base/core.c:2871) · [Attribute mode](/home/sasha/linux-
  cve/include/linux/device.h:210)
- **8.3 Record:** **HIGH for affected hosts.** Firmware can reject
  initialization when a required CPU lacks `SnpEn`. The local CCP path
  returns the error, and KVM hardware setup disables guest support on
  platform-init failure. System-wide RMP enforcement makes the CPU-set
  constraint security-relevant. The rating rests on the supported
  configuration and availability failure; an actual isolation breach or
  panic remains unverified. [CCP error path](/home/sasha/linux-
  cve/drivers/crypto/ccp/sev-dev.c:1617) · [KVM setup
  failure](/home/sasha/linux-cve/arch/x86/kvm/svm/sev.c:3217)
- **8.4 Record:** **High benefit, low implementation risk, meaningful
  operational cost.** A host hotplug request can now return `-EBUSY` for
  the entire time `SnpEn` remains set, including after firmware init
  failure or legacy shutdown. That restriction enforces the firmware
  constraint. The patch uses the established counter, preserves
  unrelated disable counts in the control-flow tests, and introduces no
  RMPOPT dependency. [CPU-down gate](/home/sasha/linux-
  cve/kernel/cpu.c:1473) · [CPU-up gate](/home/sasha/linux-
  cve/kernel/cpu.c:1697)

### Phase 9 · Synthesis

- **9.1 Record:** Evidence for backporting includes the live local gap,
  the documented firmware requirement, maintainer review, exact source
  match, successful build, and passing counter-accounting checks. The
  trade-off is prolonged loss of host CPU hotplug. Physical firmware
  behavior on this build, field incidence, and any guest-memory
  violation remain unverified.
- **9.2 Record:** I applied the six requested criteria to this checkout.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | **PASS** | Maintainer-reviewed
  lifecycle, local object build, and seven groups of mocked control-flow
  checks. Hardware validation remains open. |
  | Fixes a real user-facing bug | **PASS** | Linux permits runtime
  hotplug beyond the interval for which firmware can track the CPU set.
  |
  | Important issue | **PASS** | SNP host availability and the all-CPU
  RMP enforcement requirement. |
  | Small and contained | **PASS** | One file, +26/−10, 87 lines in the
  standard Git patch including headers and context. |
  | No new feature or API | **PASS** | Uses existing hotplug APIs and
  changes no UAPI or exported signature. |
  | Applies to the local tree | **PASS** | Identical input blob, clean
  apply, exact output blob, successful build. |

- **9.3 Record:** The change enforces a hardware/firmware limitation. It
  qualifies on ordinary correctness grounds without relying on an
  exception for device enablement.
- **9.4 Record:** The local tree has the affected implementation and all
  required APIs. The firmware constraint and the verified local control
  paths justify taking this patch independently of the RMPOPT series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, `git describe
HEAD`, and commit identity. Read the candidate’s full Git message and
all trailers. The matching project directory had no memory index. |
| 2 | Read `git show --patch`, `--numstat`, and the local function
bodies. Confirmed all six standard diff hunks, the three functions, the
mask-error rollback, shutdown ordering, and kexec guard. |
| 3 | Ran line-limited `git blame`, path-limited file and author
history, targeted `git show`, and `merge-base --is-ancestor` checks
against `HEAD` and release tags. Read the CCP SEV and x86 maintainer
entries. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. The first revision search
timed out; the retry completed. Direct web archive requests failed, and
some b4 lookups returned 503. The matched mailbox, cover letter, and
earlier reviewer replies were recovered through b4/liblore. Stable-list
and bug-report searches yielded no relevant independent incident or
stable-specific discussion. |
| 5 | Semcode was unavailable. Traced source call sites through KVM,
CCP, AMD IOMMU, sysfs, and the CPU core. Checked the normal, error,
legacy, full-shutdown, and panic branches. |
| 6 | Compared Git blobs, ran `git apply --check`, built the patched x86
object in isolation, and confirmed references to both hotplug helpers
with `nm`. Verified the checked-out source was unchanged. |
| 7 | Read the build rules, Kconfig, MAINTAINERS, and path-limited
subsystem history. Confirmed host-specific scope and recent work on the
same lifecycle. |
| 8 | Checked sysfs permissions, CPU up/down gates, firmware error
propagation, and KVM’s failure handling. Ran the exact three patched
function bodies with mocked MSR, firmware-state, and hotplug operations.
All seven groups passed: ordinary init/shutdown, nested holds, mask
mismatch/retry, retained-bit init retry, retained-bit shutdown, kexec,
and early boot failures. An initial naming collision in the test stub
was corrected before running the checks. |
| 9 | Compared the findings with the local stable rules. **Unverified:**
physical SNP execution, kexec on legacy firmware, field frequency, and
an actual breach or crash. Neither `/dev/sev` nor `/dev/kvm` was
available for a hardware run. |

**YES**

 arch/x86/virt/svm/sev.c | 36 ++++++++++++++++++++++++++----------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/arch/x86/virt/svm/sev.c b/arch/x86/virt/svm/sev.c
index cff285d8ad8e3..558f7924a3f85 100644
--- a/arch/x86/virt/svm/sev.c
+++ b/arch/x86/virt/svm/sev.c
@@ -513,7 +513,6 @@ static void clear_hsave_pa(void *arg)
 
 int snp_prepare(void)
 {
-	int ret;
 	u64 val;
 
 	/*
@@ -526,14 +525,18 @@ int snp_prepare(void)
 
 	clear_rmp();
 
-	cpus_read_lock();
+	/*
+	 * No CPU may come online without SnpEn while SNP is active; disable
+	 * hotplug here and re-enable it in snp_shutdown().
+	 */
+	cpu_hotplug_disable();
 
 	if (!cpumask_equal(cpu_online_mask, cpu_present_mask)) {
-		ret = -EOPNOTSUPP;
+		cpu_hotplug_enable();
 		pr_warn("SNP init failed: not all CPUs online. (%*pbl online <-> %*pbl present masks).\n",
 			cpumask_pr_args(cpu_online_mask),
 			cpumask_pr_args(cpu_present_mask));
-		goto unlock;
+		return -EOPNOTSUPP;
 	}
 
 	wbinvd_on_all_cpus();
@@ -548,12 +551,7 @@ int snp_prepare(void)
 	/* SNP_INIT requires MSR_VM_HSAVE_PA to be cleared on all CPUs. */
 	on_each_cpu(clear_hsave_pa, NULL, 1);
 
-	ret = 0;
-
-unlock:
-	cpus_read_unlock();
-
-	return ret;
+	return 0;
 }
 EXPORT_SYMBOL_FOR_MODULES(snp_prepare, "ccp");
 
@@ -567,6 +565,13 @@ void snp_shutdown(void)
 
 	clear_rmp();
 	on_each_cpu(mfd_reconfigure, NULL, 1);
+
+	/*
+	 * The firmware has disabled SNP (SnpEn is clear), so re-enable CPU
+	 * hotplug.  A legacy SNP shutdown returns above with SnpEn still set and
+	 * leaves hotplug disabled.
+	 */
+	cpu_hotplug_enable();
 }
 EXPORT_SYMBOL_FOR_MODULES(snp_shutdown, "ccp");
 
@@ -577,6 +582,8 @@ EXPORT_SYMBOL_FOR_MODULES(snp_shutdown, "ccp");
  */
 int __init snp_rmptable_init(void)
 {
+	u64 val;
+
 	if (WARN_ON_ONCE(!cc_platform_has(CC_ATTR_HOST_SEV_SNP)))
 		return -ENOSYS;
 
@@ -586,6 +593,15 @@ int __init snp_rmptable_init(void)
 	if (!setup_rmptable())
 		return -ENOSYS;
 
+	/*
+	 * On a kexec boot SNP may already be enabled (legacy firmware leaves
+	 * SnpEn set across shutdown), in which case snp_prepare() bails without
+	 * disabling CPU hotplug, so disable it here.
+	 */
+	rdmsrq(MSR_AMD64_SYSCFG, val);
+	if (val & MSR_AMD64_SYSCFG_SNP_EN)
+		cpu_hotplug_disable();
+
 	/*
 	 * Setting crash_kexec_post_notifiers to 'true' to ensure that SNP panic
 	 * notifier is invoked to do SNP IOMMU shutdown before kdump.
-- 
2.53.0

