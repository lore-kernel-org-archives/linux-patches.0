Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873292;
	b=LyJbpcEUiP/3nYGc/9m/a/DV7I0eWhc2B9pUZKdEgDV4BarrX+l3i1MsPtfJbqqFWATA
	 LR0cGghQXIYBVGD53ceYON/F9KR49DCO3FQcs6EXPZqQl0GuLKq4/r6zIQOZzfJQw2ea9
	 /SopPfo4+IQ/N0Ex/2+hO5sPp8N/++dxNkY7tx84CIvI63pTA9g3Hcx/uMlgKyWkSFSnP
	 1h9Fy+8vACnon7TNU1A1zdbSAs4j2j38wKZVHUI1kTURl1onKIDf5xqWU3cL4iEzoQ1Zu
	 XHOnLEbO8P+hxoxiGeJiT7BRRq+eUQ6Y6nEy5vBzyjPOwhJ3GAHvKcXq7o+2Sy9oWvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=OGGzlsWwIEF6f7SQ21Dp4G94uHymFTbUyF+y9ngWSbM=;
	b=bzfLL3cJkgeLSE06ERrbxQxT7VQ356RXmoeSOUWTy0hEpa+bsAsjiqQwMKYGhC7WLvoY
	 l7r0SqKqfD7kVPjlC59xfhDc87fnRbYN8NoRz2ltLJ7cYkg2g9BuTUon8Wc2J5aXEQ4jA
	 uI2nKVWr5JujARD/A34vlp5mk8FK92Xtgx1IQh4nvd6gXwYRdKBDeGg9KzoEYViTG0jQw
	 8rsIFH2shZFtqZFWGI77v0glTESdoTxkqh4pA6iqbRNlx/ZFMgujbVkSzUUDRCpyIEdL0
	 KnID0cmYHO5PuKKXDS3FHwBykzmo9MxCa/S91lQ3OZX18Njo9s/WpS05VaxFxm04S3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuuT6i9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEC060A2635;
	Mon, 21 Dec 2026 17:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuuT6i9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1E11F000E7;
	Mon, 21 Dec 2026 17:14:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873292;
	bh=OGGzlsWwIEF6f7SQ21Dp4G94uHymFTbUyF+y9ngWSbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CuuT6i9o2njfW8/egGOPbD0muC4yMTxpD4dDA3OGwPeA1PJ5yXhPxENmC7Uf3rB8F
	 0uu/o1zSadMll3fA9UYk5/Q1V5Fx743ppwjZdXhViqfD/z83k8OhOLllf0hGTnWETJ
	 4q4JixLt3oETecQ9A5x9IdWnQcsPssi25Fp8kSCiAsF7xI3Hco+psnHLRdyQm8PTlK
	 OKpbEdDX2S0a7YqifTbJXtxlQsT89+O1HOjdP50sQo+TtUZLxtasLbyjs170eFmU59
	 diHJ809cYcmQfYaNt7C1hPYdlE6OU0J1Qd41Z6b7+K38UDbcN11hGFCMIElaWqDgGi
	 pgcazcU9wnA3Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Xi Pardee <xi.pardee@linux.intel.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	irenic.rajneesh@gmail.com,
	david.e.box@intel.com,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86/intel/pmc: Add rugged Panther Lake support to intel_pmc_core
Date: Mon, 21 Dec 2026 11:49:26 -0500
Message-ID: <20261221171316.1184659-51-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 62df6f88a76727af69f5f9b4543539b1854fdb7d ]

Add rugged Panther Lake support to intel_pmc_core driver.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Reviewed-by: Xi Pardee <xi.pardee@linux.intel.com>
Link: https://patch.msgid.link/20260819173804.1184250-1-sathyanarayanan.kuppuswamy@linux.intel.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `62df6f88a767` to the checked-out v7.3.6 tree.** On rugged
Panther Lake, the current PMC probe returns `-ENODEV` at the CPU-model
check. The patch adds the one missing ID and selects the Panther Lake
implementation already in this tree. It applies cleanly. I built the
driver object before and after the change and verified that the compiled
table gained exactly the intended entry. The local stable rules
explicitly accept device-ID additions. [Probe code](/home/sasha/linux-
cve/drivers/platform/x86/intel/pmc/core.c:1946) · [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `platform/x86/intel/pmc`. Action `Add`. The
  stated intent is to support rugged Panther Lake in `intel_pmc_core`.
- **1.2 Record:** The five trailers, in order, are `Signed-off-by:
  Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>`, `Reviewed-
  by: Xi Pardee <xi.pardee@linux.intel.com>`, the `Link` to the original
  submission, `Reviewed-by: Ilpo Järvinen
  <ilpo.jarvinen@linux.intel.com>`, and `Signed-off-by: Ilpo Järvinen
  <ilpo.jarvinen@linux.intel.com>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. [Original submission]
  (https://patch.msgid.link/20260819173804.1184250-1-
  sathyanarayanan.kuppuswamy@linux.intel.com)
- **1.3 Record:** The body states the hardware-enablement intent. It
  gives no affected version, failure report, trace, or root-cause
  explanation. The probe failure is independently verifiable in the
  local source.
- **1.4 Record:** This is an explicit hardware-ID addition. The diff
  contains no hidden cleanup or secondary fix.

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `drivers/platform/x86/intel/pmc/core.c`,
  **+1/−0**. The sole hunk changes the static `intel_pmc_core_ids[]`
  table. It modifies no function.
- **2.2 Record:** Before the change, Intel family 6 model `0xCC` selects
  `ptl_pmc_dev`, while model `0xE5` misses the table. The added row
  makes `0xE5` select the same descriptor during probe. [CPU
  definitions](/home/sasha/linux-cve/arch/x86/include/asm/intel-
  family.h:154) · [Match table](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:1851)
- **2.3 Record:** The mechanism is a missing hardware match.
  `x86_match_cpu()` checks vendor, family and model. On a miss,
  `pmc_core_probe()` returns `-ENODEV` before Panther Lake
  initialization and registration of PMC diagnostics. [CPU
  matcher](/home/sasha/linux-cve/arch/x86/kernel/cpu/match.c:36) ·
  [Probe](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:1946)
- **2.4 Record:** The exact-model match limits regression exposure. The
  meaningful hardware risk is that the existing register map and D3
  power-state handling now run on the rugged variant. I verified the
  descriptor and callbacks in source. Runtime behavior on that hardware
  remains unverified. [Panther Lake implementation](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/ptl.c:548)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the Panther Lake-L PMC entry and
  descriptor to `d31feed799c1a`, first present in v6.15-rc1. Commit
  `dedcf8e104414` introduced the rugged CPU model definition, first
  present in v7.2-rc1. Both are ancestors of local `HEAD`. This
  establishes when the two prerequisites became available.
- **3.2 Record:** There is no `Fixes` target to follow. The two
  prerequisite commits were checked directly.
- **3.3 Record:** The local file history includes Nova Lake support
  (`41354f4c8a791`) and a PMT read-result fix (`408b87a481e3a`). The
  local `core.c` is byte-for-byte identical to the candidate’s parent,
  so neither change creates a backport conflict.
- **3.4 Record:** Srinivas Pandruvada has multiple commits in the Intel
  x86 platform subsystem, including ISST fixes. The PMC-specific author
  search found no earlier commit by him under that path in `HEAD`.
  Reviewer Xi Pardee is a listed PMC maintainer and authored the
  existing Panther Lake table entry. Ilpo Järvinen is a listed x86
  platform maintainer. [PMC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:13382) · [x86 platform maintainers](/home/sasha/linux-
  cve/MAINTAINERS:29629)
- **3.5 Record:** The added row needs `X86_MATCH_VFM`,
  `INTEL_PANTHERLAKE_R`, and `ptl_pmc_dev`. All three resolve locally.
  The candidate stands alone.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the committed diff by patch ID. It
  found one revision, v1, posted August 19, 2026. Xi Pardee supplied a
  review on August 24. Ilpo Järvinen acknowledged taking the patch on
  September 17. The three-message thread contains no objection,
  requested revision, hardware-test result, or stable nomination.
  [Mailing-list thread](https://lore.kernel.org/platform-driver-
  x86/20260819173804.1184250-1-
  sathyanarayanan.kuppuswamy@linux.intel.com/T/)
- **4.2 Record:** `b4 dig -w` identified submitter Kuppuswamy
  Sathyanarayanan, author Srinivas Pandruvada, Rajneesh Bhardwaj, David
  E Box, Hans de Goede, Ilpo Järvinen, and the `platform-driver-x86` and
  `linux-kernel` lists. Xi Pardee’s review is independently visible in
  the reply. [Review
  reply](https://lore.kernel.org/r/459275dc-64ab-4bf8-b6ef-
  acf2d33d760d@linux.intel.com)
- **4.3 Record:** The commit link leads to the patch submission. The
  thread and targeted archive search yielded no separate bug report. The
  number of affected users is unknown.
- **4.4 Record:** The maintainer reply identifies the patch as `1/1`.
  The revision and submitter searches found no companion patch for this
  PMC change.
- **4.5 Record:** Stable-list searches by subject terms and by CPU-
  ID/driver name returned no matches. I found no stable-specific
  technical objection or nomination in those searches.

### Phase 5 — Code semantics

- **5.1 Record:** The only changed object is `intel_pmc_core_ids[]`.
- **5.2 Record:** `pmc_core_probe()` is its runtime consumer.
  `MODULE_DEVICE_TABLE(x86cpu, intel_pmc_core_ids)` also exposes the
  table for module matching. [Table declaration and
  export](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:1824)
- **5.3 Record:** After a successful match, probe reads
  `cpu_id->driver_data` and calls the descriptor’s initializer. For
  `ptl_pmc_dev`, `ptl_core_init()` runs `ptl_d3_fixup()` and then
  `generic_core_init()`. Successful probe reaches
  `pmc_core_dbgfs_register()`, which creates `slp_s0_residency_usec`.
  [Initializer](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/ptl.c:567) · [Diagnostic
  registration](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:1446)
- **5.4 Record:** For a firmware-enumerated `INT33A1` device, the
  platform bus invokes `pmc_core_probe()`, which checks the boot CPU.
  The missing match is encountered during device binding, before
  userspace can read the driver’s residency diagnostic. No userspace
  action is required to encounter it. [Driver
  registration](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:2140) · [Platform probe
  dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1506)
- **5.5 Record:** Arrow Lake-H and Arrow Lake-U also share one
  descriptor in this table. The separate legacy platform-device table
  explicitly reserves itself for older systems that may lack ACPI
  enumeration. It needs no rugged Panther Lake entry. [Sibling
  entries](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/core.c:1848) · [Legacy enumeration
  rationale](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/pltdrv.c:8)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. This checkout defines rugged model `0xE5` and builds
  `ptl.o` into the PMC driver, but its match table omits `0xE5`. [CPU
  ID](/home/sasha/linux-cve/arch/x86/include/asm/intel-family.h:155) ·
  [Driver Makefile](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/Makefile:6)
- **6.2 Record:** The original diff passed `git apply --check`. I
  applied it to a temporary copy of the local sources and built
  `intel_pmc_core.o`. No adjustment was required.
- **6.3 Record:** The full local table and its compiled entries contain
  no equivalent match. A path-limited history search also found no
  alternate rugged-PMC fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, under the requested classification.
  This is an Intel x86 platform power-management driver, with the change
  scoped to one CPU model.
- **7.2 Record:** The subsystem is active. Its 20 most recent local
  changes include telemetry discovery work and a November 23 Nova Lake
  S0ix telemetry correction, `082745c54e43b`.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is rugged Panther Lake systems
  with `CONFIG_INTEL_PMC_CORE` enabled and a PMC platform device
  available to probe. [Driver configuration](/home/sasha/linux-
  cve/drivers/platform/x86/intel/pmc/Kconfig:6)
- **8.2 Record:** Every probe that reaches the CPU lookup on Intel
  family 6 model `0xE5` encounters the omission. The model comparison is
  deterministic. It requires neither a race nor an unprivileged trigger.
- **8.3 Record:** **MEDIUM** functional severity. The driver cannot bind
  and provide its PMC diagnostics on this model. The evidence
  establishes that failure. It does not establish a crash, data loss, or
  failure to enter low-power states.
- **8.4 Record:** Benefit is high for the affected hardware. Regression
  risk is low: the compiled-table comparison preserved all 30 original
  entries in order and found one additional entry pointing to
  `ptl_pmc_dev`. Physical-hardware validation is the remaining
  uncertainty.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the deterministic
  probe failure, both prerequisites in `HEAD`, two maintainer reviews,
  clean application, and successful object and table checks. The
  evidence limits are the absence of a rugged-hardware runtime result
  and an affected-user count.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Built before and after.
  Verified the exact model, flags, and descriptor in the compiled table.
  Hardware operation remains unverified. |
  | Real user impact or device ID | PASS | The missing ID prevents the
  PMC driver from binding on this model. |
  | Serious crash, security, corruption, or deadlock | FAIL | The
  verified impact is loss of driver functionality. The device-ID rule
  independently qualifies the change. |
  | Small and contained | PASS | One insertion in one existing table. |
  | No new feature implementation or API | PASS | The row reuses the
  existing Panther Lake implementation and interfaces. |
  | Applies to the local tree | PASS | The original diff applies cleanly
  and the patched driver object builds. |

- **9.3 Record:** The applicable exception is **a new hardware ID in an
  existing driver**. The local rules explicitly allow this. [Stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:15)
- **9.4 Record:** Include the original one-line change in v7.3.6. It
  resolves the model-specific probe rejection without a prerequisite
  backport.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject on `origin/master` and read `git show
--format=fuller`. The author, body, and five trailers match the supplied
candidate. |
| 2 | Inspected the patch and `--numstat`, both CPU definitions, the
complete match table, and `x86_match_cpu()`. Confirmed one added row and
the unmatched-model return path. |
| 3 | Used line-limited `git blame` on `core.c`, `ptl.c`, and `intel-
family.h`. Read both prerequisite commits and checked ancestry against
`HEAD` and adjacent release tags. Reviewed file, author, and subject
histories with path limits. Checked reviewer roles in `MAINTAINERS`. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then read all three
messages. Direct web fetches failed. Targeted `lei` queries recovered
the thread from lore and returned no stable-list match. |
| 5 | Used `git grep` and source inspection for table consumers,
platform probe dispatch, ACPI IDs, descriptor callbacks, debugfs
registration, and sibling entries. Semcode was unavailable. |
| 6 | Checked `git describe HEAD`, the Makefile version, ancestry,
recent file history, and blob identity. Local `core.c` and the upstream
parent both resolve to `9f77c0716e598`. The clean-apply check and
temporary-source build passed. |
| 7 | Read the PMC Kconfig, Makefile, maintainer records, and 20 most
recent commits under the PMC directory. |
| 8 | Built the unpatched and patched `intel_pmc_core.o` with the driver
selected for the object build. Used `objdump`, `objcopy`, and `nm` to
verify the table grew from 30 to 31 entries, only `06:E5` was added, and
it resolves to the same descriptor as `06:CC`. No rugged-hardware probe
or suspend/resume test was performed. |
| 9 | Checked the six criteria against the local stable rules and
confirmed the candidate is in mainline history. The decision rests on
the verified device-ID addition and its applicability to this checkout.
|

**YES**

 drivers/platform/x86/intel/pmc/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/intel/pmc/core.c b/drivers/platform/x86/intel/pmc/core.c
index 9f77c0716e598..71be313bdf0e1 100644
--- a/drivers/platform/x86/intel/pmc/core.c
+++ b/drivers/platform/x86/intel/pmc/core.c
@@ -1849,6 +1849,7 @@ static const struct x86_cpu_id intel_pmc_core_ids[] = {
 	X86_MATCH_VFM(INTEL_ARROWLAKE_U,	&arl_h_pmc_dev),
 	X86_MATCH_VFM(INTEL_LUNARLAKE_M,	&lnl_pmc_dev),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L,	&ptl_pmc_dev),
+	X86_MATCH_VFM(INTEL_PANTHERLAKE_R,	&ptl_pmc_dev),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L,	&wcl_pmc_dev),
 	X86_MATCH_VFM(INTEL_NOVALAKE,		&nvl_s_pmc_dev),
 	X86_MATCH_VFM(INTEL_NOVALAKE_L,		&nvl_h_pmc_dev),
-- 
2.53.0

