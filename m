Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874385;
	b=Klkr1F5DmTaVftLWn5GoM5MuLGaQfXKDIGZltMixh1y9hxk5PUCAT77vDto0s2T2ln+y
	 Etw+5A11OwQz4+WgHqSxREmwB/EPDSY/tu7rEfcB5jvj2WivtkHVni6HDhAMXgQPqHAQI
	 RYu34er/oyZ9SdUNP+GdDRSIgzn1QwzqtlXlNCbmCyssr8bmoQ+jxiT9O4g+nHi7eBPYe
	 iZSMGW9/7DPKZy+iDDInZycAvbHlCdYcIdwv+0oSVq9F0y7sv8oZDvrHw0DrBcanHXnAI
	 TvBhAMC/6KOxnsLpe9Mh99Wm2TMyTqqnprv+ZGYsqGUl3fAsHwQOsQFfrEhh5DEPiSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Fv/FR0Cf4tOTlkVBEaDYDfwruH0TKvTePzr5NJ9POgg=;
	b=nU9STE06COXtwFcldmEL2Ff/kmU3qVVTN0gX8aMPinxXoegRiOrVQaSVIvyYLEqMMyoO
	 kyeMl5UUINb6zjtWrfKFE4Upm61HyKwR1KclgyzOuRoyY7dIr/aTs50iblKAHFb+ChBSE
	 SwlrDlLFxKCF3xqvdCwNKDx5e9fQ6NPYxAqhKyK3AE1xdRKu4Cvchi2i8fymeN7RD1bcj
	 YTqX+1DVFsz3L4sRKX8Huv0Q4JGF62bX/EZY3YLrHxSq7SttciVFtm46BlW5fVlJbCBfr
	 +0FcZZ9TsDylKXN5Cl2hoQJ9v0xZFwe8s1Pt4TsqpWyKdAuFY9jxfvIPnfSg6d3BZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPVUNYU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CF46111172;
	Mon, 21 Dec 2026 17:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPVUNYU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9F51F000DA;
	Mon, 21 Dec 2026 17:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874385;
	bh=Fv/FR0Cf4tOTlkVBEaDYDfwruH0TKvTePzr5NJ9POgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SPVUNYU9IWEJjxbesG3SiROtPnthRDSRIxbDv6u1e2nTCV7KdTiiij6l+xgA+atZj
	 Q8MciFT3kRbWqEJqBvdmlXCa9SL5T+TDAWEIbGRGPQ9nkL8yoLf7Tdl4a4mXWDv7iL
	 R22AQX2qPXtL/Gk0LwmCGzxxhyEi7nqaRUWON3DVYyxLzbefm5IGddjn/GTEzToTSP
	 yQHZ1b1ttliSwyzB3/mfwi79AsudnqUcW5a+KGbwcnVfME+02HxEoDHga3nutSqQD5
	 RY9SW3YS7CH4ATGqQB1IldcT79jbWBQWSXgteAQhPHS2zPSvylJcHiYmHpy3GOzl6M
	 TQ16tHlUVJ8kA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] powercap: intel_rapl: Add rugged Panther Lake support
Date: Mon, 21 Dec 2026 11:59:08 -0500
Message-ID: <20261221171316.1184659-633-sashal@kernel.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 18f64d8ca6dfd93c05bfeeda6171a8493746de23 ]

Add RAPL support for rugged Panther Lake.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Link: https://patch.msgid.link/20260819174020.1184329-1-sathyanarayanan.kuppuswamy@linux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6 (`stable/linux-7.3.y`). Commit
`18f64d8ca6dfd` adds one CPU match so the existing MSR RAPL driver binds
on rugged Panther Lake. That CPU model is already defined here, and the
patch applies cleanly.

## Phase 1: Commit message forensics

**Step 1.1:** Subject is `powercap: intel_rapl: Add rugged Panther Lake
support`.
Record: [powercap/intel_rapl] [Add] [RAPL support for rugged Panther
Lake, CPU model `INTEL_PANTHERLAKE_R`].

**Step 1.2:** Tags from `git show -s --format=fuller 18f64d8ca6dfd`:
- Author: Srinivas Pandruvada `<srinivas.pandruvada@linux.intel.com>`
  (2026-08-19)
- Committer: Rafael J. Wysocki `<rafael.j.wysocki@intel.com>`
  (2026-09-04)
- `Signed-off-by: Srinivas Pandruvada`
- `Link: https://patch.msgid.link/20260819174020.1184329-1-
  sathyanarayanan.kuppuswamy@linux.intel.com`
- `Signed-off-by: Rafael J. Wysocki`
- No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-
  by:`, or `Cc: stable`

Record: Vendor RAPL author, applied by the PM maintainer. No bug-report
or stable tags (absence is expected for this review).

**Step 1.3:** Body is one sentence: “Add RAPL support for rugged Panther
Lake.” No stack trace, reproducer, or version range. The failure mode is
implicit: that CPU is missing from `rapl_ids[]`, so the MSR RAPL driver
does not register.
Record: [Missing MSR RAPL on rugged Panther Lake] [No powercap control
and no MSR RAPL PMU on that CPU] [Landed for 7.4; authored before
7.3-rc1, committed after it] [Root cause is an omitted `x86_cpu_id`
row].

**Step 1.4:** This is hardware ID enablement, not a cleanup disguised as
a fix.
Record: [Not a hidden bug fix. It is a one-line CPU ID for an existing
driver, which stable rules accept as a device ID.]

## Phase 2: Diff analysis

**Step 2.1:** `drivers/powercap/intel_rapl_msr.c`, +1/−0.
Function/table: `rapl_ids[]`.
Record: [1 file, +1] [`rapl_ids[]`] [single-file surgical ID addition].

**Step 2.2:** Before, `x86_match_cpu(rapl_ids)` matches
`INTEL_PANTHERLAKE_L` to `&rapl_defaults_core_pl4_pmu` and has no
`INTEL_PANTHERLAKE_R` row. After, family 6 model `0xE5` uses that same
defaults object (`msr_pl4_support` and `msr_pmu_support`). Boot path in
`intel_rapl_msr_init()`; other CPUs are unchanged.
Record: [Unmatched rugged Panther Lake skips platform-device
registration → same defaults as Panther Lake L, so PL4 and the MSR PMU
are enabled].

**Step 2.3:** Hardware ID / CPU match entry.
`MODULE_DEVICE_TABLE(x86cpu, rapl_ids)` makes it a module device table.
Record: [Device ID] [New `X86_MATCH_VFM` row; driver and defaults
already exist].

**Step 2.4:** The new row copies the Panther Lake L entry. Both models
are Cougar Cove / Darkmont (`intel-family.h`). No API, lock, or behavior
change for any other CPU. A wrong default would affect only the newly
matched CPU, which today gets no MSR RAPL at all.
Record: [Obviously correct, minimal] [Regression risk confined to the
new CPU; existing systems unchanged].

## Phase 3: Git history

**Step 3.1:** `git blame` on `rapl_ids[]`: `INTEL_PANTHERLAKE_L` comes
from `c3bb8d4f5d802` (2026-03-31), which is in this tree.
`INTEL_PANTHERLAKE_R` was added in `dedcf8e104414` (committed
2026-05-21): “Derivative of Panther Lake with P-cores and low power
E-cores intended for use in harsh environments.” `git merge-base --is-
ancestor dedcf8e104414 HEAD` succeeds.
Record: [CPU ID introduced by `dedcf8e104414`, May 2026, present in
7.3.6] [RAPL table for Panther Lake L has been here since the March 2026
defaults consolidation].

**Step 3.2:** No `Fixes:` tag.
Record: [Not applicable].

**Step 3.3:** Recent history of `intel_rapl_msr.c` is structural
(defaults consolidation, MSR move), plus earlier ID lines for Wildcat
Lake, Nova Lake, Arrow Lake, and Panther Lake PL4. This commit is one
revision, not “patch X/Y”.
Record: [Standalone. No prerequisite series beyond the CPU macro, which
is already in this tree.]

**Step 3.4:** Srinivas Pandruvada wrote the earlier Wildcat Lake and
Arrow Lake-H RAPL ID commits in this file. Rafael J. Wysocki applied
them.
Record: [Author is the long-time RAPL contributor; maintainer applied
the patch.]

**Step 3.5:** The diff uses `INTEL_PANTHERLAKE_R` and
`rapl_defaults_core_pl4_pmu`. Both exist at HEAD. `git apply --check` of
`18f64d8ca6dfd` succeeds. Sibling 7.4 commits (`aa36a3f35df84` uncore-
freq, `62df6f88a7672` PMC, `efa25d2a661e1` TCC cooling) add the same CPU
elsewhere and are not required for this line.
Record: [No code dependency. Applies standalone on 7.3.6.]

## Phase 4: Mailing list

**Step 4.1:** `b4 dig -c 18f64d8ca6dfd` found a single v1:
https://patch.msgid.link/20260819174020.1184329-1-
sathyanarayanan.kuppuswamy@linux.intel.com
Sent by Kuppuswamy Sathyanarayanan, `From: Srinivas Pandruvada`. Rafael
replied on 2026-09-04: “Applied as 7.4 material, thanks!” No NAK and no
review changes. `v7.3-rc1` is 2026-08-30, so “7.4 material” means the
7.3 merge window had already closed. The commit is an ancestor of
`v7.4-rc1` and is not an ancestor of HEAD.
Record: [lore thread above] [v1 only, applied unchanged] [Maintainer
applied it for the next release] [No stable nomination in-thread] [No
NAKs].

**Step 4.2:** `b4 dig -w` recipients: Kuppuswamy Sathyanarayanan, Rafael
J. Wysocki, Srinivas Pandruvada, `linux-kernel`, `linux-pm`.
Record: [PM maintainer and RAPL author were on the patch; `linux-pm` was
copied.]

**Step 4.3:** No bug report, syzbot, or Bugzilla link.
Record: [No external bug report. Impact is missing powercap on that
CPU.]

**Step 4.4:** Not a multi-patch series. Other rugged Panther Lake driver
IDs landed separately in 7.4 and do not have to accompany this change.
Record: [Standalone device-ID patch].

**Step 4.5:** The saved thread has no stable discussion. A direct
lore/stable search returned HTTP 403.
Record: [No stable discussion inside the review thread.] [UNVERIFIED: a
later stable-list request outside that thread.]

## Phase 5: Code semantic analysis

**Step 5.1:** Modified object is `rapl_ids[]`. Consumer is
`intel_rapl_msr_init()`.
Record: [`rapl_ids`, `intel_rapl_msr_init`].

**Step 5.2:** `intel_rapl_msr_init()` is `module_init` for
`CONFIG_INTEL_RAPL` (`intel_rapl_msr.o`). It calls
`x86_match_cpu(rapl_ids)`. No match returns 0 and skips
`platform_device_register_data()`. `MODULE_DEVICE_TABLE(x86cpu,
rapl_ids)` is the autoload alias table.
Record: [Called at module init / boot when MSR RAPL is built. Not an
interrupt or per-syscall path.]

**Step 5.3:** On match, probe copies defaults, and if `msr_pl4_support`
/ `msr_pmu_support` are set it exposes PL4 (`MSR_VR_CURRENT_CONFIG`) and
the MSR RAPL PMU, then registers the `intel-rapl` powercap control type.
Record: [powercap registration, CPU hotplug state, PL4 and PMU
enablement].

**Step 5.4:** Reachable on rugged Panther Lake (family 6, model `0xE5`)
when `CONFIG_INTEL_RAPL` is set. Unprivileged users do not trigger a
crash; the platform simply has no MSR RAPL. TPMI RAPL
(`intel_rapl_tpmi.c`) probes via an auxiliary device and does not use
this table.
Record: [Boot-time CPU match. Userspace powercap/PMU users on that CPU
are the ones affected.]

**Step 5.5:** `INTEL_PANTHERLAKE_L` and `INTEL_WILDCATLAKE_L` already
use `rapl_defaults_core_pl4_pmu` in this file. On `origin/master`, the
same CPU ID was added independently to PMC, uncore-frequency, and TCC
cooling.
Record: [Same pattern as the existing Panther Lake L row.]

## Phase 6: This tree

**Step 6.1:** `git describe HEAD` is `v7.3.6`. Makefile is `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`. `INTEL_PANTHERLAKE_R` exists only in
`arch/x86/include/asm/intel-family.h` (`IFM(6, 0xE5)`). `rapl_ids[]` has
Panther Lake L and not R. `18f64d8ca6dfd` is not an ancestor of HEAD.
Record: [Bug/omission is present: CPU macro since May 2026, RAPL row
absent in 7.3.6].

**Step 6.2:** Context lines around `INTEL_PANTHERLAKE_L` /
`INTEL_WILDCATLAKE_L` match the commit. `git apply --check` succeeded.
`git log v7.3..HEAD -- drivers/powercap/` is empty.
Record: [Clean apply].

**Step 6.3:** No other rugged Panther Lake RAPL change in this tree.
Record: [No earlier or alternate fix present.]

## Phase 7: Subsystem

**Step 7.1:** `drivers/powercap/` is Intel RAPL power limiting. It
matters on systems that enforce package power and energy telemetry, and
only when that CPU is present.
Record: [powercap / Intel RAPL] [IMPORTANT for users of this CPU; not a
universal core path].

**Step 7.2:** The file is actively maintained (defaults consolidation in
2026, several new CPU rows through 2025–2026). The omitted row is for a
CPU model that landed in this tree in May 2026 and missed the 7.3 window
by a few days.
Record: [Active subsystem; ID enablement that missed 7.3-rc1].

## Phase 8: Impact and risk

**Step 8.1:** Only rugged Panther Lake with `CONFIG_INTEL_RAPL`. Other
CPUs do not match the new row.
Record: [Platform-specific / config-specific].

**Step 8.2:** Every boot on that CPU. Not a race. Not triggerable as a
crash by an unprivileged user.
Record: [Deterministic at init] [Common on that hardware, impossible
elsewhere] [No unprivileged crash trigger].

**Step 8.3:** MSR RAPL powercap and the MSR energy PMU stay absent, so
OS power limits and RAPL energy events from this driver are unavailable.
TPMI RAPL, if the platform exposes it, is a separate driver. No oops,
hang, or corruption on current code.
Record: [Missing power-limit and energy-monitoring support] [Severity is
functional hardware enablement, covered by the device-ID exception].

**Step 8.4:** Benefit is real for rugged Panther Lake systems already
recognized by this tree’s CPU header. Risk is one line using an existing
defaults object.
Record: [Benefit: high for that hardware, none elsewhere] [Risk: very
low] [Favorable].

## Phase 9: Synthesis

**Step 9.1:** For: one-line ID in an existing driver; CPU macro and
defaults already in 7.3.6; clean apply; same defaults as Panther Lake L;
author and PM maintainer; in mainline since 7.4-rc1; no behavior change
for other CPUs. Against: not a crash or corruption fix; no `Tested-by`;
Rafael’s mail says it was applied as 7.4 material because rc1 had
passed; other driver IDs for this CPU are also absent here (they are
independent). Unresolved: whether anyone asked stable@ later
(lore/stable returned 403). That does not change the technical result.

**Step 9.2:** Stable rules in `Documentation/process/stable-kernel-
rules.rst`:
1. Obviously correct and tested? PASS — identical to the existing
   Panther Lake L row; maintainer applied it. No separate `Tested-by`.
2. Fixes a real bug or adds a device ID? PASS — CPU device-table entry
   (`x86_cpu_id` / `MODULE_DEVICE_TABLE`).
3. Important issue? PASS via the device-ID rule. The user-visible gap is
   missing RAPL on that CPU, not a panic.
4. Small and contained? PASS — 1 line, 1 file.
5. No new features or APIs? PASS — no new ABI; the driver and defaults
   stay as they are.
6. Applies to this tree? PASS — `git apply --check` succeeded;
   `INTEL_PANTHERLAKE_R` is in this tree.

**Step 9.3:** Exception: device ID added to an existing driver. The
driver is already in 7.3.6; only the CPU match is new.
Record: [Device ID addition].

**Step 9.4:** 7.3.6 already knows rugged Panther Lake and already runs
MSR RAPL, including PL4 and the PMU, for Panther Lake L. This commit
only lets that same path bind on model `0xE5`. It should be backported
to this tree.

Verification:
- [Phase 1] `git show -s --format=fuller 18f64d8ca6dfd`: subject,
  author, Rafael SOB, msgid link; no Fixes/Reported-by/Cc stable
- [Phase 2] Diff is one `X86_MATCH_VFM(INTEL_PANTHERLAKE_R,
  &rapl_defaults_core_pl4_pmu)` line; defaults struct at lines 404–411
  sets PL4 and PMU
- [Phase 2] `intel_rapl_msr_init()` returns 0 without registering a
  device when `x86_match_cpu()` fails (lines 576–578)
- [Phase 3] `git blame`: Panther Lake L row from `c3bb8d4f5d802`;
  `INTEL_PANTHERLAKE_R` from `dedcf8e104414` (2026-05-21), ancestor of
  HEAD
- [Phase 3] `git log --oneline -30 --
  drivers/powercap/intel_rapl_msr.c`: no series dependency
- [Phase 3] `git apply --check` of `18f64d8ca6dfd`: APPLY_OK
- [Phase 4] `b4 dig -c 18f64d8ca6dfd -a/-w` and mbox: v1 only;
  recipients include Rafael and linux-pm; reply “Applied as 7.4
  material, thanks!”
- [Phase 4] `v7.3-rc1` is 2026-08-30; commit date is 2026-09-04;
  ancestor of `v7.4-rc1`, not of HEAD
- [Phase 5] `CONFIG_INTEL_RAPL` builds `intel_rapl_msr.o`; TPMI driver
  has no `x86_cpu_id` table
- [Phase 6] `git describe HEAD` = `v7.3.6`; `git grep
  INTEL_PANTHERLAKE_R HEAD` finds only `intel-family.h`; powercap log
  `v7.3..HEAD` is empty
- [Phase 6] `git grep` on `origin/master` shows later independent
  matches in PMC, uncore-frequency, TCC, and turbostat
- [Phase 8] Kconfig help: MSR RAPL enforces and monitors power limits
- UNVERIFIED: later mail to stable@ outside the original thread
  (lore/stable HTTP 403)

**YES**

 drivers/powercap/intel_rapl_msr.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/powercap/intel_rapl_msr.c b/drivers/powercap/intel_rapl_msr.c
index a34543e664460..2c1b799d3c54d 100644
--- a/drivers/powercap/intel_rapl_msr.c
+++ b/drivers/powercap/intel_rapl_msr.c
@@ -456,6 +456,7 @@ static const struct x86_cpu_id rapl_ids[]  = {
 	X86_MATCH_VFM(INTEL_EMERALDRAPIDS_X,		&rapl_defaults_spr_server),
 	X86_MATCH_VFM(INTEL_LUNARLAKE_M,		&rapl_defaults_core),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L,		&rapl_defaults_core_pl4_pmu),
+	X86_MATCH_VFM(INTEL_PANTHERLAKE_R,		&rapl_defaults_core_pl4_pmu),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L,		&rapl_defaults_core_pl4_pmu),
 	X86_MATCH_VFM(INTEL_NOVALAKE,			&rapl_defaults_core_pl4),
 	X86_MATCH_VFM(INTEL_NOVALAKE_L,			&rapl_defaults_core_pl4),
-- 
2.53.0

